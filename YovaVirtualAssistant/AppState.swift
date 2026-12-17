import SwiftUI
import Foundation
import Combine

@MainActor
final class AppState: ObservableObject {

    @Published var tasks: [AssistantTask] {
        didSet { save(tasks, key: "yova.tasks") }
    }

    @Published var notes: [AssistantNote] {
        didSet { save(notes, key: "yova.notes") }
    }

    @Published var schedule: [ScheduleItem] {
        didSet { save(schedule, key: "yova.schedule") }
    }

    @Published var chat: [ChatMessage] {
        didSet { save(chat, key: "yova.chat") }
    }

    @Published var userName: String {
        didSet { UserDefaults.standard.set(userName, forKey: "yova.userName") }
    }

    init() {
        self.tasks = Self.load([AssistantTask].self, key: "yova.tasks") ?? [
            .init(title: "Upload Design", isDone: true),
            .init(title: "Prepare presentation"),
            .init(title: "Check emails", isDone: true),
            .init(title: "Plan tomorrow")
        ]

        self.notes = Self.load([AssistantNote].self, key: "yova.notes") ?? [
            .init(title: "Brainstorm", body: "Turn one rough idea into a small experiment today."),
            .init(title: "Reminder", body: "Keep the dashboard simple, fast and useful.")
        ]

        self.schedule = Self.load([ScheduleItem].self, key: "yova.schedule") ?? [
            .init(title: "Client meeting", date: Calendar.current.date(bySettingHour: 10, minute: 30, second: 0, of: .now) ?? .now),
            .init(title: "UI/UX workshop", date: Calendar.current.date(bySettingHour: 14, minute: 0, second: 0, of: .now) ?? .now)
        ]

        self.chat = Self.load([ChatMessage].self, key: "yova.chat") ?? [
            .init(role: .assistant, text: "Good morning. What would you like to get done today?")
        ]

        self.userName = UserDefaults.standard.string(forKey: "yova.userName") ?? "PANKAJ RANA"
    }

    func toggleTask(_ task: AssistantTask) {
        guard let index = tasks.firstIndex(where: { $0.id == task.id }) else { return }
        tasks[index].isDone.toggle()
    }

    func addTask(_ title: String) {
        let value = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !value.isEmpty else { return }
        tasks.insert(.init(title: value), at: 0)
    }

    func deleteTask(_ task: AssistantTask) {
        tasks.removeAll { $0.id == task.id }
    }

    func addNote(title: String, body: String) {
        let title = title.trimmingCharacters(in: .whitespacesAndNewlines)
        let body = body.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !title.isEmpty || !body.isEmpty else { return }
        notes.insert(.init(title: title.isEmpty ? "Untitled" : title, body: body), at: 0)
    }

    func deleteNote(_ note: AssistantNote) {
        notes.removeAll { $0.id == note.id }
    }

    func addSchedule(title: String, date: Date, detail: String) {
        let title = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !title.isEmpty else { return }
        schedule.append(.init(title: title, date: date, detail: detail))
        schedule.sort { $0.date < $1.date }
    }

    func deleteSchedule(_ item: ScheduleItem) {
        schedule.removeAll { $0.id == item.id }
    }

    func sendMessage(_ text: String) {
        let value = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !value.isEmpty else { return }

        chat.append(.init(role: .user, text: value))

        let response: String
        let lower = value.lowercased()

        if lower.contains("task") || lower.contains("todo") {
            response = "You can add a task from the Home or Planner screen. I’ll keep the list saved on this device."
        } else if lower.contains("schedule") || lower.contains("meeting") {
            response = "Open Planner and add the event with a date and time. Your next events also appear on the Home dashboard."
        } else if lower.contains("idea") || lower.contains("brainstorm") {
            response = "Try this: define the problem in one sentence, list 3 assumptions, then build the smallest test that can prove one assumption wrong."
        } else if lower.contains("hello") || lower.contains("hi") {
            response = "Hey \(userName)! I’m ready. We can plan your day, capture notes, manage tasks, or brainstorm."
        } else {
            response = "I’ve noted that. For this demo build, I’m using local smart replies. You can later connect this screen to an AI API without changing the UI."
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.45) {
            self.chat.append(.init(role: .assistant, text: response))
        }
    }

    private func save<T: Encodable>(_ value: T, key: String) {
        guard let data = try? JSONEncoder().encode(value) else { return }
        UserDefaults.standard.set(data, forKey: key)
    }

    private static func load<T: Decodable>(_ type: T.Type, key: String) -> T? {
        guard let data = UserDefaults.standard.data(forKey: key) else { return nil }
        return try? JSONDecoder().decode(type, from: data)
    }
}
