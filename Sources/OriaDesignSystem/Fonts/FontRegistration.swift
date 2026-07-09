//
//  FontRegistration.swift
//  OriaDesignSystem
//
//  Registers the bundled Inter fonts so they can be referenced by PostScript
//  name via `AppFont.inter`. Call `FontRegistration.registerInterFonts()` once
//  at app launch. Idempotent — safe to call more than once.
//

import CoreText
import Foundation

public enum FontRegistration {
    public static func registerInterFonts() {
        for weight in [AppFont.Inter.regular, .medium, .semibold, .bold] {
            guard let url = Bundle.module.url(forResource: weight.rawValue, withExtension: "ttf") else { continue }
            CTFontManagerRegisterFontsForURL(url as CFURL, .process, nil)
        }
    }
}
