//
//  BackHeader.swift
//  OriaDesignSystem
//
//  A screen header with a back button on the left and a centered title, built
//  on the shared `HeaderBar` chrome. The trailing spacer keeps the title
//  optically centered.
//

import SwiftUI

public struct BackHeader: View {
    let title: String
    var onBack: () -> Void

    public init(title: String, onBack: @escaping () -> Void = {}) {
        self.title = title
        self.onBack = onBack
    }

    public var body: some View {
        HeaderBar {
            CircleIconButton(iconName: "IconBack", bundle: .module, action: onBack)
        } trailing: {
            Color.clear.frame(width: 50, height: 50)
        }
        .overlay(
            Text(title)
                .font(AppFont.inter(24, .semibold))
                .tracking(-0.72)
                .foregroundColor(AppColor.dark)
        )
    }
}

#Preview {
    VStack(spacing: 0) {
        BackHeader(title: "Settings")
        Spacer()
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .background(AppColor.canvas)
}
