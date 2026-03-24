import SwiftUI

struct SplashScreenView: View {
    let namespace: Namespace.ID
    let onFinish: () -> Void

    @State private var logoOpacity = 0.0
    @State private var isFinished = false

    var body: some View {
        ZStack {
            Color.white
                .ignoresSafeArea()

            Image("appLogo")
                .resizable()
                .scaledToFit()
                .frame(width: 200, height: 200)
                .matchedGeometryEffect(id: "appLogoHero", in: namespace)
                .opacity(logoOpacity)
                .accessibilityLabel("Healthier Me logo")
        }
        .onAppear {
            withAnimation(.easeIn(duration: 0.8)) {
                logoOpacity = 1
            }

            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                isFinished = true
            }
        }
        .onChange(of: isFinished) { _, newValue in
            if newValue {
                onFinish()
            }
        }
    }
}
