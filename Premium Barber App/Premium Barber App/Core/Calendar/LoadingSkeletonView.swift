import SwiftUI

struct LoadingSkeletonView: View {
    var body: some View {
        VStack(spacing: 0) {
            // Skeleton header
            HStack {
                RoundedRectangle(cornerRadius: 8)
                    .fill(AppColors.skeletonBase)
                    .frame(width: 120, height: 30)
                    .shimmer()
                Spacer()
                Circle()
                    .fill(AppColors.skeletonBase)
                    .frame(width: 36, height: 36)
                    .shimmer()
            }
            .padding(.horizontal, AppSpacing.screenHorizontalPadding)
            .padding(.top, 8)

            // Skeleton day strip
            HStack(spacing: AppSpacing.dayStripSpacing) {
                ForEach(0..<7, id: \.self) { i in
                    VStack(spacing: 6) {
                        RoundedRectangle(cornerRadius: 4)
                            .fill(AppColors.skeletonBase)
                            .frame(width: 22, height: 12)
                        RoundedRectangle(cornerRadius: i == 3 ? 12 : 10)
                            .fill(AppColors.skeletonBase)
                            .frame(width: i == 3 ? 40 : 38, height: i == 3 ? 46 : 38)
                    }
                    .frame(width: AppSpacing.dayStripItemWidth)
                    .shimmer()
                }
            }
            .padding(.horizontal, AppSpacing.screenHorizontalPadding)
            .padding(.vertical, 16)

            // Skeleton time label
            HStack {
                RoundedRectangle(cornerRadius: 4)
                    .fill(AppColors.skeletonBase)
                    .frame(width: 30, height: 12)
                    .shimmer()
                Spacer()
            }
            .padding(.horizontal, AppSpacing.screenHorizontalPadding)
            .padding(.top, 8)

            // Skeleton cards
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 32) {
                    // Card 1: with badge placeholder
                    skeletonCard(height: 70, linesCount: 2, showBadge: true)

                    // Card 2: no badge
                    skeletonCard(height: 90, linesCount: 3, showBadge: false)

                    // Time label
                    HStack {
                        RoundedRectangle(cornerRadius: 4)
                            .fill(AppColors.skeletonBase)
                            .frame(width: 30, height: 12)
                            .shimmer()
                        Spacer()
                    }

                    // Card 3: with badge
                    skeletonCard(height: 80, linesCount: 3, showBadge: true)

                    // Card 4: small
                    skeletonCard(height: 50, linesCount: 2, showBadge: true)
                }
                .padding(.horizontal, AppSpacing.screenHorizontalPadding)
                .padding(.leading, AppSpacing.timeGridLeadingWidth)
                .padding(.top, 16)
            }
        }
    }

    private func skeletonCard(height: CGFloat, linesCount: Int, showBadge: Bool) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 8) {
                RoundedRectangle(cornerRadius: 4)
                    .fill(AppColors.skeletonHighlight)
                    .frame(width: 100, height: 12)
                RoundedRectangle(cornerRadius: 4)
                    .fill(AppColors.skeletonHighlight)
                    .frame(width: 50, height: 12)
                Spacer()
                if showBadge {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(AppColors.skeletonHighlight)
                        .frame(width: 60, height: 18)
                }
            }

            if linesCount >= 2 {
                RoundedRectangle(cornerRadius: 4)
                    .fill(AppColors.skeletonHighlight)
                    .frame(width: 140, height: 10)
            }

            if linesCount >= 3 {
                RoundedRectangle(cornerRadius: 4)
                    .fill(AppColors.skeletonHighlight)
                    .frame(width: 100, height: 10)
            }

            Spacer()
        }
        .padding(AppSpacing.cardPadding)
        .frame(maxWidth: .infinity, alignment: .leading)
        .frame(height: height)
        .background(AppColors.skeletonBase)
        .clipShape(RoundedRectangle(cornerRadius: AppSpacing.cardCornerRadius))
        .shimmer()
    }
}

#Preview {
    LoadingSkeletonView()
        .background(AppColors.screenBackground)
        .preferredColorScheme(.dark)
}
