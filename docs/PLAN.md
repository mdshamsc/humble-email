# Humble Email: v1 Plan

**Goal:** a calm macOS Gmail client, usable daily by **Friday, January 15, 2027**.
**Budget:** about 10 hours a week, so roughly 55 hours in total.
**Second goal:** learn Swift and Xcode while building it.

## The problem

Gmail in the browser is noisy: too much mail, threads that repeat quotes and signatures until they are unreadable, tabs, promotions and generic alerts. About 10+ emails arrive a day and only 3 or 4 matter at a time.

## Design direction

- One clean column. One email to handle at a time. No sidebar.
- Warm off-white, generous space, system font, very little color. Native macOS materials.
- References: Pino (inbox list and stacks), Superhuman (speed and keyboard), the "Good afternoon" home screen (calm cards, for a later Today view).
- Light mode first. Dark mode after v1.

## Focus inbox rules

A thread is in **Needs your attention** if it is in the inbox and any of these is true:

1. Sent directly to you (you are in `To`).
2. Mentions you (your name or address in the new text of a message).
3. You replied in it before.

Everything else goes into **Stacks**, collapsed to one line each: Updates, Promotions, Other.
Automated mail (alerts, no-reply senders) goes to Updates even when addressed to you.

These rules are a first guess. We tune them on real mail.

## Readable threads

- Show only the new text of each message.
- Fold quoted replies and signatures behind a "show more" control.
- Collapse older messages to one line.
- Always offer "show original", because this detection will sometimes be wrong, especially for mail from non-Gmail clients.

## v1 scope

**In:** Google sign-in (work account), focus inbox and stacks, thread reading, reply, reply all, forward, compose with rich text, signature, archive, star, apply and browse labels, search, open and attach files, keyboard shortcuts, notifications for focus mail only.

**Not in v1:** personal account, iPhone, calendar, tasks, files and links manager, AI, offline mode, snooze, scheduled send, dark mode.

**If we fall behind, cut in this order:** notifications, applying labels (viewing stays), formatting beyond bold, italic and links.

## Shortcuts (draft)

| Key             | Action                      |
| --------------- | --------------------------- |
| `J` / `K`       | Next / previous             |
| `Return`        | Open                        |
| `Esc`           | Back to list                |
| `E`             | Archive                     |
| `R` / `A` / `F` | Reply / reply all / forward |
| `C`             | Compose                     |
| `S`             | Star                        |
| `L`             | Label                       |
| `/`             | Search                      |
| `⌘Return`       | Send                        |

## Technical choices

| Area            | Choice                                         | Why                                               |
| --------------- | ---------------------------------------------- | ------------------------------------------------- |
| Language and UI | Swift and SwiftUI                              | Native, and the best one to learn                 |
| Minimum OS      | macOS 26                                       | Needed for SwiftUI rich text editing              |
| Mail            | Gmail API over `URLSession`                    | Gmail keeps labels, stars and importance; no IMAP |
| Sign-in         | OAuth, Google app type "Internal"              | Limited to your Workspace                         |
| Tokens          | macOS Keychain                                 | Never in files or git                             |
| Sync            | Full sync once, then `history.list` on a timer | Push needs a server                               |
| Search          | Gmail's own search                             | No local index to build                           |
| Message display | Web view for HTML mail                         | Email is HTML                                     |
| Compose         | SwiftUI `TextEditor` with `AttributedString`   | Built-in formatting; we convert to HTML to send   |

**Structure:** the UI talks to a `MailService` interface. First a fake one with sample mail, then the Gmail one. Later AI and the personal account plug in the same way.

## Schedule

| Week | Dates          | Build                                                     | You learn                                         | Done when                                   |
| ---- | -------------- | --------------------------------------------------------- | ------------------------------------------------- | ------------------------------------------- |
| 1    | Dec 7–13       | Xcode project, inbox list with fake mail                  | Xcode layout, running an app, views, stacks, text | The inbox looks right                       |
| 2    | Dec 14–20      | Thread view, shortcuts, navigation                        | State, data models, lists, keyboard input         | You can click through fake mail by keyboard |
| 3    | Dec 21–27      | Google sign-in, real inbox                                | Networking, `async`/`await`, JSON, Keychain       | Your real mail appears                      |
| 4    | Dec 28 – Jan 3 | Focus rules, stacks, clean threads, archive, star, labels | Logic and tests                                   | You triage real mail in the app             |
| 5    | Jan 4–10       | Reply, compose, attachments, search                       | Rich text, files, error handling                  | You send a real reply                       |
| 6    | Jan 11–15      | Notifications, fixes, polish, install                     | Building and installing your own app              | You stop opening Gmail in the browser       |

## Risks

- **Time is tight.** Holidays fall in weeks 3 and 4.
- **Rich text to email HTML** may take longer than expected.
- **Thread cleanup** is guesswork on messy HTML.
- **Sending mistakes:** while developing, send only to your own address.
- **Work data:** mail stays on your Mac and Google. Never commit mail samples or credentials.

## After v1

1. Personal Gmail account (needs its own Google sign-in setup).
2. Quick meeting creation, then schedule view.
3. Tasks from email.
4. Files and links.
5. AI summaries and sorting: choose between Apple's on-device model and Claude (cloud).
6. iPhone.

## How we work

Each session: short explanation of the idea, build one small piece, run it, you change something yourself, commit.
