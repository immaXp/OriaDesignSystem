//
//  ImagePreview.swift
//  OriaDesignSystem
//
//  A full-screen viewer for a tapped image (gallery tile or chat image), styled
//  in the frosted glass language. Tap anywhere or the close button to dismiss;
//  the image springs in. `imageName` resolves from `imageBundle` (defaults to
//  the consuming app's `.main` bundle).
//

import SwiftUI

public struct ImagePreview: View {
    let imageName: String
    var imageBundle: Bundle?
    var onClose: () -> Void

    @State private var shown = false

    public init(
        imageName: String,
        imageBundle: Bundle? = .main,
        onClose: @escaping () -> Void
    ) {
        self.imageName = imageName
        self.imageBundle = imageBundle
        self.onClose = onClose
    }

    public var body: some View {
        ZStack {
            // Frosted glass backdrop, matching the menu / tools overlays.
            Rectangle()
                .fill(.ultraThinMaterial)
                .overlay(Color.black.opacity(0.12))
                .ignoresSafeArea()

            // The image as an enlarged glass card (same corner + hairline as the tiles).
            Image(imageName, bundle: imageBundle)
                .resizable()
                .scaledToFit()
                .clipShape(RoundedRectangle(cornerRadius: Radius.image))
                .overlay(RoundedRectangle(cornerRadius: Radius.image).stroke(AppColor.glassBorderStrong, lineWidth: 1))
                .padding(.horizontal, Spacing.xl)
                .scaleEffect(shown ? 1 : 0.8)
                .onAppear {
                    withAnimation(Motion.pop) { shown = true }
                }

            VStack {
                HStack {
                    Spacer()
                    CircleIconButton(iconName: "IconClose", bundle: .module, action: onClose)
                }
                Spacer()
            }
            .padding(Spacing.xl)
        }
        .contentShape(Rectangle())
        .onTapGesture(perform: onClose)
    }
}

#Preview {
    ImagePreview(imageName: "IconStar", imageBundle: .module) {}
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(AppColor.canvas)
}
