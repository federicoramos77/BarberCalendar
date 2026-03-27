import SwiftUI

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
