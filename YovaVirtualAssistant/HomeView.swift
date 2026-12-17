import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var appState: AppState
    @Binding var selectedTab: AppTab

    @State private var appeared = false
    @State private var showNewTask = false
    @State private var showNewNote = false
    @State private var taskText = ""

    var body: some View {
        ZStack {
            AppBackground()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 20) {
                    header
                    greeting
                    quickActions
                    dashboard
                    Spacer().frame(height: 110)
                }
                .padding(.horizontal, 20)
                .padding(.top, 10)
            }
        }
        .preferredColorScheme(.dark)
        .onAppear {
            withAnimation(.spring(response: 0.7, dampingFraction: 0.8)) {
                appeared = true
            }
        }
        .sheet(isPresented: $showNewTask) {
            NewTaskSheet(taskText: $taskText) {
                appState.addTask(taskText)
                taskText = ""
                showNewTask = false
            }
            .presentationDetents([.height(240)])
            .presentationDragIndicator(.visible)
        }
        .sheet(isPresented: $showNewNote) {
            NewNoteSheet()
                .environmentObject(appState)
        }
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: -2) {
                Text("YOVA")
                    .font(AssistantTheme.condensed(28, weight: .bold))
                    .foregroundStyle(AssistantTheme.amberGradient)

                Text("Your Virtual Assistant")
                    .font(AssistantTheme.condensed(12))
                    .foregroundStyle(AssistantTheme.muted)
            }

            Spacer()

            GlassIconButton(systemName: "person.crop.circle.fill") {
                selectedTab = .profile
            }
        }
    }

    private var greeting: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Welcome Back!")
                .font(AssistantTheme.condensed(43))
                .foregroundStyle(AssistantTheme.warmWhite)

            Text(appState.userName)
                .font(AssistantTheme.condensed(44, weight: .semibold))
                .foregroundStyle(.white)

            HStack(spacing: 8) {
                Image(systemName: "calendar")
                Text(Date.now.formatted(.dateTime.weekday(.wide).day().month(.wide)))
                Spacer()
                Text("\(appState.tasks.filter { !$0.isDone }.count) tasks left")
                    .foregroundStyle(AssistantTheme.amber)
            }
            .font(AssistantTheme.condensed(14, weight: .semibold))
            .foregroundStyle(AssistantTheme.muted)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .opacity(appeared ? 1 : 0)
        .offset(y: appeared ? 0 : 12)
    }

    private var quickActions: some View {
        HStack(spacing: 12) {
            quickButton("Ask YOVA", icon: "sparkles") {
                selectedTab = .assistant
            }
            quickButton("New Task", icon: "plus") {
                showNewTask = true
            }
            quickButton("New Note", icon: "square.and.pencil") {
                showNewNote = true
            }
        }
    }

    private func quickButton(_ title: String, icon: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            VStack(spacing: 10) {
                Image(systemName: icon)
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundStyle(AssistantTheme.amber)

                Text(title)
                    .font(AssistantTheme.condensed(13, weight: .semibold))
                    .foregroundStyle(.white)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 78)
            .background(.white.opacity(0.055), in: RoundedRectangle(cornerRadius: 24, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: 24).stroke(.white.opacity(0.08), lineWidth: 1))
        }
        .buttonStyle(.plain)
    }

    private var dashboard: some View {
        VStack(spacing: 14) {
            HStack(alignment: .top, spacing: 14) {
                scheduleCard
                notesCard
            }

            HStack(alignment: .top, spacing: 14) {
                brainstormCard
                tasksCard
            }
        }
    }

    private var scheduleCard: some View {
        Button {
            selectedTab = .planner
        } label: {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Text("Schedule")
                        .font(AssistantTheme.condensed(22, weight: .semibold))
                    Spacer()
                    Image(systemName: "arrow.up.right")
                }
                .foregroundStyle(AssistantTheme.dark)

                ForEach(Array(appState.schedule.prefix(2))) { item in
                    VStack(alignment: .leading, spacing: 2) {
                        Text(item.date.formatted(date: .omitted, time: .shortened))
                            .font(AssistantTheme.condensed(12, weight: .semibold))
                        Text(item.title)
                            .font(AssistantTheme.condensed(15, weight: .semibold))
                    }
                    .foregroundStyle(item == appState.schedule.first ? .white : AssistantTheme.dark)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(12)
                    .background(
                        item == appState.schedule.first ? AssistantTheme.dark : AssistantTheme.peach,
                        in: RoundedRectangle(cornerRadius: 24, style: .continuous)
                    )
                }

                Spacer(minLength: 0)
            }
            .padding(16)
            .frame(maxWidth: .infinity, minHeight: 232, alignment: .topLeading)
            .background(AssistantTheme.cream)
            .clipShape(.rect(topLeadingRadius: 42, bottomLeadingRadius: 38, bottomTrailingRadius: 44, topTrailingRadius: 24))
            .yovaCard()
        }
        .buttonStyle(.plain)
    }

    private var notesCard: some View {
        Button {
            showNewNote = true
        } label: {
            VStack(alignment: .leading, spacing: 14) {
                HStack {
                    Text("Notes")
                        .font(AssistantTheme.condensed(21, weight: .semibold))
                    Spacer()
                    Image(systemName: "plus")
                }
                .foregroundStyle(.white)

                ForEach(Array(appState.notes.prefix(2))) { note in
                    VStack(alignment: .leading, spacing: 3) {
                        Text(note.title)
                            .font(AssistantTheme.condensed(14, weight: .semibold))
                            .foregroundStyle(.white)

                        Text(note.body)
                            .font(AssistantTheme.condensed(12))
                            .foregroundStyle(AssistantTheme.muted)
                            .lineLimit(3)
                    }
                }

                Spacer(minLength: 0)
            }
            .padding(16)
            .frame(maxWidth: .infinity, minHeight: 232, alignment: .topLeading)
            .background(
                LinearGradient(
                    colors: [Color(hex: "59413A"), Color(hex: "3B2A25")],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .clipShape(.rect(topLeadingRadius: 28, bottomLeadingRadius: 22, bottomTrailingRadius: 42, topTrailingRadius: 42))
            .yovaCard()
        }
        .buttonStyle(.plain)
    }

    private var brainstormCard: some View {
        Button {
            selectedTab = .assistant
        } label: {
            VStack(alignment: .leading, spacing: 10) {
                Text("Brainstorm")
                    .font(AssistantTheme.condensed(19, weight: .semibold))
                    .foregroundStyle(.white)

                Text("Turn a rough thought into a clear next step.")
                    .font(AssistantTheme.condensed(13))
                    .foregroundStyle(.white.opacity(0.86))

                Spacer()

                HStack {
                    Text("Start idea")
                        .font(AssistantTheme.condensed(13, weight: .semibold))
                    Spacer()
                    Image(systemName: "arrow.up.right")
                }
                .foregroundStyle(.white)
            }
            .padding(16)
            .frame(maxWidth: .infinity, minHeight: 200, alignment: .topLeading)
            .background(AssistantTheme.amberGradient)
            .clipShape(.rect(topLeadingRadius: 34, bottomLeadingRadius: 38, bottomTrailingRadius: 38, topTrailingRadius: 22))
            .yovaCard()
            .rotationEffect(.degrees(-1.5))
        }
        .buttonStyle(.plain)
    }

    private var tasksCard: some View {
        VStack(alignment: .leading, spacing: 9) {
            HStack {
                Text("Tasks")
                    .font(AssistantTheme.condensed(21, weight: .semibold))
                Spacer()
                Button {
                    showNewTask = true
                } label: {
                    Image(systemName: "plus.circle.fill")
                        .font(.system(size: 20))
                }
            }
            .foregroundStyle(AssistantTheme.dark)

            ForEach(Array(appState.tasks.prefix(4))) { task in
                Button {
                    appState.toggleTask(task)
                } label: {
                    HStack(spacing: 7) {
                        Image(systemName: task.isDone ? "checkmark.circle.fill" : "circle")
                            .foregroundStyle(task.isDone ? AssistantTheme.dark : AssistantTheme.peach)

                        Text(task.title)
                            .font(AssistantTheme.condensed(13, weight: .semibold))
                            .foregroundStyle(AssistantTheme.dark)
                            .lineLimit(1)
                            .strikethrough(task.isDone, color: AssistantTheme.dark.opacity(0.45))

                        Spacer()
                    }
                }
                .buttonStyle(.plain)
            }

            Spacer(minLength: 0)
        }
        .padding(16)
        .frame(maxWidth: .infinity, minHeight: 200, alignment: .topLeading)
        .background(AssistantTheme.cream)
        .clipShape(.rect(topLeadingRadius: 22, bottomLeadingRadius: 42, bottomTrailingRadius: 42, topTrailingRadius: 42))
        .yovaCard()
    }
}

struct NewTaskSheet: View {
    @Binding var taskText: String
    var save: () -> Void

    var body: some View {
        VStack(spacing: 18) {
            Capsule()
                .fill(Color.secondary.opacity(0.4))
                .frame(width: 38, height: 5)

            Text("New Task")
                .font(.title2.bold())

            TextField("What needs to be done?", text: $taskText)
                .textFieldStyle(.roundedBorder)

            Button(action: save) {
                Text("Add Task")
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(AssistantTheme.amberGradient, in: RoundedRectangle(cornerRadius: 16))
                    .foregroundStyle(.black)
            }
        }
        .padding(22)
    }
}
