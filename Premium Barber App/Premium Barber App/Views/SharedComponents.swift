import SwiftUI

struct BadgeCapsule: View {
    let text: String
    let textColor: Color

    var body: some View {
        Text(text)
            .font(AppTypography.subtitle3Semibold)
            .foregroundStyle(textColor)
            .padding(.horizontal, 8)
            .padding(.vertical, 3)
            .overlay(Capsule().stroke(textColor.opacity(0.4), lineWidth: 1))
            .fixedSize()
    }
}

struct CreamCapsuleButton: View {
    let label: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(label)
                .font(AppTypography.button1Semibold)
                .foregroundStyle(AppColors.buttonText)
                .padding(.horizontal, 32)
                .padding(.vertical, 14)
                .background(AppColors.buttonBackground)
                .clipShape(Capsule())
        }
        .padding(.top, 8)
    }
}
