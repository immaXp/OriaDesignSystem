//
//  SearchField.swift
//  OriaDesignSystem
//
//  A translucent pill search input with a leading magnifier icon. Reusable
//  anywhere a lightweight search affordance is needed.
//

import SwiftUI

public struct SearchField: View {
    @Binding var text: String
    var placeholder: String
    var height: CGFloat

    public init(
        text: Binding<String>,
        placeholder: String = "Search...",
        height: CGFloat = 50
    ) {
        self._text = text
        self.placeholder = placeholder
        self.height = height
    }

    public var body: some View {
        HStack(spacing: Spacing.sm) {
            Image("IconSearch", bundle: .module)
                .renderingMode(.template)
                .resizable()
                .scaledToFit()
                .frame(width: 24, height: 24)
                .foregroundColor(AppColor.dark)

            TextField("", text: $text, prompt:
                Text(placeholder).foregroundColor(AppColor.secondaryText)
            )
            .font(AppFont.inter(14, .medium))
            .tracking(-0.42)
            .foregroundColor(AppColor.dark)
            .tint(AppColor.dark)
        }
        .padding(.horizontal, Spacing.lg)
        .frame(height: height)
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

#Preview {
    SearchField(text: .constant(""))
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(AppColor.canvas)
}
