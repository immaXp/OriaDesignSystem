//
//  GlassField.swift
//  OriaDesignSystem
//
//  The recurring translucent pill input: a white gradient fill, hairline white
//  border, an optional leading template icon, and caller-supplied field content
//  (a text field, plus an optional trailing control like a password eye toggle).
//

import SwiftUI

public struct GlassField<Content: View>: View {
    var icon: String?
    var iconBundle: Bundle?
    @ViewBuilder var content: () -> Content

    public init(
        icon: String? = nil,
        iconBundle: Bundle? = .main,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.icon = icon
        self.iconBundle = iconBundle
        self.content = content
    }

    public var body: some View {
        HStack(spacing: Spacing.sm) {
            if let icon {
                Image(icon, bundle: iconBundle)
                    .renderingMode(.template)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 24, height: 24)
                    .foregroundColor(AppColor.dark)
            }

            content()
        }
        .padding(.horizontal, Spacing.lg)
        .frame(height: 60)
        .background(
            LinearGradient(
                colors: [AppColor.glassTop, AppColor.glassBottom],
                startPoint: .leading, endPoint: .trailing
            ),
            in: RoundedRectangle(cornerRadius: Radius.pill)
        )
        .overlay(RoundedRectangle(cornerRadius: Radius.pill).stroke(AppColor.glassBorderStrong, lineWidth: 1))
    }
}

/// Shared placeholder styling for text fields hosted inside a `GlassField`.
public func glassPlaceholder(_ text: String) -> Text {
    Text(text).foregroundColor(AppColor.secondaryText)
}

#Preview {
    GlassField(icon: "IconSearch", iconBundle: .module) {
        TextField("", text: .constant(""), prompt: glassPlaceholder("Email address"))
            .foregroundColor(AppColor.dark)
    }
    .padding()
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .background(AppColor.canvas)
}
