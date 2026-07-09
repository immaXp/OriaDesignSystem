//
//  ActionCard.swift
//  OriaDesignSystem
//
//  A glass tile with a top-aligned icon and a bottom label. Reusable for any
//  grid of quick actions / categories. `iconName` resolves from `iconBundle`
//  (defaults to the consuming app's `.main` bundle).
//

import SwiftUI

public struct ActionCard: View {
    let iconName: String
    let title: String
    var iconBundle: Bundle?
    var iconColor: Color
    var action: () -> Void

    public init(
        iconName: String,
        title: String,
        iconBundle: Bundle? = .main,
        iconColor: Color = AppColor.dark,
        action: @escaping () -> Void = {}
    ) {
        self.iconName = iconName
        self.title = title
        self.iconBundle = iconBundle
        self.iconColor = iconColor
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 29) {
                Image(iconName, bundle: iconBundle)
                    .renderingMode(.template)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 24, height: 24)
                    .foregroundColor(iconColor)

                Text(title)
                    .font(AppFont.inter(14, .medium))
                    .tracking(-0.42)
                    .foregroundColor(AppColor.dark)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .padding(.top, Spacing.lg)
            .padding(.horizontal, Spacing.md)
            .padding(.bottom, Spacing.md)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(AppColor.glassFill, in: RoundedRectangle(cornerRadius: Radius.card))
            .overlay(
                RoundedRectangle(cornerRadius: Radius.card)
                    .stroke(AppColor.glassBorderSoft, lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    HStack(spacing: 12) {
        ActionCard(iconName: "IconSearch", title: "Search", iconBundle: .module)
        ActionCard(iconName: "IconStar", title: "Favourites", iconBundle: .module)
    }
    .padding()
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .background(AppColor.canvas)
}
