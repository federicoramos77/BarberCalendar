import SwiftUI

struct LoadingView: View {
    var body: some View {
        VStack(spacing: 0) {
            // Skeleton header
            HStack {
                RoundedRectangle(cornerRadius: 8)
                    .fill(AppColors.skeletonBase)
                    .frame(width: 120, height: 30)
                    .shimmer(cornerRadius: 8)
                Spacer()
                Circle()
                    .fill(AppColors.skeletonBase)
                    .frame(width: 36, height: 36)
                    .shimmer(cornerRadius: 18)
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
                        RoundedRectangle(cornerRadius: 10)
                            .fill(AppColors.skeletonBase)
                            .frame(width: 38, height: 48)
                    }
                    .frame(width: AppSpacing.dayStripItemWidth)
                    .shimmer(cornerRadius: i == 3 ? 12 : 10)
                }
            }
            .padding(.horizontal, AppSpacing.screenHorizontalPadding)
            .padding(.vertical, 16)

            // Skeleton time grid matching TimeGridView layout
            GeometryReader { geo in
                ScrollView(.vertical, showsIndicators: false) {
                    ZStack(alignment: .topLeading) {
                        // Hour rows
                        VStack(spacing: 0) {
                            ForEach(AppSpacing.gridStartHour..<AppSpacing.gridEndHour, id: \.self) { _ in
                                skeletonHourRow()
                                    .frame(height: AppSpacing.hourRowHeight)
                            }
                        }

                        // Skeleton appointment cards
                        skeletonCardsLayer(availableWidth: geo.size.width)
                    }
                    .frame(height: AppSpacing.totalGridHeight, alignment: .topLeading)
                }
            }
        }
    }

    // MARK: - Skeleton Hour Row

    private func skeletonHourRow() -> some View {
        HStack(alignment: .top, spacing: 0) {
            HStack(spacing: 4) {
                RoundedRectangle(cornerRadius: 3)
                    .fill(AppColors.skeletonBase)
                    .frame(width: 14, height: 12)
                RoundedRectangle(cornerRadius: 3)
                    .fill(AppColors.skeletonBase)
                    .frame(width: 14, height: 10)
            }
            .frame(width: AppSpacing.timeGridLeadingWidth, alignment: .leading)
            .offset(y: -7)
            .shimmer(cornerRadius: 3)

            DashedLineSkeleton()
                .stroke(style: StrokeStyle(lineWidth: 1, dash: [4, 4]))
                .foregroundStyle(AppColors.skeletonBase)
                .frame(height: 1)
        }
        .padding(.leading, AppSpacing.screenHorizontalPadding)
    }

    // MARK: - Skeleton Cards Layer

    @ViewBuilder
    private func skeletonCardsLayer(availableWidth: CGFloat) -> some View {
        let cardWidth = availableWidth
            - AppSpacing.timeGridLeadingWidth
            - AppSpacing.screenHorizontalPadding * 2

        let xOffset = AppSpacing.screenHorizontalPadding + AppSpacing.timeGridLeadingWidth

        // Card at ~7:30am (0.5 hours from grid start)
        skeletonCard(height: 70, linesCount: 2, showBadge: true)
            .frame(width: cardWidth)
            .offset(x: xOffset, y: 0.5 * AppSpacing.hourRowHeight)

        // Card at ~9:00am (2 hours from grid start)
        skeletonCard(height: 90, linesCount: 3, showBadge: false)
            .frame(width: cardWidth)
            .offset(x: xOffset, y: 2.0 * AppSpacing.hourRowHeight)

        // Card at ~10:30am (3.5 hours from grid start)
        skeletonCard(height: 80, linesCount: 3, showBadge: true)
            .frame(width: cardWidth)
            .offset(x: xOffset, y: 3.5 * AppSpacing.hourRowHeight)

        // Card at ~12:30pm (5.5 hours from grid start)
        skeletonCard(height: 70, linesCount: 2, showBadge: true)
            .frame(width: cardWidth)
            .offset(x: xOffset, y: 5.5 * AppSpacing.hourRowHeight)
    }

    // MARK: - Skeleton Card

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
        .shimmer(cornerRadius: AppSpacing.cardCornerRadius)
    }
}

// MARK: - Dashed Line Shape

private struct DashedLineSkeleton: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: 0, y: rect.midY))
        path.addLine(to: CGPoint(x: rect.width, y: rect.midY))
        return path
    }
}

#Preview {
    LoadingView()
        .background(AppColors.screenBackground)
        .preferredColorScheme(.dark)
}
