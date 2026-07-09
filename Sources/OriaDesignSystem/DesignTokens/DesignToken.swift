//
//  DesignToken.swift
//  OriaDesignSystem
//
//  Numeric design tokens — the recurring corner radii, spacing, spring motions
//  and shadows used across the components. Components reference these so a value
//  changes in one place. Not every literal is tokenised; only the ones that
//  actually recur.
//

import SwiftUI

/// Corner radii used by the glass surfaces.
public enum Radius {
    /// Sheets and flat glass cards — 20.
    public static let sheet: CGFloat = 20
    /// Action tiles — 23.
    public static let card: CGFloat = 23
    /// Pills: primary buttons, fields, search — 33.
    public static let pill: CGFloat = 33
    /// Full-screen image viewer — 35.
    public static let image: CGFloat = 35
}

/// The recurring horizontal/vertical spacing steps.
public enum Spacing {
    public static let xs: CGFloat = 8
    public static let sm: CGFloat = 10
    public static let md: CGFloat = 14
    public static let lg: CGFloat = 18
    public static let xl: CGFloat = 20
}

/// Spring animations, keyed by feel.
public enum Motion {
    /// Tactile press bounce (buttons).
    public static let press = Animation.spring(response: 0.3, dampingFraction: 0.55)
    /// Snappy toggle / control settle.
    public static let control = Animation.spring(response: 0.3, dampingFraction: 0.7)
    /// Playful pop-in (image viewer).
    public static let pop = Animation.spring(response: 0.4, dampingFraction: 0.5)
}

/// The primary button's layered drop shadow.
public struct Shadow {
    public let color: Color
    public let radius: CGFloat
    public let x: CGFloat
    public let y: CGFloat

    public init(color: Color, radius: CGFloat, x: CGFloat = 0, y: CGFloat) {
        self.color = color
        self.radius = radius
        self.x = x
        self.y = y
    }

    public static let primaryNear = Shadow(color: .black.opacity(0.31), radius: 16, y: 16)
    public static let primaryFar = Shadow(color: .black.opacity(0.1), radius: 32, y: 24)
}

public extension View {
    /// Applies a ``Shadow`` token.
    func shadow(_ token: Shadow) -> some View {
        shadow(color: token.color, radius: token.radius, x: token.x, y: token.y)
    }
}
