//
//  ScaleButtonStyle.swift
//  OriaDesignSystem
//
//  A button style that springs the label down slightly while pressed, for a
//  tactile, bouncy tap.
//

import SwiftUI

public struct ScaleButtonStyle: ButtonStyle {
    var scale: CGFloat

    public init(scale: CGFloat = 0.93) {
        self.scale = scale
    }

    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? scale : 1)
            .animation(Motion.press, value: configuration.isPressed)
    }
}

#Preview {
    Button("Press me") {}
        .padding()
        .background(AppColor.glassFill, in: Capsule())
        .buttonStyle(ScaleButtonStyle())
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(AppColor.canvas)
}
