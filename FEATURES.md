# BloodType: features

A keyboard launcher and omnibar: find and open apps, files, folders, and emoji from one field, with previews.

| | |
|---|---|
| Registry for | 0.2.3 |
| Last audited | 2026-12-31 |
| Coverage | Complete |
| Checked on | Ubuntu 26.04, GNOME Shell on Wayland, in a separate desktop session without a screen, drawn in software. 0.1.5 is also installed and running on one Ubuntu 26.04 laptop, where the shortcut and the index are active |

**Build** says how far the code is: ✅ Shipped, 🟡 Partial, ⚪ Planned. **Deploy** says who can use it: 🟢 Live is part of the version that runs on that laptop, 🔵 Built, not in use yet, ⚫ No runtime path. **Blocker** names what it waits for: Access is a computer or a permission, Engineering is more work, Human is a decision, and a dash is nothing.

| Build | Deploy | Count | Share |
|---|---|---:|---:|
| ✅ Shipped | 🟢 Live | 32 | 76% |
| 🟡 Partial | ⚫ No runtime path | 2 | 5% |
| ⚪ Planned | ⚫ No runtime path | 2 | 5% |
| 🟡 Partial | 🟢 Live | 1 | 2% |
| 🟡 Partial | 🔵 Built, not in use yet | 2 | 5% |
| ✅ Shipped | 🔵 Built, not in use yet | 3 | 7% |
| All | | 42 | 100% |

## 1. Search

### 1.1 · Live fuzzy search
**✅ Shipped · 🟢 Live · —** Every key starts a new search, and a newer one stops the one before. Letters may be scattered in a name, but a keyword of an app must start with them. Names live in memory: 250,000 take 31 MB, and the slowest search over them took 6.6 ms.

### 1.2 · Endless list
**✅ Shipped · 🟢 Live · —** Pages of 60 rows load as the list nears its end, and only visible rows are drawn. After file names run out, the list goes on with files whose content matches. The best 5,000 names are kept, and the last page says so when there were more.

### 1.3 · Learned ranking
**✅ Shipped · 🟢 Live · —** What you opened for which letters moves up next time. The last 2,000 choices are kept on this computer only. A switch turns it off, and a button clears it.

### 1.4 · Running and recent
**✅ Shipped · 🟢 Live · —** An empty field shows only the bar, so nothing covers the screen before a search starts. Down lists running apps, then what you opened last, then files changed last.

### 1.5 · Emoji
**✅ Shipped · 🟢 Live · —** `:` lists emoji by name and keyword, with 30 recents and five skin tones. The pictures come from the installed font. On Linux, Enter copies the emoji: no system interface lets an app type into another one there.

### 1.6 · Folders
**✅ Shipped · 🟢 Live · —** `/` and `~` list a folder. Enter, a click, and Tab go into the selected one, and Shift+Tab goes up. The word on the row says Browse, and Ctrl+Enter opens the folder in the file manager instead.

### 1.7 · Words inside documents
**✅ Shipped · 🟢 Live · —** From three letters on, the system index is asked for files that contain the words. It is asked last, so that names stay fast.

### 1.8 · Clipboard history
**⚪ Planned · ⚫ No runtime path · Engineering** The panel has a place for a clipboard program, and the default is an empty one, so the mode does not show. The adapter will be one configured command.

## 2. Open

### 2.1 · Open apps, files, and folders
**✅ Shipped · 🟢 Live · —** Files and apps open with Enter, and folders with Ctrl+Enter. Apps start through the desktop's own tool with a startup notification, so that the new window gets the focus. When a start fails within three seconds, the panel comes back and says why.

### 2.2 · Switch to a running app
**🟡 Partial · 🟢 Live · Access** Works for X11 apps and for apps with D-Bus activation. GNOME on Wayland offers nothing for the others, so their action word stays Open.

### 2.3 · Show in folder, and copy the path
**✅ Shipped · 🟢 Live · —** Ctrl+Enter and Alt+Enter. For a folder, the menu has Show in folder.

### 2.4 · The pointer follows the app
**🟡 Partial · ⚫ No runtime path · Access** Written for macOS and Windows, never run there. Wayland does not allow it, so the switch is hidden on Linux.

### 2.5 · The menu of a result
**✅ Shipped · 🟢 Live · —** A right click or Shift+F10. Files: open, show in folder, up to four other apps that open the type, open in the terminal, copy the path or the name, hide, and move to the Trash. Folders and apps have their own lists, and an app shows up to five of its own actions. Move to Trash asks for a second press in the same place and never deletes for good. Hide adds a rule that the Index page can switch off. Copying the file itself is missing, because Blood can put only text on the Linux clipboard.

## 3. Previews

### 3.1 · Pictures, SVG, code, Markdown, text, and folders
**✅ Shipped · 🟢 Live · —** Decoded and drawn in Blood. Pictures are decoded in a separate short process, so that a broken file cannot end the launcher. Limits: 64 MiB a file, 67 million pixels a picture, 256 KiB of a text.

### 3.2 · PDF, Office, video, HEIF, and JXL
**✅ Shipped · 🟢 Live · —** The thumbnailers of the desktop draw these, each with a time and memory limit, because Blood has no decoder for them. A type without an installed thumbnailer shows its facts.

### 3.3 · Preview cache
**✅ Shipped · 🟢 Live · —** 96 MiB in memory and 256 MiB on disk, oldest out first, keyed by path, size, time of change, and preview size. The next two rows are prepared while nothing else is asked.

## 4. Index and rules

### 4.1 · Exclusion rules
**✅ Shipped · 🟢 Live · —** 151 patterns in 13 groups, from caches and package folders to build output and the leftovers of sync programs. Every group and pattern has a switch, three groups start switched off, and you can add your own. They filter results on every system.

### 4.2 · Apply to Ubuntu's index
**✅ Shipped · 🟢 Live · —** Points the index at the whole home folder, takes `.git` off the list that skips a folder, and hands over the rules. The old values are saved first, and Restore puts them back byte for byte. Nothing changes before the press of Apply.

### 4.3 · Count before Apply
**✅ Shipped · 🟢 Live · —** Walks the home folder with your rules and says how many files the index would hold. It can be stopped.

### 4.4 · State of the index
**✅ Shipped · 🟢 Live · —** The panel and the settings say when the index is missing, off, empty, or still being built, and what to do. While it is being built, its state is asked every five seconds, and the names are read again when their number has grown: at most every 30 seconds, and at the end.

### 4.5 · BloodType's own indexer
**⚪ Planned · ⚫ No runtime path · Engineering** Planned for 0.3.0. See [ROADMAP.md](ROADMAP.md).

### 4.6 · Cloud and network drives
**✅ Shipped · 🟢 Live · —** Finds files by name on FUSE mounts such as pCloud and rclone, and in synced folders such as Dropbox. BloodType lists a drive itself, in a separate process that reads names, sizes, and dates and opens no file, because Ubuntu's index would download every file to read it. Git files and sync leftovers are left out. Network shares start switched off. A list holds up to 400,000 names and is renewed when the panel opens after 30 minutes. Checked by listing a pCloud drive (232,714 names in 12 seconds), and in the whole app with an rclone mount that was stopped and unmounted while BloodType ran. Google Drive through GNOME's Online Accounts is not supported, and drives on Windows are not checked. On a Mac, a Google Drive folder with 27,970 names was found and listed.

## 5. Look

### 5.1 · Themes
**✅ Shipped · 🟢 Live · —** Savant Dark, Savant Light, and Auto, which follows the system and is dark when the system has no preference.

### 5.2 · Size, opacity, corners, and colors
**✅ Shipped · 🟢 Live · —** Every control is drawn by BloodType. A color has a field, sliders, a text value, and the last colors used. Looks can be saved, named, and deleted, and each step can be undone. The radius goes up to 28 points, where the bar is a full pill; the other parts stop at 20, because a list cannot be a pill.

### 5.3 · Contrast check
**✅ Shipped · 🔵 Built, not in use yet · —** Reports text under 4.5 to 1 and offers the nearest readable color. It never stops a choice. The Contrast switch turns it off: then the colors are used exactly as picked, with no warning, no fix, no color that follows by itself, and no light or dark flip. The settings window keeps its own colors, so the way back stays readable.

### 5.4 · Opening animations
**✅ Shipped · 🟢 Live · —** None, Fade, Rise, Focus, Unfold, Settle, Sweep, and Spring. The reduced motion setting of the system wins.

### 5.5 · Move the bar
**✅ Shipped · 🟢 Live · —** The bar moves by any part that is not text or a button, and BloodType opens where it was put. The place is kept as a share of the screen, so it fits another display.

### 5.6 · Guide lines
**✅ Shipped · 🟢 Live · —** Fifteen places made from the size of the screen: three across and five down. The bar snaps within 14 points, and within 28 at the center. A double click brings it back to the first place. The bar, the results, and the lines are drawn in one window, because closing a second one froze the panel for a second on GNOME.

### 5.7 · Where the results show
**✅ Shipped · 🟢 Live · —** Auto shows them below the bar, and above it when 472 points do not fit below. The user can choose left of the bar, right of it, or always above. Beside the bar, the bar gets 320 to 560 points, a gap of 8 stays between the two, and their top edges line up, or the bottom edges when the bar is low. The center line then centers both together.

### 5.8 · The menu of the bar
**✅ Shipped · 🟢 Live · —** A right click anywhere on the bar, also on its text, opens it: Settings first, then the four sides for the results with a check mark at the present one. It works with the arrow keys and Enter too. A result keeps its own menu.

### 5.9 · Resize by a corner
**✅ Shipped · 🟢 Live · —** The two bottom corners of the results make the whole interface larger or smaller, from 50 to 160 percent. The corner follows the pointer, and the size stops where the results would leave the screen or change sides. Three small dots show the corner, because the ui package has no diagonal pointer. The settings window stays at 80 percent or more.

### 5.10 · Gradient editor
**✅ Shipped · 🔵 Built, not in use yet · —** 2 to 8 stops, linear at any angle or radial around a chosen center, edited on a bar with a dial or a center pad. Blood's own gradient has only two stops, down or across, so BloodType renders the gradient into one picture, mixed in linear light and dithered, and each part of the panel shows its piece of it. A two color gradient from an earlier version looks as before.

## 6. System

### 6.1 · Global shortcut
**✅ Shipped · 🟢 Live · —** Alt+Space through GNOME's portal, which asks once. The answer lasts over restarts, and BloodType does not ask again by itself after a refusal. The app entry must be installed, or the portal turns BloodType away. The panel shows when the key goes down and takes the keyboard when it comes up. GNOME keeps the key's release to itself, so a panel that took the keyboard earlier would see Space as held, fill with spaces, and lose the first real one. GNOME also repeats the shortcut while the keys are held, and BloodType counts the repeats as one press. Because the panel waits for the keyboard, GNOME used to announce "BloodType is ready"; the panel is now a utility window, which GNOME never announces.

### 6.2 · Free the key
**✅ Shipped · 🟢 Live · —** GNOME uses Alt+Space for the window menu. One button frees it for BloodType, saves the old value, and gives it back on request.

### 6.3 · Tray icon
**✅ Shipped · 🟢 Live · —** Open BloodType, Settings, and Quit. It appears where the desktop shows tray icons, as Ubuntu does.

### 6.4 · One instance, and commands
**✅ Shipped · 🟢 Live · —** A second start talks to the first one over a private socket.

### 6.5 · Start at login
**✅ Shipped · 🟢 Live · —** A switch, off by default.

### 6.6 · macOS
**🟡 Partial · 🔵 Built, not in use yet · Human** `packaging/macos/build.sh` makes `BloodType.app` for Apple silicon. On macOS 27.3 Option+Space opens and closes the panel from another app, and Escape closes it. Before 0.1.9 the shortcut listened to the wrong key and a black pane filled the screen behind the bar. On macOS 27.2 it started, opened and closed its panel window, and loaded 250,000 names from a Spotlight index of 689,000 files in about 30 seconds, with 156 MB of memory. Opening the app shows the panel, and so does a click on it in the Dock, checked on macOS 27.2 and 27.3. A start at login or from a terminal stays hidden. Typing in the panel, opening results, Quick Look previews, pasting emoji, and several displays are not checked yet. BloodType shows in the Dock there, because it has no tray icon on macOS.

### 6.7 · Windows
**🟡 Partial · ⚫ No runtime path · Access** The whole program compiles for it. Nobody has linked or run it.

### 6.8 · Pictures of single screens
**✅ Shipped · 🟢 Live · —** `blood-type scene NAME OUT.png` draws one screen with made-up data, for documents and review.

## 7. Updates and reports

### 7.1 · Updates from GitHub
**🟡 Partial · 🔵 Built, not in use yet · Engineering** BloodType asks for the newest release when it starts and every hour, and offers it once in a dialog with both versions, the date, the size, and the notes. Later waits a day, and Skip waits for the next version. The description of the release must carry a valid Ed25519 signature from BloodType's own key, and the download must match its size and SHA-256. The new program must also start and give the right version before the old one is moved, and the old one is kept. Windows is missing: there the button opens the release page. The signature check is Blood's own code, which its authors call unaudited.

### 7.2 · Report an issue
**✅ Shipped · 🔵 Built, not in use yet · —** A page in the settings takes a kind, a title, and a description, and lists each fact that it attaches: versions, desktop, index, shortcut, and theme. It never attaches a path, a file name, or a search. The report is saved on the computer first, then opened in the browser as a filled-in GitHub issue. Nothing is sent before the person sends it there.
