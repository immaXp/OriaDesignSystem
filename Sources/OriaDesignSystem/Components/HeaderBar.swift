//
//  HeaderBar.swift
//  OriaDesignSystem
//
//  The shared top-bar chrome: canvas background, 20/15 padding, and a bottom
//  hairline. Hosts arbitrary leading and trailing content, so it backs both a
//  logo header and titled screen headers.
//

import SwiftUI

public struct HeaderBar<Leading: View, Trailing: View>: View {
    @ViewBuilder var leading: () -> Leading
    @ViewBuilder var trailing: () -> Trailing

    public init(
        @ViewBuilder leading: @escaping () -> Leading,
        @ViewBuilder trailing: @escaping () -> Trailing
    ) {
        self.leading = leading
        self.trailing = trailing
    }

    public var body: some View {
        HStack(spacing: 0) {
            leading()
            Spacer(minLength: 0)
            trailing()
        }
        .padding(.horizontal, Spacing.xl)
        .padding(.vertical, 15)
        .background(AppColor.canvas)
        .overlay(alignment: .bottom) {
            Rectangle()
                .fill(Color.dynamic(light: .black.opacity(0.08), dark: .white.opacity(0.05)))
                .frame(height: 1)
        }
    }
}

#Preview {
    VStack(spacing: 0) {
        HeaderBar {
            Text("Oria")
                .font(AppFont.inter(24, .bold))
                .foregroundColor(AppColor.dark)
        } trailing: {
            CircleIconButton(iconName: "IconMenu", bundle: .module)
        }
        Spacer()
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .background(AppColor.canvas)
}
