//
//  PageIndicator.swift
//  OriaDesignSystem
//
//  A row of swiper dots, with the active page filled by the brand gradient.
//

import SwiftUI

public struct PageIndicator: View {
    let count: Int
    let index: Int

    public init(count: Int, index: Int) {
        self.count = count
        self.index = index
    }

    public var body: some View {
        HStack(spacing: 12) {
            ForEach(0..<count, id: \.self) { dot in
                Circle()
                    .fill(dot == index ? activeFill : AnyShapeStyle(AppColor.dark.opacity(0.3)))
                    .frame(width: 6, height: 6)
            }
        }
    }

    private var activeFill: AnyShapeStyle {
        AnyShapeStyle(
            LinearGradient(
                colors: [AppColor.buttonGradientTop, AppColor.buttonGradientBottom],
                startPoint: .topLeading, endPoint: .bottomTrailing
            )
        )
    }
}

#Preview {
    PageIndicator(count: 4, index: 1)
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(AppColor.canvas)
}
