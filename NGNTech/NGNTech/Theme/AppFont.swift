//
//  AppFont.swift
//  NGNTech
//

import SwiftUI

enum AppFont {

    // MARK: - Base
    static func regular(_ size: CGFloat)  -> Font { .system(size: size, weight: .regular) }
    static func semibold(_ size: CGFloat) -> Font { .system(size: size, weight: .semibold) }
    static func bold(_ size: CGFloat)     -> Font { .system(size: size, weight: .bold) }

    // MARK: - Semantic tokens (mapped to Figma type styles)
    static let title          = bold(22)
    static let subtitle       = regular(15)
    static let advantageTitle = semibold(15)
    static let advantageBody  = regular(15)
    static let priceMain      = semibold(17)
    static let priceMeta      = regular(13)
    static let chip           = semibold(10)
    static let cta            = semibold(17)
    static let conditions     = regular(12)
    static let link           = regular(13)
}
