import SwiftUI

enum AppTab: CaseIterable, Hashable {
    
    case main
}

// MARK: - Properties

extension AppTab {
    
    var title: LocalizedStringKey {
        switch self {
        case .main:
            "Главная"
        }
    }
    
    var systemImage: String {
        switch self {
        case .main:
            "house"
        }
    }
    
    @ViewBuilder
    var content: some View {
        switch self {
        case .main:
            MainView()
        }
    }
}
