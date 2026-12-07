import SwiftUI

/// How one email looks in the inbox list.
struct EmailRow: View {
    let email: Email

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(email.sender)
                    .fontWeight(email.isUnread ? .semibold : .regular)
                Spacer()
                Text(email.date.formatted(date: .omitted, time: .shortened))
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Text(email.subject)
                .fontWeight(email.isUnread ? .medium : .regular)
                .lineLimit(1)
            Text(email.preview)
                .foregroundStyle(.secondary)
                .lineLimit(1)
        }
        .padding(.vertical, 6)
    }
}

#Preview {
    EmailRow(email: Email.samples[0])
        .padding()
        .frame(width: 420)
}
