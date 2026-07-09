//
//  AppColor.swift
//  OriaDesignSystem
//
//  The design system's colour palette, extracted from the Figma design tokens.
//  Every colour is adaptive (light/dark) unless it is a fixed brand hue.
//

import SwiftUI

public enum AppColor {
    /// Base canvas colour — #E1E1E1 light / #1C1C1E dark.
    public static let canvas = Color.dynamic(light: 0xE1E1E1, dark: 0x1C1C1E)

    /// Primary button gradient — top stop (#606060).
    public static let buttonGradientTop = Color(red: 96.0 / 255, green: 96.0 / 255, blue: 96.0 / 255)

    /// Primary button gradient — bottom stop (#262626).
    public static let buttonGradientBottom = Color(red: 38.0 / 255, green: 38.0 / 255, blue: 38.0 / 255)

    /// Hairline / glass border tint.
    public static let glassBorder = Color.dynamic(light: .white.opacity(0.2), dark: .white.opacity(0.12))

    // MARK: - Glass surfaces (adaptive)
    // Light: frosted white gradient over the light canvas.
    // Dark: a subtly-lit elevated surface over the dark canvas.

    /// Top stop of the glass surface gradient.
    public static let glassTop = Color.dynamic(light: .white, dark: Color(hex: 0x3A3A3C))

    /// Bottom stop of the glass surface gradient.
    public static let glassBottom = Color.dynamic(light: .white.opacity(0.5), dark: Color(hex: 0x2A2A2C))

    /// Flat translucent fill for cards, rows, and sheets.
    public static let glassFill = Color.dynamic(light: .white.opacity(0.4), dark: .white.opacity(0.06))

    /// More transparent fill for capsule tracks / chips.
    public static let glassFillSoft = Color.dynamic(light: .white.opacity(0.2), dark: .white.opacity(0.05))

    /// Crisp hairline border.
    public static let glassBorderStrong = Color.dynamic(light: .white, dark: .white.opacity(0.14))

    /// Soft hairline border / divider.
    public static let glassBorderSoft = Color.dynamic(light: .white.opacity(0.6), dark: .white.opacity(0.10))

    /// Primary text / icon colour — #262626 light / #F2F2F2 dark.
    public static let dark = Color.dynamic(light: 0x262626, dark: 0xF2F2F2)

    /// Secondary / placeholder text — #717171 light / #9A9A9A dark.
    public static let secondaryText = Color.dynamic(light: 0x717171, dark: 0x9A9A9A)

    /// Accent orange — #FF8400.
    public static let accent = Color(red: 1.0, green: 132.0 / 255, blue: 0.0)

    /// Purple accent — #8C00FF.
    public static let purple = Color(hex: 0x8C00FF)

    /// Success green — #70CF55.
    public static let green = Color(hex: 0x70CF55)

    /// Inactive toggle track — #D3D3D3 light / #3A3A3C dark.
    public static let toggleTrack = Color.dynamic(light: 0xD3D3D3, dark: 0x3A3A3C)

    /// Active toggle / info blue — #1977F3.
    public static let blue = Color(hex: 0x1977F3)

    /// Destructive red — #F64141.
    public static let red = Color(hex: 0xF64141)

    /// User chat bubble background — #D3D3D3 light / #3A3A3C dark.
    public static let chatBubble = Color.dynamic(light: 0xD3D3D3, dark: 0x3A3A3C)
}
