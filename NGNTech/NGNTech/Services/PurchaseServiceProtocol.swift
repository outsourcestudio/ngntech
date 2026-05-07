//
//  PurchaseServiceProtocol.swift
//  NGNTech
//

import Foundation

protocol PurchaseServiceProtocol: Sendable {
    func purchase(plan: SubscriptionPlan) async -> PurchaseResult
    func restore() async -> PurchaseResult
}
