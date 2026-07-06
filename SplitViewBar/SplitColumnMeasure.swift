//
//  SplitColumntMeasure.swift
//  SplitViewBar
//
//  Created by Sergey Tristan on 06.07.2026.
//

import SwiftUI

struct SplitColumnMeasure: ViewModifier {
    @Binding var rect:CGRect
    func body(content: Content) -> some View {
        content
            .onGeometryChange(for: CGRect.self) { geometry in
                geometry.frame(in: .global)
            } action: { oldRect, newRect in
                guard newRect != .zero else { return }
                guard oldRect != newRect else { return }
                rect = newRect
            }
    }
}

extension View {
    func measureColumn(_ rect: Binding<CGRect>) -> some View {
        modifier(SplitColumnMeasure(rect: rect))
    }
}
