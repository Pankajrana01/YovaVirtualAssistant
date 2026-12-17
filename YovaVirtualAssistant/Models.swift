import Foundation

struct AssistantTask: Identifiable, Codable, Hashable {
    var id = UUID()
    var title: String
    var isDone: Bool = false
}

struct AssistantNote: Identifiable, Codable, Hashable {
    var id = UUID()
    var title: String
    var body: String
    var createdAt: Date = .now
}

struct ScheduleItem: Identifiable, Codable, Hashable {
    var id = UUID()
    var title: String
    var date: Date
    var detail: String = ""
}

struct ChatMessage: Identifiable, Codable, Hashable {
    enum Role: String, Codable {
        case user
        case assistant
    }

    var id = UUID()
    var role: Role
    var text: String
    var date: Date = .now
}
