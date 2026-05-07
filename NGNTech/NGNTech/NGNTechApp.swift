//
//  NGNTechApp.swift
//  NGNTech
//

import SwiftUI

@main
struct NGNTechApp: App {

    @StateObject private var rootViewModel = RootViewModel(
        purchaseService: MockPurchaseService(),
        variantStore: UserDefaultsPaywallVariantStore()
    )

    var body: some Scene {
        WindowGroup {
            RootView(viewModel: rootViewModel)
        }
    }
}
