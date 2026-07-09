//
//  CircleIconButton.swift
//  OriaDesignSystem
//
//  A circular button with a tinted, template icon. Reusable for header
//  actions, toolbars, floating controls, etc.
//
//  `iconName` is resolved from `bundle` — defaults to the consuming app's
//  `.main` bundle so callers can pass their own asset names. Pass `.module`
//  to use a glyph that ships with this package.
//

import SwiftUI

public struct CircleIconButton: View {
    let iconName: String
    var bundle: Bundle?
    var diameter: CGFloat
    var iconSize: CGFloat
    var iconColor: Color
    var fill: AnyShapeStyle
    var borderColor: Color
    var action: () -> Void

    public init(
        iconName: String,
        bundle: Bundle? = .main,
        diameter: CGFloat = 50,
        iconSize: CGFloat = 24,
        iconColor: Color = AppColor.dark,
        fill: AnyShapeStyle = AnyShapeStyle(AppColor.glassFill),
        borderColor: Color = AppColor.glassBorderSoft,
        action: @escaping () -> Void = {}
    ) {
        self.iconName = iconName
        self.bundle = bundle
        self.diameter = diameter
        self.iconSize = iconSize
        self.iconColor = iconColor
        self.fill = fill
        self.borderColor = borderColor
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            Image(iconName, bundle: bundle)
                .renderingMode(.template)
                .resizable()
                .scaledToFit()
                .frame(width: iconSize, height: iconSize)
                .foregroundColor(iconColor)
                .frame(width: diameter, height: diameter)
                .background(fill, in: Circle())
                .overlay(Circle().stroke(borderColor, lineWidth: 1))
        }
        .buttonStyle(ScaleButtonStyle())
    }
}

#Preview {
    HStack(spacing: 12) {
        CircleIconButton(iconName: "IconMenu", bundle: .module)
        CircleIconButton(iconName: "IconClose", bundle: .module)
        CircleIconButton(iconName: "IconSearch", bundle: .module)
    }
    .padding()
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .background(AppColor.canvas)
}
