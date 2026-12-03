import SwiftUI

struct ContentView: View {
    @State private var isLoading = true
    @State private var isOfflineFallback = false

    var body: some View {
        ZStack(alignment: .top) {
            TripWebView(
                liveURL: URL(string: "https://buddhimal.github.io/Thailand/")!,
                isLoading: $isLoading,
                isOfflineFallback: $isOfflineFallback
            )
            .ignoresSafeArea()

            if isLoading {
                ProgressView()
                    .progressViewStyle(.circular)
                    .padding(14)
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))
                    .padding(.top, 90)
            }
        }
    }
}
