
import SwiftUI

struct BottomDetailBar<OverlayContent:View>: ViewModifier {
    @Binding var detailRect:CGRect
    @Binding var columnVisibility:NavigationSplitViewVisibility
    let overlayContent:OverlayContent
    @State private var contanerLeadingPadding:CGFloat = 0
    
    func body(content: Content) -> some View {
        content
            .overlay(alignment: .bottomTrailing) {
                HStack {
                    overlayContent
                }
                .padding(.leading, contanerLeadingPadding)
            }
            .onChange(of: detailRect) { oldValue, newValue in
                calculatePadding(for: newValue.minX)
            }
    }
    
    private func calculatePadding(for newValue: CGFloat) {
        let isBigJump = abs(abs(newValue) - abs(contanerLeadingPadding)) > 300
        if isBigJump {
            if columnVisibility == .detailOnly {
                DispatchQueue.main.async {
                    contanerLeadingPadding = newValue
                }
            } else if newValue > contanerLeadingPadding {
                contanerLeadingPadding = newValue
            }
        } else {
            contanerLeadingPadding = newValue
        }
    }
}

extension View {
    func detailsBar<OverlayContent:View>(detailRect: Binding<CGRect>, columnVisibility: Binding<NavigationSplitViewVisibility>, overlayContent: () -> OverlayContent) -> some View {
        modifier(BottomDetailBar(detailRect: detailRect, columnVisibility: columnVisibility, overlayContent: overlayContent()))
    }
}
