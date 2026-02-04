# MenubarPomo

MenubarPomo is a simple macOS menu bar Pomodoro timer. It shows the remaining time in the menu bar and lets you configure work and break lengths.

## Features
- Menu bar countdown with work/break status.
- Start, pause, reset, and skip controls from the menu.
- Configurable work and break durations from Settings.

## Build & Run

```bash
swift build
swift run MenubarPomo
```

> Requires macOS 13+ for `MenuBarExtra`.

## Testing

There are no automated tests yet. To verify the app manually:

```bash
swift run MenubarPomo
```

Then confirm:
- The menu bar shows the countdown timer.
- Start/Pause/Reset/Skip work from the menu.
- Settings updates work and break durations (changes apply when the timer is stopped).
