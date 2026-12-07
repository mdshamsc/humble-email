# Step 2: Inbox list with fake mail

Week 1 (Dec 7–13). Expected time: about 1.5 to 2 hours.

## Goal

Replace the greeting with a calm, one-column inbox that shows made-up emails.

**Done when:**

- The window shows a "Needs your attention" heading and about six fake emails.
- Each row shows the sender, subject, a short preview and the time.
- Unread emails are easy to tell apart from read ones.
- The background is warm off-white, and there is no sidebar.

**Not part of this step:** opening an email, keyboard shortcuts, stacks, focus rules and real Gmail.

## What you will learn

- **`struct`:** your own type that groups related values. Here, one `Email`.
- **Property:** a value inside a `struct`, such as `sender`. `let` means it cannot change.
- **Array:** an ordered list of values, such as all the sample emails.
- **`Identifiable`:** a promise that each item has a unique `id`, so SwiftUI can tell rows apart.
- **Custom view:** your own piece of screen, here `EmailRow`, reused for every email.
- **`List`:** shows one row for each item in an array.
- **`HStack` and `Spacer`:** a horizontal group, and flexible empty space.

The logic to remember is that **data and screen are separate**. The array holds the emails, and the views only describe how to draw them. Later, real Gmail mail replaces the array and the views stay mostly the same.

## Approach

Make three small pieces: the data (`Email`), one row (`EmailRow`) and the screen (`ContentView`). Use SwiftUI's built-in `List`.

- **Why:** `List` already handles scrolling and row selection, which we need in week 2 for keyboard control.
- **Main alternative:** `ScrollView` with `LazyVStack`. It gives more control over the look, but we would have to build selection ourselves.

The `MailService` interface in `docs/PLAN.md` is not added yet. A plain array is enough until something else has to supply the mail.

## Tasks

| #   | Task                                                         | Who                     |
| --- | ------------------------------------------------------------ | ----------------------- |
| 1   | Write the `Email` type                                       | Claude explains, writes |
| 2   | Add six invented emails                                      | Claude                  |
| 3   | Build one row and check it in the preview canvas             | Claude, you look        |
| 4   | Show all rows in a `List` under the heading                  | Claude, then run        |
| 5   | Style it: spacing, unread weight, off-white, light mode      | Claude, then run        |
| 6   | Make your own change: add a seventh email with your own text | You                     |
| 7   | Record what was learned and update `CLAUDE.md`               | Claude                  |

Claude checks the current SwiftUI documentation before writing the code.

## Files

All inside `HumbleEmail/HumbleEmail/`:

- `Email.swift` (new): the type and the sample emails
- `EmailRow.swift` (new): how one row looks
- `ContentView.swift` (changed): the heading and the list

Also this file and `CLAUDE.md`.

All sample mail is invented. No real names, addresses or content.

## How to test

1. `⌘R` builds with no errors.
2. The window matches the "Done when" list above.
3. Make the window narrow and short. Long subjects are cut off with "…" and the list scrolls.
4. Your seventh email appears in the list.

## Result (Dec 8): done

- Added `Email.swift` (type and samples) and `EmailRow.swift`; `ContentView.swift` now shows the list in a centred, off-white, light-mode column.
- Shams added a seventh email.
- Rows do not highlight on click yet. Selection comes with keyboard control.
- The Xcode preview crashed (`Fatal error` in `TableViewListCore_Mac2.swift`) while the app itself ran. Wrapping the `List` row in a `ZStack` fixed it. Keep the `ZStack`.

**Learned:** `struct`, properties, arrays, `Identifiable`, custom views, `List`, closures, `HStack`, `Spacer`, modifier order, and reading a crash message.
