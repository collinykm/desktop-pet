# Desktop Pet

A macOS desktop companion: a small Claude bot that lives on the screen, has personality, and connects to Claude Code.

## How to work with me

- **I'm learning Swift/AppKit and want to write most of the code myself.** Act as a tutor: explain concepts, point me to what to search or read, show small snippets when needed, and review my code. Don't edit project files unless I ask you to.
- When something breaks, explain *why* before giving the fix.
- Prefer current Apple APIs, but older AppKit approaches are fine when they're the right tool (the pet window is AppKit).

## Architecture (current)

- `Desktop Pet/Desktop_PetApp.swift`
  - `@main struct Desktop_PetApp: App`: SwiftUI entry point. Its `body` has a single `MenuBarExtra` (pawprint icon, Quit button). No `WindowGroup`, on purpose.
  - `AppDelegate`: plugged in with `@NSApplicationDelegateAdaptor`. In `applicationDidFinishLaunching` it creates the pet window: a borderless, transparent `NSWindow` (`isOpaque = false`, `backgroundColor = .clear`, `level = .floating`) whose `contentView` is an `NSHostingView(rootView: PetView())`.
- `Desktop Pet/PetView.swift`: SwiftUI view showing the `claude-bot` image from `Assets.xcassets`.
- Design choice: the window *is* the pet (small window that moves), not a full-screen transparent overlay.

Gotchas already hit:
- `NSHostingView` sizes the window to its content. Always give images `.resizable().scaledToFit().frame(...)`, or the window becomes huge and blocks clicks.
- `styleMask` must be exactly `.borderless` (don't combine it with `.titled` or `.fullScreen`).
- The menu bar icon can be hidden behind the notch or by System Settings → Menu Bar.

## Roadmap

Each phase is meant to be done in its own chat.

### Phase 1: Make it alive (Swift + AppKit)
1. **Movement.** A `Timer` (~30–60 Hz) moves the window with `setFrameOrigin`. It walks left and right and turns around at the edges of `NSScreen.main?.visibleFrame`.
2. **Animation.** Sprite frames (walk cycle, blink) instead of one still image.
3. **State machine.** `enum PetState { idle, walking, sleeping, ... }`, with random transitions every few seconds.
4. **Interaction.** Drag the pet, react to clicks, optional gravity/landing.
5. **Clean-up.** Hide the Dock icon (`LSUIElement`), add controls to the menu bar menu (pause, size).

### Phase 2: Receive events from Claude Code
- Claude Code hooks: `Notification` (Claude needs input or permission) and `Stop` (Claude finished).
- Register a custom URL scheme `desktoppet://` and handle it in `AppDelegate.application(_:open:)`.
- Hooks run `open "desktoppet://needs-input"` / `open "desktoppet://done"`, and the pet reacts (wave, jump, speech bubble).
- Later, a richer option: a local server in the app (`NWListener`), with hooks sending data via `curl`.

### Phase 3: Send prompts from the pet
- A text input in a speech bubble or `NSPopover`.
- Run `claude -p "..."` with Swift's `Process` and show the output.
- App Sandbox must be removed (Signing & Capabilities) to launch other programs.
- Later: the Claude Agent SDK for more control.

### Phase 4: Show remaining usage (uncertain)
- There may be no official way for outside apps to read remaining usage. First check what Claude Code exposes (`/usage`, the JSON that status line scripts receive). If a script can see it, pass it to the pet the same way as Phase 2.

### Phase 5: Fun things
- Chase the cursor (`NSEvent.mouseLocation`), sleep when I'm idle, react to time of day, walk on top of other windows (`CGWindowListCopyWindowInfo`), multiple pets.

## Status

- [x] Borderless, transparent, floating window showing the Claude bot
- [x] Menu bar icon with Quit
- [ ] Phase 1 → next up: step 1, movement
