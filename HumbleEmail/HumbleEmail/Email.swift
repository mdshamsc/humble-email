import Foundation

/// One email, as the inbox list needs it.
struct Email: Identifiable {
    let id = UUID()
    let sender: String
    let subject: String
    let preview: String
    let date: Date
    let isUnread: Bool
}

extension Email {
    /// Invented mail, used until the app can talk to Gmail.
    static let samples: [Email] = [
        Email(sender: "Maya Chen",
              subject: "Can you review the launch checklist?",
              preview: "I added two items at the bottom. Could you look before Thursday?",
              date: .minutesAgo(12),
              isUnread: true),
        Email(sender: "Daniel Okafor",
              subject: "Re: Invoice question",
              preview: "Thanks, that explains the difference. One more thing about the March total.",
              date: .minutesAgo(48),
              isUnread: true),
        Email(sender: "Priya Raman",
              subject: "Lunch on Friday?",
              preview: "The new place near the office has opened. Shall we try it?",
              date: .minutesAgo(95),
              isUnread: false),
        Email(sender: "Tomás Herrera",
              subject: "Draft of the onboarding notes",
              preview: "Here is a first pass. It is rough, so please be honest.",
              date: .minutesAgo(160),
              isUnread: true),
        Email(sender: "Hannah Berg",
              subject: "Meeting moved to 3 pm",
              preview: "The room was double booked. Same link, new time.",
              date: .minutesAgo(230),
              isUnread: false),
        Email(sender: "Sam Whitfield",
              subject: "A very long subject line to check that the row cuts text off neatly when the window is narrow",
              preview: "This one exists for testing the layout.",
              date: .minutesAgo(305),
              isUnread: false),
        Email(sender: "Azaz Ahamed",
              subject: "Howdy brother",
              preview: "Greetings from the new workplace I have joined this December!",
              date: .minutesAgo(395),
              isUnread: true),
    ]
}

private extension Date {
    static func minutesAgo(_ minutes: Double) -> Date {
        Date.now.addingTimeInterval(-minutes * 60)
    }
}
