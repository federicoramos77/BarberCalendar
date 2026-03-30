import SwiftUI

struct ShimmerModifier: ViewModifier {
    var cornerRadius: CGFloat = 0
    @State private var phase: CGFloat = -1

    func body(content: Content) -> some View {
        content
            .overlay(
                GeometryReader { geo in
                    LinearGradient(
                        colors: [
                            .clear,
                            AppColors.skeletonHighlight.opacity(0.6),
                            .clear,
                        ],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                    .frame(width: geo.size.width * 0.6)
                    .offset(x: phase * geo.size.width)
                }
                .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
            )
            .onAppear {
                withAnimation(
                    .linear(duration: 1.5)
                        .repeatForever(autoreverses: false)
                ) {
                    phase = 1.5
                }
            }
    }
}

extension View {
    func shimmer(cornerRadius: CGFloat = 0) -> some View {
        modifier(ShimmerModifier(cornerRadius: cornerRadius))
    }
}
