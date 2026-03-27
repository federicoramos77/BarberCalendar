import SwiftUI

struct CalendarDayView: View {
    @State private var viewModel = CalendarDayViewModel()

    private var showHeader: Bool {
        if case .loading = viewModel.dayState { return false }
        if case .error = viewModel.dayState { return false }
        return true
    }

    var body: some View {
        VStack(spacing: 0) {
            if showHeader {
                HeaderView(
                    monthName: viewModel.currentMonth,
                    showTodayPill: viewModel.showTodayPill,
                    onTodayTapped: { viewModel.tapTodayPill() },
                    onChevronTapped: {}
                )
                DayStripView(
                    days: viewModel.weekDays,
                    selectedDate: viewModel.selectedDate,
                    onDaySelected: { date in viewModel.selectDate(date) }
                )
            }

            switch viewModel.dayState {
            case .loading:
                LoadingSkeletonView()

            case .error:
                ErrorStateView(onRetry: { viewModel.retry() })

            case .todayWithAppointments, .futureWithAppointments:
                TimeGridView(
                    appointments: viewModel.appointments,
                    showCurrentTimeIndicator: viewModel.isSelectedDateToday
                )

            case .todayEmpty, .futureEmpty:
                EmptyStateView()
                TimeGridView(
                    appointments: [],
                    showCurrentTimeIndicator: viewModel.isSelectedDateToday
                )

            case .todayDayOff:
                DayOffView(isToday: true, barberName: "malik")

            case .futureDayOff:
                DayOffView(isToday: false, barberName: "malik")
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(AppColors.screenBackground.ignoresSafeArea())
        .animation(.easeInOut(duration: 0.3), value: viewModel.dayState)
        .onAppear {
            viewModel.loadInitialData()
        }
    }
}

#Preview {
    CalendarDayView()
        .preferredColorScheme(.dark)
}
