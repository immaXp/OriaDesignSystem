//
//  PillToggle.swift
//  OriaDesignSystem
//
//  A compact pill switch with a white knob. Reusable wherever a small on/off
//  control is needed.
//

import SwiftUI

public struct PillToggle: View {
    @Binding var isOn: Bool
    var onColor: Color
    var offColor: Color

    public init(
        isOn: Binding<Bool>,
        onColor: Color = AppColor.dark,
        offColor: Color = AppColor.toggleTrack
    ) {
        self._isOn = isOn
        self.onColor = onColor
        self.offColor = offColor
    }

    public var body: some View {
        Capsule()
            .fill(isOn ? onColor : offColor)
            .frame(width: 65, height: 36)
            .overlay(alignment: isOn ? .trailing : .leading) {
                Circle()
                    .fill(AppColor.canvas)
                    .frame(width: 30, height: 30)
                    .shadow(color: .black.opacity(0.15), radius: 2, y: 1)
                    .padding(.horizontal, 3)
            }
            .onTapGesture {
                withAnimation(Motion.control) {
                    isOn.toggle()
                }
            }
    }
}

#Preview {
    StatefulPreviewWrapper(true) { PillToggle(isOn: $0) }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(AppColor.canvas)
}
