import SwiftUI

struct AssistantChatView: View {
    @EnvironmentObject private var appState: AppState
    @State private var input = ""
    @State private var isListening = false

    var body: some View {
        ZStack {
            AppBackground()

            VStack(spacing: 0) {
                header

                ScrollViewReader { proxy in
                    ScrollView(showsIndicators: false) {
                        LazyVStack(spacing: 14) {
                            assistantHero

                            ForEach(appState.chat) { message in
                                messageBubble(message)
                                    .id(message.id)
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.bottom, 130)
                    }
                    .onChange(of: appState.chat.count) { _, _ in
                        if let last = appState.chat.last {
                            withAnimation {
                                proxy.scrollTo(last.id, anchor: .bottom)
                            }
                        }
                    }
                }
            }

            composer
                .frame(maxHeight: .infinity, alignment: .bottom)
                .padding(.bottom, 76)
        }
        .preferredColorScheme(.dark)
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 0) {
                Text("YOVA Assistant")
                    .font(AssistantTheme.condensed(28, weight: .semibold))
                    .foregroundStyle(.white)

                Text("Local smart assistant demo")
                    .font(AssistantTheme.condensed(12))
                    .foregroundStyle(AssistantTheme.muted)
            }

            Spacer()

            GlassIconButton(systemName: "trash") {
                appState.chat = [
                    .init(role: .assistant, text: "Fresh start. What should we work on?")
                ]
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 12)
        .padding(.bottom, 10)
    }

    private var assistantHero: some View {
        VStack(spacing: 14) {
            AssistantOrb()
                .frame(width: 74, height: 74)

            Text(isListening ? "Listening…" : "Ask me anything")
                .font(AssistantTheme.condensed(24, weight: .semibold))
                .foregroundStyle(.white)

            Text("Plan your day, capture ideas, organize tasks, or brainstorm a solution.")
                .font(AssistantTheme.condensed(14))
                .multilineTextAlignment(.center)
                .foregroundStyle(AssistantTheme.muted)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 26)
    }

    @ViewBuilder
    private func messageBubble(_ message: ChatMessage) -> some View {
        HStack {
            if message.role == .user { Spacer(minLength: 50) }

            Text(message.text)
                .font(AssistantTheme.condensed(15))
                .foregroundStyle(message.role == .user ? AssistantTheme.dark : .white)
                .padding(.horizontal, 16)
                .padding(.vertical, 13)
                .background(
                    message.role == .user
                    ? AnyShapeStyle(AssistantTheme.cream)
                    : AnyShapeStyle(Color.white.opacity(0.07)),
                    in: RoundedRectangle(cornerRadius: 22, style: .continuous)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 22)
                        .stroke(.white.opacity(message.role == .user ? 0 : 0.08), lineWidth: 1)
                )

            if message.role == .assistant { Spacer(minLength: 50) }
        }
    }

    private var composer: some View {
        HStack(spacing: 10) {
            Button {
                withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
                    isListening.toggle()
                }

                if isListening {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                        input = "Help me plan my day"
                        isListening = false
                    }
                }
            } label: {
                Image(systemName: isListening ? "waveform.circle.fill" : "mic.fill")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(isListening ? AssistantTheme.dark : .white)
                    .frame(width: 44, height: 44)
                    .background(isListening ? AssistantTheme.amber : .white.opacity(0.08), in: Circle())
            }

            TextField("Message YOVA…", text: $input, axis: .vertical)
                .font(AssistantTheme.condensed(15))
                .foregroundStyle(.white)
                .lineLimit(1...4)

            Button {
                let value = input
                input = ""
                appState.sendMessage(value)
            } label: {
                Image(systemName: "arrow.up")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(AssistantTheme.dark)
                    .frame(width: 42, height: 42)
                    .background(AssistantTheme.amberGradient, in: Circle())
            }
            .disabled(input.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            .opacity(input.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? 0.45 : 1)
        }
        .padding(10)
        .background(.ultraThinMaterial.opacity(0.95), in: RoundedRectangle(cornerRadius: 28, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 28).stroke(.white.opacity(0.12), lineWidth: 1))
        .padding(.horizontal, 18)
    }
}
