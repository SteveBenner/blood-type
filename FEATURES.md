# BloodType: features

A keyboard launcher and omnibar: find and open apps, files, folders, and emoji from one field, with previews.

| | |
|---|---|
| Registry for | 0.2.26 |
| Last audited | 2027-01-02 |
| Coverage | Complete |
| Checked on | Ubuntu 26.04, GNOME Shell on Wayland, in a separate desktop session without a screen, drawn in software. 0.1.5 is also installed and running on one Ubuntu 26.04 laptop, where the shortcut and the index are active |

**Build** says how far the code is: ✅ Shipped, 🟡 Partial, ⚪ Planned. **Deploy** says who can use it: 🟢 Live is part of the version that runs on that laptop, 🔵 Built, not in use yet, ⚫ No runtime path. **Blocker** names what it waits for: Access is a computer or a permission, Engineering is more work, Human is a decision, and a dash is nothing.

| Build | Deploy | Count | Share |
|---|---|---:|---:|
| ✅ Shipped | 🟢 Live | 31 | 40% |
| 🟡 Partial | ⚫ No runtime path | 2 | 3% |
| ⚪ Planned | ⚫ No runtime path | 2 | 3% |
| 🟡 Partial | 🟢 Live | 1 | 1% |
| 🟡 Partial | 🔵 Built, not in use yet | 7 | 9% |
| ✅ Shipped | 🔵 Built, not in use yet | 34 | 44% |
| All | | 77 | 100% |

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
**✅ Shipped · 🟢 Live · —** `/` and `~` list a folder. Enter, a double-click, and Tab go into the selected one, and Shift+Tab goes up. The word on the row says Browse, and Ctrl+Enter opens the folder in the file manager instead.

### 1.7 · Words inside documents
**✅ Shipped · 🟢 Live · —** From three letters on, the system index is asked for files that contain the words. It is asked last, so that names stay fast.

### 1.8 · Clipboard history
**⚪ Planned · ⚫ No runtime path · Engineering** The panel has a place for a clipboard program, and the default is an empty one, so the mode does not show. The adapter will be one configured command.

## 2. Open

### 2.1 · Open apps, files, and folders
**✅ Shipped · 🟢 Live · —** Files and apps open with Enter, and folders with Ctrl+Enter. On GNOME, whatever opens comes straight to the front, also when the app was already open: each start carries a startup notification that stays valid for ten seconds after the bar has closed, so a key pressed or a click made meanwhile does not turn it into an "is ready" message. Apps with D-Bus activation are asked directly, because `gio` leaves the notification out for them. An app that ignores the notification still cannot be raised. When a start fails within three seconds, the panel comes back and says why.

### 2.2 · Switch to a running app
**🟡 Partial · 🟢 Live · Access** Works for X11 apps and for apps with D-Bus activation. GNOME on Wayland offers nothing for the others, so their action word stays Open.

### 2.3 · Show in folder, and copy the path
**✅ Shipped · 🟢 Live · —** Ctrl+Enter and Alt+Enter. For a folder, the menu has Show in folder.

### 2.4 · The pointer follows the app
**🟡 Partial · ⚫ No runtime path · Access** Written for macOS and Windows, never run there. Wayland does not allow it, so the switch is hidden on Linux.

### 2.5 · The menu of a result
**✅ Shipped · 🟢 Live · —** A right click or Shift+F10. Files: open, show in folder, up to four other apps that open the type, open in the terminal, copy the path or the name, hide, and move to the Trash. Folders and apps have their own lists, and an app shows up to five of its own actions. Move to Trash asks for a second press in the same place and never deletes for good. Hide adds a rule that the Index page can switch off. Copying the file itself is missing, because Blood can put only text on the Linux clipboard.

### 2.6 · Send a message to an agent, an AI app, or a messenger
On Linux, type `> telegram hello` or pick an installed Telegram, Signal, Slack, or Discord entry. BloodType copies the message and opens the app. Choose a conversation and paste there.
**🟡 Partial · 🔵 Built, not in use yet · Access** `>` starts a new agent with a message, and the last row of every search sends what was typed. Claude Code and Codex come first and run as `claude -p` and `codex exec` in the home folder, with the user's own settings and no added permission; the answer shows in the panel, and a message within 15 minutes continues the chat. The web pages follow in their own group, then new chats in known project folders, desktop apps, and the user's own commands. The order is fixed, because a place used last once pushed the two command line tools down. A first word such as `grok` narrows the list to that place and is left out of the message; the panel shows the text that is sent. Open agents are not in this list, because `@` reaches them, and a saved prompt can go to them and to recent chats. An open Claude chat takes messages only from another Claude, so BloodType starts a small one that may do nothing but pass messages, compares its text with the typed one, and shows the answer. The preview of a chosen agent shows its state, ID, process, and times, the bar names the one that gets the message, and the list is read again every 5 seconds. When the chosen agent closes, one Enter is held back. When two open agents share a name and the chosen one has no address of its own, the message is refused. Claude Code also lists background agents whose program is not running; they take no message, so they are called paused and open in a terminal with the text. Codex does not say which chats are open, so "Probably open" is a guess from the files that its programs hold, and misses some. The desktop apps can only be filled in, and an existing Codex app chat gets the text by the clipboard. BloodType does not send into an open Codex chat on the command line, because delivery there could not be shown to work. A new agent also starts in Antigravity, in an installed Grok app, and on the web pages of Claude Code, Codex, Grok, and Gemini, and only those that the computer can start are listed. Codex and Gemini on the web and Grok Bot offer no way to fill in a text, so the message is copied. Checked on Linux with stand-in programs, the helper with one real Claude chat, and the two commands with the real programs outside the panel. What each website does with a filled-in message follows its documentation or reports by others and was not seen in a signed-in browser. Not run on a real Mac, and Windows has none of it.

### 2.7 · Calculator and unit conversions
**✅ Shipped · 🔵 Built, not in use yet · —** A calculation or a conversion typed in a normal search is answered by the first row, with no prefix. It is BloodType's own code: numbers of 64 bits, up to 14 digits shown, 6 for a conversion, and 81 units of 12 kinds. Text that only looks like math, such as a date, a phone number, or a year range, is left to the search, and `=` overrules that. Currencies are left out on purpose, because BloodType connects only to GitHub. An answer that does not exist is said in words. Checked on Linux with about 150 inputs and in the panel.

### 2.8 · Send a message anywhere
**🟡 Partial · 🔵 Built, not in use yet · Access** Send lists every place for a message in one list: paste into the app the user was in, copy, other devices, open agents, and all places of `>`. Devices come from the Angio on this computer, which also delivers, so there is no second pairing and no new connection. Pasting uses the RemoteDesktop portal of the desktop, which asks once; the code comes from Angio. Terminals get Shift+Insert with the message as the selected text, because Ctrl+V means something else there. The list stays empty until the places on this computer are known: in a first version Enter could come too early and sent the text to an agent instead. Checked on Linux with GNOME's real permission window, in a Wayland app, an X11 app, and a terminal. Missing: paste on Windows, and the browser chats that Angio knows. Not checked: a Mac, and a real second device.

### 2.9 · Send what is typed
**✅ Shipped · 🔵 Built, not in use yet · —** While the field has text, a Send button stands in the bottom row, left of the other hints. A click or Shift+Enter opens the list of places with the same words, and Enter sends. It takes two steps on purpose, because the place shows before anything leaves. The words stay as typed, so a text that begins with the name of an AI is not taken apart. It replaces the Send button of the empty bar. Checked on Linux by key and by click.

### 2.10 · People and other computers
**🟡 Partial · 🔵 Built, not in use yet · Access** Send lists the people stored in Aorta, with each way to reach them, and the computers of the network that are online. Aorta delivers by Telegram, iMessage, or a text file, and BloodType repeats what Aorta says: sent, handed over, ready but not sent, or may have arrived. Nothing is listed without Aorta. Checked on Linux with a stand-in that answers as Aorta 0.1.5 does. Missing: a check with the real Aorta and a real person.

### 2.11 · Copy from a talk
**✅ Shipped · 🔵 Built, not in use yet · —** Text in a talk is selected as in any text: drag, double-click for a word, three clicks for a line. A line is the written one, even when the preview breaks it, and dragging after a double click grows by words. Dragging past the edge scrolls on. The selection is kept as places in the message, not on the screen, so the copy has the original text without the breaks of the preview. Ctrl+C belongs to the talk only while something is selected there, so the text field keeps its own copy. Copy chat takes the whole talk, oldest message first, with who wrote what, and a message that failed keeps its reason. Names and delivery states cannot be selected. Checked on Linux in the dark and light themes, at 100 and 150 percent text. Not run on a Mac.

### 2.12 · Send files and folders
**🟡 Partial · 🔵 Built, not in use yet · Access** Files and folders dropped on the bar load as a chip with a name that can be changed for the copy; the original is never touched. Up to 64 go together. People, devices, and other computers get a copy through Aorta or Angio, a local agent gets a reference, an agent on another computer gets a copy by ssh first, and web pages and messengers get the file by the clipboard. The path is forgotten after the send, except in the history of typed texts. A send that fails keeps the chip and the message. Checked on Linux with real drags from Files, with stand-ins for Aorta, Angio, the agents, and the other computer, and by pasting into Firefox. On a Mac, the reading of dragged files was checked without a mouse. Missing: a real drag on a Mac and a real delivery.

### 2.13 · Send via BloodType in the file manager
**🟡 Partial · 🔵 Built, not in use yet · Access** One entry in the right-click menu, with a submenu that asks the running BloodType for its places each time and leaves out those that cannot take the selection. A click sends at once, and a desktop message says whether the file arrived. Ubuntu uses an extension of Files, macOS a Finder extension inside the app that may reach only BloodType's own socket, and Windows entries in the registry of the user. Each has a script to install and remove it, without administrator rights. Checked in Files on Ubuntu from the menu to the delivery. On a Mac, the extension starts and reads the places. Missing: a look at the menu in Finder, and any run on Windows.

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
**✅ Shipped · 🔵 Built, not in use yet · —** The two bottom corners of the results set their width and height, from 600 by 320 up to 8 points from the edges of the screen, and a double click brings back the usual 800 by 400. Until 0.2.21 they made the whole interface larger or smaller, which now only Interface size does. The corner follows the pointer, and the bar stays where it is, so a lower bar leaves less height. Above the bar, the upper corners do it. Lists, emoji, previews, and the gradient use the new size, and text keeps its size. Emoji grow in a very large grid, because the ui package holds 256 pictures per window and a full screen of small ones stayed half empty. Three small dots show the corner, because the ui package has no diagonal pointer. Checked on Linux below, above, and beside the bar, with and without the preview.

### 5.10 · Gradient editor
**✅ Shipped · 🔵 Built, not in use yet · —** 2 to 8 stops, linear at any angle or radial around a chosen center, edited on a bar with a dial or a center pad. Blood's own gradient has only two stops, down or across, so BloodType renders the gradient into one picture, mixed in linear light and dithered, and each part of the panel shows its piece of it. A two color gradient from an earlier version looks as before.

### 5.11 · Text size
**✅ Shipped · 🔵 Built, not in use yet · —** A slider from 50 to 150 percent changes only the text of the bar, the results, the previews, and the menu, apart from the interface size, which changes everything. Rows grow with larger text, so fewer fit, and at large sizes the buttons in the empty bar make room for the search text. The settings window keeps its text, because its pages have a fixed layout. Checked on Linux at 50, 100, and 150 percent.

### 5.12 · Starter actions
**✅ Shipped · 🔵 Built, not in use yet · —** A settings page chooses which of eight buttons the empty bar shows. More, the three dots, keeps its room at the end and lists the actions that are not in the bar, so each one stays within reach. It measures with the code that draws the bar, so its verdict holds for the size, the text size, and the shorter bar beside the results. Too many buttons are allowed: the bar shows the first ones that fit, and the page turns amber and names the others. Before, one button too many hid them all. The order is fixed. Checked on Linux, without a clipboard program.

### 5.13 · Movable middle line
**✅ Shipped · 🔵 Built, not in use yet · —** The line between the results and the preview can be dragged, as long as the results keep 280 points and the preview side 300, and a double click brings back equal halves. Emoji columns are counted anew while it moves. A file preview is made again in the new width when the line is let go. Checked on Linux.

### 5.14 · Compactness
**✅ Shipped · 🔵 Built, not in use yet · —** A slider moves rows, lines, headings, emoji, and menu items closer together. At 100 percent a row is 33 high instead of 44, so 10 results fit instead of 8. The bar, the bottom row, and the settings window keep their spacing, because their layout is fixed. Checked on Linux with text at 50, 100, and 150 percent.

### 5.15 · Folding sections on the Commands page
**✅ Shipped · 🔵 Built, not in use yet · —** New command, Your commands, and each group of ready-made searches fold by a click or a key, and stay that way after a restart. A folded one says what it holds. Checked on Linux.

## 6. System

### 6.1 · Global shortcut
**✅ Shipped · 🟢 Live · —** Alt+Space through GNOME's portal, which asks once. The answer lasts over restarts, and BloodType does not ask again by itself after a refusal. The app entry must be installed, or the portal turns BloodType away. The panel shows when the key goes down and takes the keyboard when it comes up, or after 150 ms, whichever is first: GNOME says nothing when Alt comes up before Space. GNOME also keeps the release of Space from the panel, which would then see it as held and lose the first real space, so after a longer hold the panel renews its focus once. GNOME also repeats the shortcut while the keys are held, and BloodType counts the repeats as one press. Because the panel waits for the keyboard, GNOME used to announce "BloodType is ready"; the panel is now a utility window, which GNOME never announces.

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

## 8. Platelets

### 8.1 · One contract for small functions
**✅ Shipped · 🔵 Built, not in use yet · —** A platelet is a folder with `platelet.yml`, scripts, and optional skills, specs, and docs. The six built-in functions are written in the same form, so their rows, help, and settings come from one definition. The contract puts the work in scripts: a platelet that uses a model has to name the steps and the reason. One command can build on the rows of another, at most three in a chain.

### 8.2 · Permission and sandbox
**✅ Shipped · 🔵 Built, not in use yet · —** A platelet of the user runs only after the user allowed exactly those files, and one changed byte ends that. Scripts run under bubblewrap on Linux and sandbox-exec on macOS with an empty environment. Checked with a script that tries to get out: keys, documents, its own folder for writing, the internet, and the desktop session were closed, and only the named folder was open. A script that hangs, floods, or answers rubbish is stopped and named. `processes: yes` cannot be held to files, and the permission page says so.

### 8.3 · Platelets page and command line
**✅ Shipped · 🔵 Built, not in use yet · —** The page switches built-in platelets off, shows what each own one may touch and its faults with line numbers, and has Allow and Take back. `blood-type platelet check` gives the same faults in a terminal.

### 8.4 · Port finder
**✅ Shipped · 🔵 Built, not in use yet · —** Names the program on a port with its folder and command. Stopping takes a second Enter at least 600 ms later, works only on the user's own programs, and checks the start time of the process, so that a reused process number cannot hit the wrong one.

### 8.5 · Dates and time zones
**✅ Shipped · 🔵 Built, not in use yet · —** Counts days, adds spans to dates, and converts times with the zone data of the system. A time that the clocks skip is said to be skipped. Cities are those in the zone data, so Tokyo is known and Osaka is not.

### 8.6 · Timers
**✅ Shipped · 🔵 Built, not in use yet · —** Up to 20, kept in a file, so they ring after a restart. One that ended while BloodType was not running rings at the next start and says when it was over.

### 8.7 · Your own commands
**✅ Shipped · 🔵 Built, not in use yet · —** A word runs up to eight steps in order: open a page, path, or app, run a program, start one, use a terminal or a platelet, copy, notify, or type into the bar. Up to 100, one text file each. Programs start without a shell, so `;` and `$HOME` in the typed text stay text. They have the user's full rights, which is why a command that starts one asks for a second Enter until its exact file is allowed. Quick links of earlier versions move here by themselves. Each kind of step was tried in the app on Linux, the terminal with a stand-in. On a Mac none was tried yet.

### 8.8 · Generators
**✅ Shipped · 🔵 Built, not in use yet · —** `uuid`, and `password` with 8 to 128 characters, from the system's random source. After a run, the password was found in no file of BloodType.

### 8.9 · Tripwires
**✅ Shipped · 🔵 Built, not in use yet · —** `when NAME is idle, tell NAME to TEXT`, with idle, busy, closes, or needs me, and `tell me` for a notification. It acts once, after two readings five seconds apart agree, so that a short pause does not set it off. An agent that closes first ends its tripwire with a notification. Checked with stand-in agents.

### 8.10 · Make a platelet by asking
**✅ Shipped · 🔵 Built, not in use yet · —** `make: WISH` has Claude Code, or otherwise Codex, write a platelet in a folder for drafts, the one place where it may write. BloodType checks the contract, clashes of words, missing programs, and the syntax of each script, and sends faults back for at most three rounds. A draft with faults is never added, and a finished one waits for the user's permission. The prompt asks for scripts wherever a script can do the work, because a script does the same thing each time and costs nothing. With the same prompt and options, the real Claude Code and Codex each wrote a working platelet outside the app; the steps in the app were tried with a stand-in.

### 8.11 · Ready-made searches
**✅ Shipped · 🔵 Built, not in use yet · —** 84 websites in nine groups, each with a short word and a switch, all off at first. Most addresses were opened once with a sample search. About 20 sites, such as Stack Overflow, npm, and LinkedIn, showed a robot check or a login page then, so their addresses follow a public list.

### 8.12 · Welcome page
**✅ Shipped · 🔵 Built, not in use yet · —** The very first start opens the settings with the searches to pick from. It shows once, and only when there is no settings file, so an update does not bring it up.

### 8.13 · Commands from scripts and keys
**✅ Shipped · 🔵 Built, not in use yet · —** `blood-type do WORD TEXT` starts BloodType when needed and runs the command. It refuses one that the user has not allowed in the bar.

## 9. Agents

### 9.1 · Saved prompts
**✅ Shipped · 🔵 Built, not in use yet · —** `#` lists prompts that are plain Markdown files, so they can be edited, synced, and kept in Git. One goes to exactly one agent, open or new. Runs are counted when a prompt is sent, and not when it is copied. The bar holds one line, so longer prompts are written in their file. Words in braces are blanks that are filled from what is typed after the name.

### 9.2 · Who needs me
**✅ Shipped · 🔵 Built, not in use yet · —** `@` lists open Claude Code agents, those that wait for the person first, with a warning when two at work share a folder. Codex reports no states, so its chats are listed only as probably open. An empty list says where BloodType looked and offers the computers that are off. The details of an agent have a color for each line, by what it says. The list is read again every 5 seconds and stays where it was scrolled to.

### 9.3 · Go to an agent
**🟡 Partial · 🔵 Built, not in use yet · Access** Enter selects the tmux pane or opens a background agent in a terminal, both checked. Raising the window of a terminal without tmux works only under X11 and has not been tried on a real desktop, and neither has macOS. Where it cannot be done, the panel says so.

### 9.4 · Agents ask you
**✅ Shipped · 🔵 Built, not in use yet · —** `blood-type mcp` gives an agent the tool `ask_user`. The question waits in the bar with up to six choices, and the call stays open until an answer, a limit of up to an hour, or a cancel. The bar never opens by itself, because the next key would then answer. Claude Code called the tools for real; the answers were tried with a stand-in for the agent.

### 9.5 · Small functions as agent tools
**✅ Shipped · 🔵 Built, not in use yet · —** Commands marked `for_agents` become tools from the same definition that makes their row in the bar. Reading runs at once, and a change needs one permission for each call. Only platelets whose files the person allowed are offered.

### 9.6 · Agent history
**✅ Shipped · 🔵 Built, not in use yet · —** `what happened at 2pm` shows the state of every Claude Code agent at that moment and the events around it, and a new chat can start from there with the story as its first message. BloodType looks every 15 seconds, or every 60 while no agent is open, because one look costs about 70 ms of processor time. The history holds states, messages, and questions in one file for each day, readable only by the user, for 14 days. Times without BloodType stay empty and are never guessed. Codex reports no states. Checked with stand-in agents.

### 9.7 · Agents on other computers
**✅ Shipped · 🔵 Built, not in use yet · —** The settings list the computers in the user's ssh setup, all off. One that is switched on shows its open agents, recent chats, and projects beside the local ones, labeled with its name. BloodType runs ssh with the user's keys, never asks for a password, gives up after 5 seconds, and names a computer that it cannot reach. A helper Claude on that computer passes a message on, and a new chat opens in a local terminal that is connected to it. BloodType cannot raise a window on another computer, so it offers no "Go to it" there. The listing was run between two real computers, where it took 0.6 seconds for 19 agents; messages, new chats, and tripwires were checked with a stand-in for the second computer.

## 10. What you typed

### 10.1 · History of typed texts
**✅ Shipped · 🔵 Built, not in use yet · —** A clock beside the settings button, Ctrl+H, and `!` list the last 200 texts that opened or sent something. Enter puts one back into the bar and runs nothing, so an old message is never sent by accident. Copying a result does not add its text. The list stays on this computer, each text can be removed, and clearing everything takes a second Enter.

### 10.2 · Click to select, double-click to open
**✅ Shipped · 🔵 Built, not in use yet · —** The second press has to hit the row that the first one selected, so two quick clicks on different rows open nothing. A switch brings back opening with one click.
