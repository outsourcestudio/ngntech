//
//  UserDefaultsPaywallVariantStore.swift
//  NGNTech
//

import Foundation

final class UserDefaultsPaywallVariantStore: PaywallVariantStoreProtocol {

    private static let key = "paywall.lastVariantRawValue"

    private let defaults: UserDefaults

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
    }

    func nextLaunchVariant() -> PaywallVariant {
        let last: PaywallVariant
        if let raw = defaults.object(forKey: Self.key) as? Int,
           let stored = PaywallVariant(rawValue: raw) {
            last = stored
        } else {
            last = .b
        }
        let next = last.next
        defaults.set(next.rawValue, forKey: Self.key)
        debugPrint("[VariantStore] last=\(last) next=\(next)")
        return next
    }
}
