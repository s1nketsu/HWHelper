import SwiftUI

struct AppTabView: View {
    
    // MARK: - Body
    
    var body: some View {
        TabView {
            ForEach(AppTab.allCases, id: \.self) { tab in
                Tab(tab.title, systemImage: tab.systemImage) {
                    tab.content
                }
            }
        }
    }
}
