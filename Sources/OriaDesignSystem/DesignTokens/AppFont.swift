//
//  AppFont.swift
//  OriaDesignSystem
//
//  Centralised access to the bundled Inter type family. Call
//  `FontRegistration.registerInterFonts()` once at launch before using these.
//

import SwiftUI

public enum AppFont {
    /// The Inter weights bundled with the package, keyed by PostScript name.
    public enum Inter: String {
        case regular = "Inter-Regular"
        case medium = "Inter-Medium"
        case semibold = "Inter-SemiBold"
        case bold = "Inter-Bold"
    }

    /// An Inter font at the given point size and weight.
    public static func inter(_ size: CGFloat, _ weight: Inter = .regular) -> Font {
        .custom(weight.rawValue, size: size)
    }
}
