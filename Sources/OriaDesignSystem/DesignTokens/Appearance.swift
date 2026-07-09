//
//  Appearance.swift
//  OriaDesignSystem
//
//  A user-selectable appearance mode. Pure value type — the consuming app owns
//  persistence and applies `colorScheme` via `.preferredColorScheme(_:)`.
//

import SwiftUI

public enum Appearance: String, CaseIterable, Identifiable {
    case system, light, dark

    public var id: String { rawValue }
    public var label: String { rawValue.capitalized }

    /// `nil` means follow the system setting.
    public var colorScheme: ColorScheme? {
        switch self {
        case .system: return nil
        case .light: return .light
        case .dark: return .dark
        }
    }
}
