//
//  SubscriptionPlan.swift
//  NGNTech
//

import Foundation

enum SubscriptionPlan: String, CaseIterable, Identifiable {
    case yearly
    case monthly

    var id: String { rawValue }

    var title: String {
        switch self {
        case .yearly:  return "Yearly"
        case .monthly: return "Monthly"
        }
    }

    var price: String {
        switch self {
        case .yearly:  return "$129.99"
        case .monthly: return "$14.99"
        }
    }

    var caption: String {
        switch self {
        case .yearly:  return "$10.83 / month"
        case .monthly: return "7-day free trial, then billed monthly"
        }
    }

    var hasBestValueBadge: Bool { self == .yearly }

    var savingsLabel: String? {
        self == .yearly ? "Save 30%" : nil
    }
}
