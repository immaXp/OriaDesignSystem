//
//  Color+Hex.swift
//  OriaDesignSystem
//
//  Convenience initialisers for building colours from a hex value, plus the
//  light/dark resolver used throughout the token palette.
//

import SwiftUI
import UIKit

public extension Color {
    /// Creates a colour from a 24-bit RGB hex value, e.g. `Color(hex: 0xFF5A01)`.
    init(hex: UInt32, opacity: Double = 1) {
        let r = Double((hex >> 16) & 0xFF) / 255
        let g = Double((hex >> 8) & 0xFF) / 255
        let b = Double(hex & 0xFF) / 255
        self.init(.sRGB, red: r, green: g, blue: b, opacity: opacity)
    }

    /// A colour that resolves to `light` in light mode and `dark` in dark mode.
    static func dynamic(light: UInt32, dark: UInt32) -> Color {
        dynamic(light: Color(hex: light), dark: Color(hex: dark))
    }

    /// A colour that resolves to `light` in light mode and `dark` in dark mode,
    /// preserving each colour's opacity (needed for translucent glass tints).
    static func dynamic(light: Color, dark: Color) -> Color {
        Color(uiColor: UIColor { $0.userInterfaceStyle == .dark
            ? UIColor(dark) : UIColor(light) })
    }
}

public extension UIColor {
    convenience init(hex: UInt32) {
        self.init(red: CGFloat((hex >> 16) & 0xFF) / 255,
                  green: CGFloat((hex >> 8) & 0xFF) / 255,
                  blue: CGFloat(hex & 0xFF) / 255,
                  alpha: 1)
    }
}
