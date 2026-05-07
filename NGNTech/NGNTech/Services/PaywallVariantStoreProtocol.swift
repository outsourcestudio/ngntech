//
//  PaywallVariantStoreProtocol.swift
//  NGNTech
//

import Foundation

protocol PaywallVariantStoreProtocol {
    /// Returns the variant for this app launch and advances the alternation
    /// counter, so the next call (next cold start) returns the other variant.
    func nextLaunchVariant() -> PaywallVariant
}
