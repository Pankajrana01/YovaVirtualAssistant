import SwiftUI

struct ProfileView: View {
    @EnvironmentObject private var appState: AppState
    @AppStorage("yova.haptics") private var haptics = true
    @AppStorage("yova.compactMode") private var compactMode = false

    var body: some View {
        ZStack {
            AppBackground()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 24) {
                    header
                    profileCard
                    settingsCard
                    aboutCard
                    Spacer().frame(height: 110)
                }
                .padding(.horizontal, 20)
                .padding(.top, 12)
            }
        }
        .preferredColorScheme(.dark)
    }

    private var header: some View {
        HStack {
            Text("Profile")
                .font(AssistantTheme.condensed(34, weight: .semibold))
                .foregroundStyle(.white)

            Spacer()
        }
    }

    private var profileCard: some View {
        VStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(AssistantTheme.amberGradient)
                    .frame(width: 92, height: 92)

                Text(String(appState.userName.prefix(1)).uppercased())
                    .font(AssistantTheme.condensed(42, weight: .bold))
                    .foregroundStyle(AssistantTheme.dark)
            }

            TextField("Name", text: $appState.userName)
                .multilineTextAlignment(.center)
                .font(AssistantTheme.condensed(28, weight: .semibold))
                .foregroundStyle(.white)

            Text("Make YOVA feel like your personal workspace.")
                .font(AssistantTheme.condensed(13))
                .foregroundStyle(AssistantTheme.muted)
        }
        .frame(maxWidth: .infinity)
        .padding(24)
        .background(.white.opacity(0.055), in: RoundedRectangle(cornerRadius: 32))
        .overlay(RoundedRectangle(cornerRadius: 32).stroke(.white.opacity(0.08), lineWidth: 1))
    }

    private var settingsCard: some View {
        VStack(spacing: 4) {
            settingToggle("Haptic feedback", icon: "iphone.radiowaves.left.and.right", value: $haptics)
            settingToggle("Compact dashboard", icon: "rectangle.grid.2x2", value: $compactMode)
        }
        .padding(8)
        .background(.white.opacity(0.05), in: RoundedRectangle(cornerRadius: 26))
    }

    private func settingToggle(_ title: String, icon: String, value: Binding<Bool>) -> some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundStyle(AssistantTheme.amber)
                .frame(width: 28)

            Text(title)
                .font(AssistantTheme.condensed(16, weight: .semibold))
                .foregroundStyle(.white)

            Spacer()

            Toggle("", isOn: value)
                .labelsHidden()
                .tint(AssistantTheme.amber)
        }
        .padding(14)
    }

    private var aboutCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("About this build")
                .font(AssistantTheme.condensed(20, weight: .semibold))
                .foregroundStyle(.white)

            Text("This version is fully interactive with local persistence for tasks, notes, planner items, profile name and chat history.")
                .font(AssistantTheme.condensed(14))
                .foregroundStyle(AssistantTheme.muted)

            Text("The assistant currently uses local smart replies so the app works without API keys. You can later connect the sendMessage function to your preferred AI backend.")
                .font(AssistantTheme.condensed(14))
                .foregroundStyle(AssistantTheme.muted)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(20)
        .background(AssistantTheme.dark.opacity(0.45), in: RoundedRectangle(cornerRadius: 28))
    }
}
