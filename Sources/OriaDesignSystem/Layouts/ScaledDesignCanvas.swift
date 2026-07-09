//
//  ScaledDesignCanvas.swift
//  OriaDesignSystem
//
//  Lays out its content in a fixed design coordinate space and uniformly scales
//  it to the available width. This lets a pixel-spec'd design (e.g. a 393×852
//  Figma frame) render faithfully on any device width — children can use the
//  design's exact offsets and sizes without per-device math.
//

import SwiftUI

public struct ScaledDesignCanvas<Content: View>: View {
    let designSize: CGSize
    @ViewBuilder var content: () -> Content

    public init(
        width: CGFloat,
        height: CGFloat,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.designSize = CGSize(width: width, height: height)
        self.content = content
    }

    public var body: some View {
        GeometryReader { geo in
            let scale = geo.size.width / designSize.width
            content()
                .frame(width: designSize.width, height: designSize.height, alignment: .topLeading)
                .scaleEffect(scale, anchor: .topLeading)
                .frame(width: geo.size.width, height: designSize.height * scale, alignment: .topLeading)
                .frame(maxHeight: .infinity, alignment: .top)
        }
    }
}

#Preview {
    ScaledDesignCanvas(width: 393, height: 852) {
        ZStack(alignment: .topLeading) {
            AppColor.canvas
            Text("393 × 852 design space")
                .font(AppFont.inter(16, .semibold))
                .foregroundColor(AppColor.dark)
                .padding(24)
        }
        .frame(width: 393, height: 852)
    }
}
