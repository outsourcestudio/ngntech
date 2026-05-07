//
//  PaywallViewModel.swift
//  NGNTech
//

import Foundation
import Combine

@MainActor
final class PaywallViewModel: ObservableObject {

    // MARK: - Types
    enum Status: Equatable {
        case idle
        case purchasing
        case restoring
    }

    enum Alert: Identifiable, Equatable {
        case purchaseSuccess
        case purchaseFailure(reason: String)
        case restoreSuccess

        var id: String {
            switch self {
            case .purchaseSuccess:        return "purchaseSuccess"
            case .purchaseFailure:        return "purchaseFailure"
            case .restoreSuccess:         return "restoreSuccess"
            }
        }

        var title: String {
            switch self {
            case .purchaseSuccess: return "Purchased"
            case .purchaseFailure: return "Error"
            case .restoreSuccess:  return "Purchased"
            }
        }

        var message: String? {
            switch self {
            case .purchaseSuccess:                return "Your subscription is now active."
            case .purchaseFailure(let reason):    return reason
            case .restoreSuccess:                 return "Your purchases have been restored."
            }
        }
    }

    // MARK: - Published state
    @Published private(set) var status: Status = .idle
    @Published private(set) var selectedPlan: SubscriptionPlan
    @Published private(set) var variant: PaywallVariant
    @Published var alert: Alert?
    @Published var legalLink: LegalLink?

    // MARK: - Computed
    var ctaTitle: String { variant.ctaTitle }
    var isInteractionDisabled: Bool { status != .idle }
    var isPurchasing: Bool { status == .purchasing }
    var isRestoring: Bool { status == .restoring }

    // MARK: - Dependencies
    private let purchaseService: PurchaseServiceProtocol

    // MARK: - Init
    init(
        variant: PaywallVariant,
        purchaseService: PurchaseServiceProtocol
    ) {
        self.variant = variant
        self.selectedPlan = variant.defaultPlan
        self.purchaseService = purchaseService
    }

    // MARK: - Intents
    func selectPlan(_ plan: SubscriptionPlan) {
        guard status == .idle else { return }
        guard plan != selectedPlan else { return }
        debugPrint("[Paywall] selectPlan \(plan.rawValue)")
        selectedPlan = plan
    }

    func tapCTA() async {
        guard status == .idle else { return }
        debugPrint("[Paywall] CTA tap variant=\(variant) plan=\(selectedPlan.rawValue)")
        status = .purchasing
        let result = await purchaseService.purchase(plan: selectedPlan)
        status = .idle
        switch result {
        case .success:
            alert = .purchaseSuccess
        case .failure(let reason):
            alert = .purchaseFailure(reason: reason)
        }
    }

    func tapRestore() async {
        guard status == .idle else { return }
        debugPrint("[Paywall] Restore tap")
        status = .restoring
        let result = await purchaseService.restore()
        status = .idle
        if case .success = result {
            alert = .restoreSuccess
        }
        // failure → silent, per spec
    }

    func tapClose() {
        guard status == .idle else { return }
        let next = variant.next
        debugPrint("[Paywall] Close tap, switching variant \(variant) → \(next)")
        variant = next
        selectedPlan = next.defaultPlan
    }

    func tapLegalLink(_ link: LegalLink) {
        guard status == .idle else { return }
        debugPrint("[Paywall] Open legal link \(link.title)")
        legalLink = link
    }
}
