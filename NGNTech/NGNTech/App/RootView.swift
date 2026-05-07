//
//  RootView.swift
//  NGNTech
//

import SwiftUI
import Combine

@MainActor
final class RootViewModel: ObservableObject {

    let paywallViewModel: PaywallViewModel

    init(
        purchaseService: PurchaseServiceProtocol,
        variantStore: PaywallVariantStoreProtocol
    ) {
        let variant = variantStore.nextLaunchVariant()
        self.paywallViewModel = PaywallViewModel(
            variant: variant,
            purchaseService: purchaseService
        )
        debugPrint("[App] launched with paywall variant=\(variant)")
    }
}

struct RootView: View {

    @ObservedObject var viewModel: RootViewModel

    var body: some View {
        PaywallView(viewModel: viewModel.paywallViewModel)
    }
}
