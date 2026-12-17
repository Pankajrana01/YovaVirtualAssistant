import SwiftUI

enum AppTab: Hashable {
    case home
    case assistant
    case planner
    case profile
}

struct RootView: View {
    @State private var selectedTab: AppTab = .home

    var body: some View {
        ZStack(alignment: .bottom) {
            Group {
                switch selectedTab {
                case .home:
                    HomeView(selectedTab: $selectedTab)
                case .assistant:
                    AssistantChatView()
                case .planner:
                    PlannerView()
                case .profile:
                    ProfileView()
                }
            }

            FloatingTabBar(selectedTab: $selectedTab)
        }
    }
}

struct FloatingTabBar: View {
    @Binding var selectedTab: AppTab

    var body: some View {
        HStack(spacing: 6) {
            tab(.home, "house.fill")
            tab(.assistant, "sparkles")
            tab(.planner, "calendar")
            tab(.profile, "person.fill")
        }
        .padding(7)
        .background(.ultraThinMaterial.opacity(0.92), in: Capsule())
        .overlay(Capsule().stroke(.white.opacity(0.14), lineWidth: 1))
        .shadow(color: .black.opacity(0.28), radius: 22, y: 12)
        .padding(.horizontal, 28)
        .padding(.bottom, 10)
    }

    @ViewBuilder
    private func tab(_ tab: AppTab, _ icon: String) -> some View {
        Button {
            withAnimation(.spring(response: 0.35, dampingFraction: 0.78)) {
                selectedTab = tab
            }
        } label: {
            Image(systemName: icon)
                .font(.system(size: 17, weight: .semibold))
                .foregroundStyle(selectedTab == tab ? AssistantTheme.dark : .white)
                .frame(maxWidth: .infinity)
                .frame(height: 46)
                .background {
                    if selectedTab == tab {
                        Capsule().fill(AssistantTheme.amberGradient)
                    }
                }
        }
        .buttonStyle(.plain)
    }
}
