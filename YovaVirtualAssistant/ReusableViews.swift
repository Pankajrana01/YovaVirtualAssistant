import SwiftUI

struct AppBackground: View {
    var body: some View {
        ZStack {
            AssistantTheme.background

            RadialGradient(
                colors: [.white.opacity(0.10), .clear],
                center: .topTrailing,
                startRadius: 0,
                endRadius: 420
            )

            RadialGradient(
                colors: [AssistantTheme.peach.opacity(0.08), .clear],
                center: .leading,
                startRadius: 10,
                endRadius: 340
            )
        }
        .ignoresSafeArea()
    }
}

struct GlassIconButton: View {
    let systemName: String
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: systemName)
                .font(.system(size: 17, weight: .semibold))
                .foregroundStyle(.white)
                .frame(width: 44, height: 44)
                .background(.ultraThinMaterial.opacity(0.65), in: Circle())
                .overlay(Circle().stroke(.white.opacity(0.16), lineWidth: 1))
        }
        .buttonStyle(.plain)
    }
}

struct SectionTitle: View {
    let title: String
    var trailing: String? = nil
    var action: (() -> Void)? = nil

    var body: some View {
        HStack {
            Text(title)
                .font(AssistantTheme.condensed(24, weight: .semibold))
                .foregroundStyle(.white)

            Spacer()

            if let trailing, let action {
                Button(trailing, action: action)
                    .font(AssistantTheme.condensed(14, weight: .semibold))
                    .foregroundStyle(AssistantTheme.amber)
            }
        }
    }
}

struct AssistantOrb: View {
    @State private var pulse = false
    @State private var rotate = false

    var body: some View {
        ZStack {
            Circle()
                .fill(AssistantTheme.amber.opacity(0.22))
                .frame(width: pulse ? 78 : 64, height: pulse ? 78 : 64)
                .blur(radius: 10)

            Circle()
                .fill(AssistantTheme.amberGradient)

            Circle()
                .stroke(.white.opacity(0.45), lineWidth: 1)
                .padding(5)

            Circle()
                .trim(from: 0.05, to: 0.70)
                .stroke(.white.opacity(0.85), style: StrokeStyle(lineWidth: 2, lineCap: .round))
                .padding(13)
                .rotationEffect(.degrees(rotate ? 360 : 0))

            Image(systemName: "waveform")
                .font(.system(size: 17, weight: .bold))
                .foregroundStyle(.white)
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 1.7).repeatForever(autoreverses: true)) {
                pulse = true
            }
            withAnimation(.linear(duration: 7).repeatForever(autoreverses: false)) {
                rotate = true
            }
        }
    }
}

struct YovaCardModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .shadow(color: .black.opacity(0.22), radius: 18, x: 0, y: 10)
            .overlay {
                RoundedRectangle(cornerRadius: 34, style: .continuous)
                    .stroke(.white.opacity(0.06), lineWidth: 1)
            }
    }
}

extension View {
    func yovaCard() -> some View {
        modifier(YovaCardModifier())
    }
}
