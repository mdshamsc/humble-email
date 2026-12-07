# Step 1: Create the Xcode project and run the first window

Week 1 (Dec 7–13). Expected time: about 1 to 1.5 hours.

## Goal

Create an empty Mac app called Humble Email and run it.

**Done when:**

- The app opens a window on your Mac from Xcode.
- The window shows text that you changed yourself.
- The project is inside this repository, and git sees only source and project files.

The inbox list is **not** part of this step. It is Step 2.

## What you will learn

- **Xcode:** Apple's app for writing, building and running Mac apps.
- **Project:** the file (`.xcodeproj`) that lists your code files and build settings.
- **Build and run:** Xcode turns your code into an app and then opens it (`⌘R`).
- **The Xcode layout:** the navigator (file list), the editor, the canvas (live preview), the inspector and the debug area.
- **`App`:** the starting point of the program. It says which windows exist.
- **`View`:** a description of what appears on screen.
- **`VStack` and `Text`:** a vertical group, and a piece of text.
- **Modifier:** a change applied to a view, such as `.padding()` or `.font(.title)`.

## Approach

Use Xcode's built-in **macOS App** template and create it by hand in Xcode.

- **Why:** it is the standard way, and you see where every setting comes from.
- **Main alternative:** a tool such as XcodeGen, which creates the project from a text file. It is easier to review in git, but it adds a tool to install and hides how Xcode works.

## Tasks

| #   | Task                                              | Who               |
| --- | ------------------------------------------------- | ----------------- |
| 1   | Create the project                                | You, in Xcode     |
| 2   | Set the minimum macOS version to 26.0             | You, in Xcode     |
| 3   | Run the empty app                                 | You, in Xcode     |
| 4   | Check what Xcode created and what git sees        | Claude            |
| 5   | Walk through the two Swift files                  | Claude explains   |
| 6   | Replace the template text with a simple greeting  | Claude, then run  |
| 7   | Make your own change                              | You               |
| 8   | Record what was learned and update `CLAUDE.md`    | Claude            |

### Task 1: create the project

1. Open Xcode. Choose **File → New → Project** (`⇧⌘N`).
2. Select the **macOS** tab at the top, then **App**, then **Next**.
3. Fill in the form:

   | Field                   | Value           |
   | ----------------------- | --------------- |
   | Product Name            | `HumbleEmail`   |
   | Team                    | None            |
   | Organization Identifier | `com.shams`     |
   | Interface               | SwiftUI         |
   | Language                | Swift           |
   | Testing System          | Swift Testing   |
   | Storage                 | None            |

4. Click **Next**. In the save dialog, choose the `humble-email` folder.
5. **Untick "Create Git repository on my Mac".** This folder is already a repository.
6. Click **Create**.

The labels can differ a little between Xcode versions. If something does not match, stop and tell me what you see.

### Task 2: set the minimum macOS version

1. Click the blue **HumbleEmail** project icon at the top of the left navigator.
2. Under **Targets**, select **HumbleEmail**, then the **General** tab.
3. Under **Minimum Deployments**, set macOS to **26.0**.

### Task 3: run

Press `⌘R`. A small window with a globe and "Hello, world!" should appear. Quit it with `⌘Q`, or press `⌘.` in Xcode.

## Files

Created by Xcode, inside `HumbleEmail/`:

- `HumbleEmail.xcodeproj`
- `HumbleEmail/HumbleEmailApp.swift`
- `HumbleEmail/ContentView.swift`
- `HumbleEmail/Assets.xcassets`
- Test folders

Changed by Claude: `ContentView.swift`, this file and `CLAUDE.md`.

## How to test

1. `⌘R` builds with no errors and the window appears.
2. The window shows the new text, including your own change.
3. `git status` shows no `xcuserdata` or `DerivedData` files.

## Later

Keychain storage in week 3 may need a signing team. We will deal with that then.

## Environment (checked Dec 8)

macOS 27.2.1 and Xcode 27.2 are installed.

## Result (Dec 8): done

- Created the `HumbleEmail` project; it builds and runs.
- Set the app's minimum macOS to 26.0. The test targets are still on 27.2, which is fine on this Mac.
- Claude replaced the template with a greeting. Shams added a third line, "Designed by Shams", with `.font(.caption)`.
- `git status` shows only source and project files.
- Xcode 27.2 stores the project settings in `project.xcproj`.
- `HumbleEmail` is a code name. The final name is undecided; settle it before week 3 if the bundle identifier should match.

**Learned:** project, build and run, `App`, `View`, `VStack`, `Text`, modifiers, preview.
