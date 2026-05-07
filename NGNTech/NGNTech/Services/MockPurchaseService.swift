//
//  MockPurchaseService.swift
//  NGNTech
//

import Foundation

final class MockPurchaseService: PurchaseServiceProtocol {

    private let purchaseDelay: ClosedRange<TimeInterval>
    private let restoreDelay: TimeInterval

    init(
        purchaseDelay: ClosedRange<TimeInterval> = 2.0...3.0,
        restoreDelay: TimeInterval = 3.0
    ) {
        self.purchaseDelay = purchaseDelay
        self.restoreDelay  = restoreDelay
    }

    func purchase(plan: SubscriptionPlan) async -> PurchaseResult {
        let delay = TimeInterval.random(in: purchaseDelay)
        debugPrint("[Purchase] start plan=\(plan.rawValue) delay=\(String(format: "%.2f", delay))")
        await Self.sleep(seconds: delay)
        let result: PurchaseResult = Bool.random()
            ? .success
            : .failure(reason: "Payment declined")
        debugPrint("[Purchase] result=\(result)")
        return result
    }

    func restore() async -> PurchaseResult {
        debugPrint("[Restore] start delay=\(String(format: "%.2f", restoreDelay))")
        await Self.sleep(seconds: restoreDelay)
        let result: PurchaseResult = Bool.random()
            ? .success
            : .failure(reason: "Nothing to restore")
        debugPrint("[Restore] result=\(result)")
        return result
    }

    private static func sleep(seconds: TimeInterval) async {
        let nanos = UInt64((seconds * 1_000_000_000).rounded())
        try? await Task.sleep(nanoseconds: nanos)
    }
}
