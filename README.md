# PlaneTxt

Todo, agenda, journal and notes in plain Markdown files.

PlaneTxt is an opinionated, future-proof app to manage your life in plain text. Everything lives in a folder you own: one Markdown file per day for your events, todos and journal, plus a tree of notes. There is no database, no account, no network access. Sync the folder with Syncthing, Dropbox or anything else, and open the files with any editor.

PlaneTxt (formerly Planova) is the successor of MOrg: it replaces the calendar.txt and todo.txt pair with structured dailies that are easier to scale, search and sync.

<p align="center">
  <img src="fastlane/metadata/android/en-US/images/phoneScreenshots/1.png" width="30%" alt="Calendar with today's events and tasks" />
  <img src="fastlane/metadata/android/en-US/images/phoneScreenshots/2.png" width="30%" alt="Day editor showing the raw Markdown" />
  <img src="fastlane/metadata/android/en-US/images/phoneScreenshots/3.png" width="30%" alt="Notes list with folders" />
</p>
<p align="center">
  <img src="fastlane/metadata/android/en-US/images/phoneScreenshots/5.png" width="30%" alt="Calendar in dark mode" />
  <img src="fastlane/metadata/android/en-US/images/phoneScreenshots/6.png" width="30%" alt="Notes in dark mode" />
  <img src="fastlane/metadata/android/en-US/images/phoneScreenshots/4.png" width="30%" alt="Settings" />
</p>

## Features

- **Calendar view**: a month calendar with the events and tasks of the selected day below it. Days with content show colored markers.
- **Daily files**: each day is a Markdown file with Events, Todos, Logs and Notes sections. Both the template and the file name (`YYYYMMDD` by default, e.g. `YYYY-MM-DD-Agenda`) are configurable.
- **Todos**: tap a todo to check or uncheck it. Todos, logs and notes show their Markdown rendered, like events. Each morning PlaneTxt offers to carry over the todos left undone on the last day that has some; you can also move or copy unfinished todos from any previous day.
- **Events**: `- @09:30 Team standup` becomes a timed event, with its Markdown rendered - bold, lists, and links that open in your browser - and a reminder before it starts: one hour by default, adjustable or off in Settings. Tapping the reminder opens its day. On Linux, reminders only fire while PlaneTxt is running.
- **Quick add**: add an event, a todo or a log to a day without opening the editor.
- **Search**: find any day or note from the calendar, ignoring case and accents.
- **Week review**: what got done, what is still open, what keeps being carried over, and the week's events.
- **Notes**: a searchable list of notes grouped in folders you can fold, with share, archive, rename and delete.
- **Markdown editor**: formatting toolbar, auto-indent and todo handling.
- **Right-to-left text**: a line in Persian, Arabic or Hebrew reads right to left, even mixed with English words. The editor follows the language most of the text is written in.
- **ICS import**: share an .ics file to PlaneTxt to merge its events into the right days. Importing the same file twice adds nothing. Any other shared text can be added to today as a todo, an event or a log, or saved as a new note.
- **Home screen widget** (Android): today's events and todos, with light and dark styles and adjustable transparency.
- **Languages**: English and French, following the device's language. More can be added, see [Translations](#translations).
- **Themes**: system, light or dark mode, with Gruvbox, Nord, Adwaita, Monokai and Everforest color themes.
- **Your storage, your rules**: keep the default app folder or pick any folder through the system picker. No storage permission is needed.
- **External edits are safe**: files changed by another tool are picked up, writes are atomic, and nothing is overwritten silently.
- **Sync conflicts**: when a file changed on two devices at once, PlaneTxt shows both versions line by line and keeps the one you pick, or both.

## Omarchy shell plugin

On Linux, the same folder can drive your desktop bar. [PlaneTxtQuickShell](https://github.com/brvier/PlaneTxtQuickShell) is an [Omarchy](https://omarchy.org) 4 shell plugin that replaces the date and time widget with a PlaneTxt-backed panel. The clock stays, with a badge counting today's undone todos. Clicking it opens a calendar with per-day indicators, the selected day's events, tasks and notes, quick add, refill, and a notes browser. Point it at the folder you sync from the phone and both stay in step.

## File structure

```
Org/
├── dailies/
│   ├── 20260910.md          # name configurable in Settings
│   └── 20260911.md
├── archives/
└── notes/
    ├── Work/
    │   └── project.md
    └── Personal/
        └── reading_list.md
```

A daily file looks like this:

```markdown
# 📅 Events
- @09:30 Team standup
- @15:00 Dentist appointment

# ✅ Todos
- [x] Review pull request #42
- [ ] Book train tickets for Lyon

# 📝 Logs
Morning run along the river, 6 km.

# 🗒️ Notes
Idea: one Markdown file per day, readable forever.
```

The section headers are matched by configurable patterns, so you can rename them.

## Install

- **Android**: [Google Play](https://play.google.com/store/apps/details?id=fr.rvier.planetxt), [F-Droid](https://f-droid.org/packages/fr.rvier.planetxt/), or the APKs attached to each [GitHub release](https://github.com/brvier/PlaneTxt/releases).
- **Linux**: build from source, see below. Desktop entries are provided in `planetxt.desktop` and `planetxt-portable.desktop`. Omarchy users can also install the [PlaneTxtQuickShell](https://github.com/brvier/PlaneTxtQuickShell) bar plugin.

Android and Linux are the supported platforms. Other Flutter targets are not maintained: the web build cannot run (the app needs a real file system), and iOS, macOS and Windows are untested.

## Build from source

Requires the Flutter SDK (3.44 or newer) and, for Android, a JDK 17 or 21.

```
flutter pub get
flutter run                         # debug build on the connected device
flutter build apk --split-per-abi   # Android release APKs
flutter build linux                 # Linux desktop
flutter test                        # unit tests
```

Release builds are signed with the key described in `android/key.properties`, and fall back to the debug key when that file is absent.

## Roadmap

Done:

- [x] Month calendar with the selected day's content below it
- [x] Editable dailies with todo check and uncheck
- [x] Refill of undone todos
- [x] Notes view with folders, search and rename
- [x] Quick-add modal for events and todos
- [x] Preferences: theme mode, color themes, storage folder, daily template, header patterns
- [x] Event notifications
- [x] Android home screen widget
- [x] ICS import through the Android share sheet
- [x] Shared text added to today as a todo, an event or a log, or saved as a note
- [x] Notes grouped in folders that fold and unfold
- [x] Weekly review screen
- [x] Search across days and notes
- [x] Share a note, archive a note to `archives/`
- [x] Custom storage folder through the system picker, no storage permission
- [x] Linux desktop build
- [x] Unit tests and CI
- [x] Google Play and F-Droid listings
- [x] Translatable interface, in English and French

Next:

- [ ] IzzyOnDroid listing
- [ ] Desktop layout for wide screens

## Translations

The interface follows the device's language when PlaneTxt has it, and falls back to English. Its texts live in `lib/l10n/`, one [ARB](https://github.com/google/app-resource-bundle) file per language: `app_en.arb` is the reference, with a description of each text, and `app_fr.arb` the French translation. The Android home screen widget has a few more in `android/app/src/main/res/values*/strings.xml`.

To add a language, copy `app_en.arb` to `app_<code>.arb` (for example `app_es.arb`), set `"@@locale"` to the code, translate the values and leave out the `@` entries. Keep the `{placeholders}` as they are, and the plural forms `{count, plural, =1{...} other{...}}`. Texts not translated yet show in English. `flutter pub get` regenerates the Dart code from these files.

## Contributing

Issues and pull requests are welcome on [GitHub](https://github.com/brvier/PlaneTxt). The `AGENTS.md` file describes the project layout and the commands used for analysis and tests. Screenshots for the store listings are regenerated with `tool/screenshots/take_screenshots.sh`.

## License

MIT, see [LICENSE](LICENSE).
