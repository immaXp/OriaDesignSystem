//
//  GlassCard.swift
//  OriaDesignSystem
//
//  A frosted-glass rounded container with a subtle white border. Wraps any
//  content, so it can be reused for badges, callouts, info chips, etc.
//

import SwiftUI

public struct GlassCard<Content: View>: View {
    var cornerRadius: CGFloat
    var padding: CGFloat
    var fill: AnyShapeStyle
    var borderColor: Color
    @ViewBuilder var content: () -> Content

    public init(
        cornerRadius: CGFloat = Radius.sheet,
        padding: CGFloat = 16,
        fill: AnyShapeStyle = AnyShapeStyle(.ultraThinMaterial.opacity(0.85)),
        borderColor: Color = AppColor.glassBorder,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.cornerRadius = cornerRadius
        self.padding = padding
        self.fill = fill
        self.borderColor = borderColor
        self.content = content
    }

    public var body: some View {
        content()
            .padding(padding)
            .background(fill, in: RoundedRectangle(cornerRadius: cornerRadius))
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .stroke(borderColor, lineWidth: 1)
            )
    }
}

#Preview {
    GlassCard {
        Text("Frosted glass content")
            .font(AppFont.inter(14, .medium))
            .foregroundColor(AppColor.dark)
    }
    .padding()
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .background(AppColor.canvas)
}
