//
//  PrimaryButton.swift
//  OriaDesignSystem
//
//  The brand's primary call-to-action: a pill button with a dark vertical
//  gradient, hairline border, and layered drop shadow. Expands to the width of
//  its container, so callers control sizing via a surrounding frame.
//

import SwiftUI

public struct PrimaryButton: View {
    let title: String
    var height: CGFloat
    var cornerRadius: CGFloat
    var action: () -> Void

    public init(
        title: String,
        height: CGFloat = 60,
        cornerRadius: CGFloat = Radius.pill,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.height = height
        self.cornerRadius = cornerRadius
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            Text(title)
                .font(AppFont.inter(16, .semibold))
                .tracking(-0.48)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .frame(height: height)
                .background(
                    LinearGradient(
                        colors: [AppColor.buttonGradientTop, AppColor.buttonGradientBottom],
                        startPoint: .top, endPoint: .bottom
                    ),
                    in: RoundedRectangle(cornerRadius: cornerRadius)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .stroke(AppColor.glassBorder, lineWidth: 1)
                )
                .shadow(.primaryNear)
                .shadow(.primaryFar)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    PrimaryButton(title: "Continue") {}
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(AppColor.canvas)
}
