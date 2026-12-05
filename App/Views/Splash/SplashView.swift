import SwiftUI

struct SplashView<Content: View>: View {
    
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var showsSplash = true
    @State private var revealProgress: CGFloat = 0
    
    private let content: Content
    
    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }
    
    var body: some View {
        content
            .allowsHitTesting(!showsSplash)
            .accessibilityHidden(showsSplash)
            .overlay {
                if showsSplash {
                    GeometryReader { proxy in
                        SplashArtwork(progress: revealProgress, screenSize: proxy.size)
                    }
                    .ignoresSafeArea()
                    .accessibilityHidden(true)
                    .transition(.identity)
                }
            }
            .task {
                await revealContent()
            }
    }
    
    private func revealContent() async {
        guard showsSplash,
              revealProgress == 0 else { return }
        
        do {
            try await Task.sleep(for: .seconds(1))
        } catch {
            return
        }
        
        if reduceMotion {
            showsSplash = false
            return
        }
        
        withAnimation(.easeInOut(duration: 0.5), completionCriteria: .removed) {
            revealProgress = 1
        } completion: {
            showsSplash = false
        }
    }
}

private struct SplashArtwork: View, Animatable {
    
    var progress: CGFloat
    let screenSize: CGSize
    
    private let logoSize: CGFloat = 205
    private let revealAnchor = UnitPoint(x: 0.38, y: 0.5)
    
    var animatableData: CGFloat {
        get { progress }
        set { progress = newValue }
    }
    
    var body: some View {
        let maskOpacity = min(progress * 50, 1)
        
        ZStack {
            Color(.sRGB, red: 42.0 / 255, green: 168.0 / 255, blue: 74.0 / 255)
            logo.opacity(1 - maskOpacity)
            logo
                .scaleEffect(pow(coveringScale, progress), anchor: revealAnchor)
                .opacity(maskOpacity)
                .blendMode(.destinationOut)
        }
        .compositingGroup()
    }
    
    private var logo: some View {
        Image(.logoPlain)
            .resizable()
            .scaledToFit()
            .frame(width: logoSize, height: logoSize)
    }
    
    private var coveringScale: CGFloat {
        // This opaque rectangle sits inside the right stem of H and expands past all screen edges.
        let opaqueWidth = logoSize * 0.075
        let opaqueHeight = logoSize * 0.30
        let horizontalOffset = abs(revealAnchor.x - 0.5) * logoSize
        let scaleX = (screenSize.width + 2 * horizontalOffset) / opaqueWidth
        let scaleY = screenSize.height / opaqueHeight
        
        return max(1, scaleX, scaleY)
    }
}
