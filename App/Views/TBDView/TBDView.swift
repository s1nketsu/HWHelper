import SwiftUI

struct TBDView: View {
    
    // MARK: - Body
    
    var body: some View {
        contentView
    }
}

private extension TBDView {
    
    var contentView: some View {
        VStack(spacing: 8) {
            Image(systemName: "hammer.fill")
                .resizable()
                .frame(width: 80, height: 80)
            
            Text("В разработке")
                .font(
                    .system(size: 22)
                    .weight(.semibold)
                )
                
        }
        .padding(16)
        .background {
            RoundedRectangle(cornerRadius: 16)
                .fill(.accent100)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    TBDView()
}
