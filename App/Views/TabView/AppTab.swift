import SwiftUI

enum AppTab: CaseIterable, Hashable {
    
    case main
    case students
    case homework
    case schedule
}

// MARK: - Properties

extension AppTab {
    
    var title: LocalizedStringKey {
        switch self {
        case .main:
            "Главная"
        case .students:
            "Ученики"
        case .homework:
            "Журнал"
        case .schedule:
            "Расписание"
        }
    }
    
    var systemImage: String {
        switch self {
        case .main:
            "house"
        case .students:
            "person.3"
        case .homework:
            "list.bullet.page"
        case .schedule:
            "calendar"
        }
    }
    
    @ViewBuilder
    var content: some View {
        switch self {
        case .main:
            MainView()
        case .students:
            TBDView() // TODO: - HW-11
        case .homework:
            TBDView() // TODO: - HW-07
        case .schedule:
            TBDView() // TODO: - HW-10
        }
    }
}
