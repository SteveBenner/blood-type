# Roadmap

## 0.1.0: the launcher

Search, open, preview, emoji, themes, and settings. Files come from the system's own index: LocalSearch on Ubuntu, Spotlight on macOS, and Windows Search on Windows. BloodType adds its own exclusion rules on top.

## 0.2.0: updates and issue reports

Built. See [CHANGELOG.md](CHANGELOG.md).

## 0.3.0: BloodType's own file indexer, in Blood

The system indexes differ on each platform, know nothing of BloodType's rules on macOS and Windows, and cannot answer a fuzzy query. Version 0.3.0 replaces them for file names with one small indexer written in Blood. The system index stays available for words inside documents.

### What it must do

- Answer a fuzzy name query over 2 million files in under 30 ms, and the first page in under 10 ms for common queries.
- Stay under 160 MiB of memory at 2 million files, and close to none while idle, because the index is mapped from disk.
- Survive a restart without a new walk: open the saved index, then catch up.
- Notice changes within 2 seconds in watched folders, and within one sweep elsewhere.
- Never slow the computer down: the user sets the budget, and the indexer keeps to it.

### Design

| Part | Plan |
| --- | --- |
| Store | One flat file per root, mapped for reading: folder table, name bytes, fixed-size records, and a character mask per name. A small journal takes changes and is folded in when it grows. Each new file is written aside and renamed |
| Walk | Resumable. The position is saved, so a stopped walk goes on where it was. It never leaves the file system, never follows links, and skips an excluded folder without opening it |
| Changes | A folder watcher with a cap on watches: the most used folders first, a slow sweep for the rest. A lost event marks only that folder for a new look |
| Sweep | Compares folder times first and reads only folders that changed |
| Search | The mask rejects most names, then fuzzy scoring runs in parallel chunks that stop as soon as a newer query arrives |
| Rules | The same exclusion list as in 0.1.0. A changed rule removes or adds only what it touches |
| Safety | A damaged index is set aside and rebuilt. Two copies of BloodType never write the same index |

### Controls

These follow limits that have already worked in a file manager by the same author.

| Setting | Default | Purpose |
| --- | --- | --- |
| Most entries | 2,000,000 | Stops a runaway tree. The screen says when it was reached and which folder holds the most |
| Time for one step | 40 ms | Work happens in short steps with rests between them |
| Share of one core | 25 percent | Lower on battery, paused under heavy load |
| Folder readers | 4 | More only helps on fast disks |
| Memory for reading | 32 MiB | A limit on buffers, apart from the mapped file |
| Disk space for the index | 1 GiB | The oldest root is dropped first, never the home folder |
| Sweep | every 6 hours | Catches what the watcher missed |
| On battery | changes only | No sweep until the computer is plugged in |
| Pause | off | A switch in the tray menu and in settings |

### Steps

1. Store and search, measured against 0.1.0 on the same names.
2. The resumable walk with budgets, and a survey that shows which folders hold the most files before anything is indexed.
3. The watcher and the sweep.
4. Settings, status, and the move from the system index, with a way back.
5. macOS and Windows watchers.

### Done when

- A home folder with 2 million files is indexed while a video plays without dropped frames, and the numbers above hold on the test computer.
- Killing BloodType at any moment never loses more than the last 2 seconds of changes.
- Fuzzy results match a full scan of the disk on 200 sampled queries.

## After 0.3.0: ask an app

Select an app in the results, press Tab, type a question, and get that app's answers as results in BloodType, much as Spotlight on macOS does. For example: Tab on Mail and type a name to list the matching messages, or Tab on Notes and type a line to add it as a note.

Since 0.2.7, platelets cover the adapter, contract, and definition language below: an adapter will be a platelet, and the contract grows from `specs/platelet.yml`. What is still open is the Ask mode and the ways to reach each app.

### Parts

| Part | Plan |
| --- | --- |
| Ask mode | Tab on an app that can be asked turns it into a label in the bar, and the text after it goes to that app. Backspace on an empty field leaves the mode. Tab keeps its present meaning on folders and emoji |
| Adapters | One small library for each app. It knows how to reach the app and speaks one contract to BloodType. Adapters are separate from the launcher, so one can be added, updated, or switched off alone |
| Contract | A versioned specification of what may be asked, what may come back, and the limits of the exchange. BloodType checks every answer against it and refuses what does not fit |
| Definition language | A small declarative language in which an adapter states its queries, its functions, their inputs, the kinds of result, and its limits. BloodType reads it before it runs anything, and shows it to the user |
| Remote calls | Functions that an app offers, such as "new note" or "play album", are declared with typed inputs and a typed answer, and are called from the results or the right-click menu |

### Ways to reach an app, best first

1. The app's own interface: a local API, a command, a URL scheme, or App Intents on macOS where another program may call them.
2. The system's automation: AppleScript and Apple events on macOS, D-Bus and GNOME search providers on Linux, and COM or UI Automation on Windows.
3. An adapter of our own that works the app's windows through AppleScript or the accessibility interface, for apps that offer nothing else. It breaks more easily, so it is marked as such and names the app versions it was checked with.

### What the contract sets

| Subject | Rule |
| --- | --- |
| Queries | Name, input types, longest input, and whether it runs while typing or only on Enter |
| Results | A closed list of kinds, such as item, person, message, event, file, text, and number, each with its required and optional fields: id, title, detail, icon, date, preview, and actions |
| Size | Most results in a page, most bytes in an answer, and longest text in a field. A longer answer is cut or refused, never shown as complete |
| Types | Only declared types are accepted. Text from an app is always data: never a command, a path to run, or markup |
| Rate | Most calls in a second, most at the same time, and a pause after repeated failures |
| Time | A limit for the first answer and for the whole call. A newer query cancels the older one |
| Functions | Typed inputs and answer, and a mark for whether the call only reads, changes something, or cannot be undone. The last kind always asks first |
| Errors | A closed list: not running, no permission, not supported, timed out, too large, and wrong shape |

### Safety

- Each adapter runs in its own process with a time and memory limit, so one that hangs cannot hang the launcher.
- An app is asked only after the user allows that adapter, on top of the system's own permission. Settings list every adapter, what it can do, and when it was last used.
- Questions and answers are not logged and not learned from.
- BloodType never reads another program's window today. Adapters of the third kind would, so that rule becomes: only for an app the user has allowed, and only while a question is open.

### Steps

1. The contract and the definition language, with a checker that accepts or refuses an adapter.
2. Ask mode with one adapter that only reads, on macOS.
3. Typed functions, with a question before anything that cannot be undone.
4. The first adapter that works an app's windows, to learn how often it breaks.
5. Linux and Windows adapters, and a guide for writing one.

### Done when

- An adapter that sends too much, too often, too late, or in the wrong shape is refused, and the launcher stays quick.
- A new adapter can be written from the guide without changing BloodType.
- The first results of a fast app appear within 150 ms after typing stops.

## Later

- Clipboard history from a separate clipboard program, through one configured command. The place for it is ready.
- Bringing any running app to the front on GNOME Wayland, which needs a small GNOME Shell extension.
- Moving the pointer to the opened window on macOS.
