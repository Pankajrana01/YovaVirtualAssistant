import SwiftUI

struct PlannerView: View {
    @EnvironmentObject private var appState: AppState

    @State private var showEventSheet = false
    @State private var showTaskSheet = false
    @State private var taskText = ""

    var body: some View {
        ZStack {
            AppBackground()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 22) {
                    header
                    overview
                    taskSection
                    scheduleSection
                    notesSection
                    Spacer().frame(height: 110)
                }
                .padding(.horizontal, 20)
                .padding(.top, 12)
            }
        }
        .preferredColorScheme(.dark)
        .sheet(isPresented: $showEventSheet) {
            NewEventSheet()
                .environmentObject(appState)
        }
        .sheet(isPresented: $showTaskSheet) {
            NewTaskSheet(taskText: $taskText) {
                appState.addTask(taskText)
                taskText = ""
                showTaskSheet = false
            }
            .presentationDetents([.height(240)])
        }
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 0) {
                Text("Planner")
                    .font(AssistantTheme.condensed(34, weight: .semibold))
                    .foregroundStyle(.white)

                Text("Everything in one place")
                    .font(AssistantTheme.condensed(13))
                    .foregroundStyle(AssistantTheme.muted)
            }

            Spacer()

            GlassIconButton(systemName: "plus") {
                showEventSheet = true
            }
        }
    }

    private var overview: some View {
        HStack(spacing: 12) {
            metric("\(appState.tasks.filter { !$0.isDone }.count)", "Open tasks", "checklist")
            metric("\(appState.schedule.count)", "Events", "calendar")
            metric("\(appState.notes.count)", "Notes", "note.text")
        }
    }

    private func metric(_ value: String, _ title: String, _ icon: String) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Image(systemName: icon)
                .foregroundStyle(AssistantTheme.amber)

            Text(value)
                .font(AssistantTheme.condensed(28, weight: .semibold))
                .foregroundStyle(.white)

            Text(title)
                .font(AssistantTheme.condensed(12))
                .foregroundStyle(AssistantTheme.muted)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(14)
        .background(.white.opacity(0.055), in: RoundedRectangle(cornerRadius: 24))
        .overlay(RoundedRectangle(cornerRadius: 24).stroke(.white.opacity(0.08), lineWidth: 1))
    }

    private var taskSection: some View {
        VStack(spacing: 12) {
            SectionTitle(title: "Tasks", trailing: "Add") {
                showTaskSheet = true
            }

            ForEach(appState.tasks) { task in
                HStack(spacing: 12) {
                    Button {
                        appState.toggleTask(task)
                    } label: {
                        Image(systemName: task.isDone ? "checkmark.circle.fill" : "circle")
                            .font(.system(size: 20))
                            .foregroundStyle(task.isDone ? AssistantTheme.amber : AssistantTheme.muted)
                    }

                    Text(task.title)
                        .font(AssistantTheme.condensed(16, weight: .semibold))
                        .foregroundStyle(.white)
                        .strikethrough(task.isDone, color: AssistantTheme.muted)

                    Spacer()

                    Button {
                        appState.deleteTask(task)
                    } label: {
                        Image(systemName: "trash")
                            .foregroundStyle(AssistantTheme.muted)
                    }
                }
                .padding(14)
                .background(.white.opacity(0.05), in: RoundedRectangle(cornerRadius: 18))
            }
        }
    }

    private var scheduleSection: some View {
        VStack(spacing: 12) {
            SectionTitle(title: "Schedule", trailing: "Add") {
                showEventSheet = true
            }

            ForEach(appState.schedule) { item in
                HStack(spacing: 12) {
                    VStack(spacing: 1) {
                        Text(item.date.formatted(.dateTime.hour().minute()))
                            .font(AssistantTheme.condensed(15, weight: .semibold))
                        Text(item.date.formatted(.dateTime.day().month(.abbreviated)))
                            .font(AssistantTheme.condensed(10))
                    }
                    .foregroundStyle(AssistantTheme.dark)
                    .frame(width: 66, height: 56)
                    .background(AssistantTheme.cream, in: RoundedRectangle(cornerRadius: 18))

                    VStack(alignment: .leading, spacing: 3) {
                        Text(item.title)
                            .font(AssistantTheme.condensed(17, weight: .semibold))
                            .foregroundStyle(.white)

                        if !item.detail.isEmpty {
                            Text(item.detail)
                                .font(AssistantTheme.condensed(12))
                                .foregroundStyle(AssistantTheme.muted)
                        }
                    }

                    Spacer()

                    Button {
                        appState.deleteSchedule(item)
                    } label: {
                        Image(systemName: "trash")
                            .foregroundStyle(AssistantTheme.muted)
                    }
                }
                .padding(12)
                .background(.white.opacity(0.05), in: RoundedRectangle(cornerRadius: 22))
            }
        }
    }

    private var notesSection: some View {
        VStack(spacing: 12) {
            SectionTitle(title: "Notes")

            ForEach(appState.notes) { note in
                HStack(alignment: .top, spacing: 12) {
                    Circle()
                        .fill(AssistantTheme.amberGradient)
                        .frame(width: 10, height: 10)
                        .padding(.top, 6)

                    VStack(alignment: .leading, spacing: 3) {
                        Text(note.title)
                            .font(AssistantTheme.condensed(16, weight: .semibold))
                            .foregroundStyle(.white)

                        Text(note.body)
                            .font(AssistantTheme.condensed(13))
                            .foregroundStyle(AssistantTheme.muted)
                    }

                    Spacer()

                    Button {
                        appState.deleteNote(note)
                    } label: {
                        Image(systemName: "trash")
                            .foregroundStyle(AssistantTheme.muted)
                    }
                }
                .padding(14)
                .background(.white.opacity(0.05), in: RoundedRectangle(cornerRadius: 20))
            }
        }
    }
}

struct NewEventSheet: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var appState: AppState

    @State private var title = ""
    @State private var detail = ""
    @State private var date = Date()

    var body: some View {
        NavigationStack {
            Form {
                TextField("Event title", text: $title)
                TextField("Details", text: $detail)
                DatePicker("Date & time", selection: $date)
            }
            .navigationTitle("New Event")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        appState.addSchedule(title: title, date: date, detail: detail)
                        dismiss()
                    }
                    .disabled(title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
        }
    }
}
