import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var appState: AppState
    @State private var showsOnboarding: Bool = !OnboardingStore.isCompletedForCurrentBuild()

    var body: some View {
        NavigationStack {
            PatchHackView()
        }
        .task {
            if !appState.autoRunAttempted {
                appState.autoRunAttempted = true
                await appState.runExploitIfNeeded()
            }
        }
        .fullScreenCover(isPresented: $showsOnboarding) {
            OnboardingView {
                OnboardingStore.markCompleted()
                showsOnboarding = false
            }
            .environmentObject(appState)
            .environment(\.appLanguage, appState.language)
        }
    }
}
