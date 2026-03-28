import SwiftUI

struct BadgeCapsule: View {
    let text: String
    let textColor: Color

    var body: some View {
        Text(text)
            .font(AppTypography.statusBold)
            .foregroundStyle(textColor)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .overlay(Capsule().stroke(textColor.opacity(0.4), lineWidth: 1))
    }
}
