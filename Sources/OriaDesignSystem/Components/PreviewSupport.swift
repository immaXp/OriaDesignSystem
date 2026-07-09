//
//  PreviewSupport.swift
//  OriaDesignSystem
//
//  Preview-only helpers. Not part of the public API.
//

#if DEBUG
import SwiftUI

/// Drives a `@Binding` from local state so binding-based components can be
/// previewed interactively in isolation.
struct StatefulPreviewWrapper<Value, Content: View>: View {
    @State private var value: Value
    let content: (Binding<Value>) -> Content

    init(_ initial: Value, @ViewBuilder content: @escaping (Binding<Value>) -> Content) {
        self._value = State(initialValue: initial)
        self.content = content
    }

    var body: some View { content($value) }
}
#endif
