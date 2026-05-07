//
//  AppMetrics.swift
//  NGNTech
//

import CoreGraphics

enum AppMetrics {
    /// Figma reference width — the canvas the design was built on.
    static let designWidth: CGFloat        = 390

    /// Hero height ratio: 270 / 390 = 0.692 of canvas width in Figma.
    static let heroHeightRatio: CGFloat    = 270.0 / 390.0

    /// Vertical overlap between the hero block and the content block (title + advantages).
    /// Figma shows content starting at y=219 while hero ends at 270 → 51pt overlap on a 390pt-wide canvas.
    static let heroOverlapRatio: CGFloat   = 51.0 / 390.0

    /// Gradient at the bottom of hero that fades the picture into the app background under the overlap area.
    static let heroGradientRatio: CGFloat  = 141.8 / 390.0

    static let cardCornerRadius: CGFloat   = 12
    static let chipCornerRadius: CGFloat   = 6
    static let buttonCornerRadius: CGFloat = 12

    static let contentHorizontal: CGFloat  = 16
    static let textBlockHorizontal: CGFloat = 28

    static let advantageIconSize: CGFloat  = 32
    static let selectorSize: CGFloat       = 24
    static let cardBorderWidth: CGFloat    = 2

    static let closeButtonSize: CGFloat    = 32
    static let closeButtonInsetTop: CGFloat = 12
    static let closeButtonInsetTrailing: CGFloat = 16
}
