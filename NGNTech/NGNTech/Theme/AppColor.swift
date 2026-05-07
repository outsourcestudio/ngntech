//
//  AppColor.swift
//  NGNTech
//

import SwiftUI

enum AppColor {

    // MARK: - Brand
    static let primary        = Color(hex: 0x007AFF)
    static let success        = Color(hex: 0x34C759)

    // MARK: - Surfaces
    static let background     = Color(hex: 0xF2F2F7)
    static let cardBackground = Color.white

    // MARK: - Text
    static let textPrimary    = Color(hex: 0x0C0C0D)
    static let textTitle      = Color(hex: 0x212121)
    static let textSecondary  = Color(hex: 0x767C89)
    static let textOnPrimary  = Color.white
}

extension Color {
    init(hex: UInt32, alpha: Double = 1.0) {
        let r = Double((hex >> 16) & 0xFF) / 255.0
        let g = Double((hex >> 8)  & 0xFF) / 255.0
        let b = Double( hex        & 0xFF) / 255.0
        self.init(.sRGB, red: r, green: g, blue: b, opacity: alpha)
    }
}
