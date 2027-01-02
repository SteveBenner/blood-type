# Changelog

This project follows semantic versioning.

## [0.2.26] - 2027-01-02

### Fixed
- Linux: after Alt+Space the bar could not be typed in for a second, and the letters went to the program behind it. This happened whenever Alt came up before Space, because GNOME does not report the release then. The bar now takes the keyboard within 0.2 seconds, in whichever order the keys come up.

## [0.2.25] - 2027-01-02

### Added
- Drag files and folders onto the bar. They show as a chip beside your message. Click its name, or press F2, to change the name that the copy arrives under. Your own file keeps its name. Then choose the place and press Enter.
- People, devices, and other computers get a copy of the file. An agent on this computer gets a reference to where it is, and an agent on another of your computers gets a copy in Downloads there. For web pages and messengers, the file goes on the clipboard, ready to paste.
- After the send, BloodType forgets where the file is, except in the history of what you typed, which can load it again.
- "Send via BloodType" in the right-click menu of Files on Ubuntu and of Finder on a Mac, with a submenu of every place that can take the file. Scripts add it and take it out again. A script for Windows is included, but has never been run there.
- `blood-type places`, `blood-type send`, and `blood-type load`, for scripts and agents, and a skill that teaches an agent to set up the menu.

### Changed
- The bar comes back by itself when you start to drag a file within ten seconds after it closed.
- Only the bar and its results take clicks. A click on the clear area below the bar now reaches the window behind it.

## [0.2.24] - 2027-01-01

### Fixed
- Linux: everything that BloodType opens or sends to another app now comes straight to the front: web searches such as Google, AI chats on the web, Telegram and the other messengers, terminals, files, and folders. Before, GNOME often showed a message such as "Firefox is ready" instead, mostly when the app was already open and took a moment to answer.
- Linux: files and folders that open in GNOME's own apps, such as Text Editor and Files, come to the front as well.
- Linux: pages and folders opened from the settings, and Show in folder, come to the front as well.

## [0.2.23] - 2027-01-01

### Added
- Text in a talk can be selected. Drag over it, double-click a word, or click three times for a whole line, then press Ctrl+C, or Cmd+C on a Mac. The copy has the original text, without the line breaks of the preview.
- A Copy chat button at the bottom right copies the whole talk at once, oldest message first, with who wrote what.

### Fixed
- Long addresses in a talk were cut off. They now go on in the next line, and code keeps its indentation.
- With large text or a narrow preview, the end of a long answer could not be reached by scrolling.
- Scrolling a preview slowly on a touchpad did nothing.

## [0.2.22] - 2027-01-01

### Changed
- Dragging a bottom corner of the results now sets their width and height, up to the edge of the screen. Before, it made everything larger or smaller, which Interface size on the Appearance page still does. A double click on a corner brings back the usual size.
- Pictures, PDF pages, texts, and folder lists fill the larger preview.
- The line between the results and the preview has more room to move when the results are wider.

### Fixed
- A paused agent, one that Claude Code lists although its program is not running, could be chosen but not reached: "No agent named … is reachable". It now opens in a terminal with your message.
- With a high Compactness, the last result that was partly visible was missing from the list.

## [0.2.21] - 2027-01-01

### Added
- A Send button at the bottom right while you type. Click it or press Shift+Enter, choose the place, and press Enter.
- Send lists your people and the other computers on your network, when Aorta is installed. Aorta delivers by Telegram, iMessage, or as a text file, and BloodType shows what Aorta reports.
- Drag the line between the results and the preview to give one of them more room. A double click makes equal halves again.
- A Compactness slider on the Appearance page moves rows and lines closer together, so more results fit.
- The sections of the Commands page fold, and stay folded after a restart.

### Changed
- The empty bar no longer has a Send button. `send:` still works.

## [0.2.20] - 2027-01-01

### Fixed
- If you move or delete BloodType while it runs on macOS, the updater now explains how to reopen it from Applications and keeps the previous version available.

## [0.2.19] - 2027-01-01

### Added
- A Send button in the bar, or `send:`. It sends your message to any place BloodType knows: the app you were in, the clipboard, your other devices, an open agent, a new one, a messenger, or a web page. The place you used last comes first.
- Paste into the app you were in, also on Linux. GNOME asks once for permission.
- Your other devices, when Angio runs on this computer. Angio delivers the message.
- A More button, the three dots at the end of the bar. It lists the starter actions that the bar does not show, and Enter opens one.
- Open an installed messaging app from Send on Linux so you can choose the conversation before pasting the draft.

### Changed
- Send and More are on at first, and your own choice of buttons gets both once. The Starter actions page turns them off.

## [0.2.18] - 2027-01-01

### Added
- After `>`, Claude Code and Codex answer right in BloodType. They run as `claude -p` and `codex exec`, in your home folder and with your own settings. A message within 15 minutes continues the same chat.

### Changed
- The list after `>` has a fixed order: Claude Code, then Codex, then the web pages in a group of their own, then terminal windows and desktop apps.

### Fixed
- The place you used last, such as a web page, took the top of the list, and the command line tools stood below it among all the others.
- The list stayed empty while Claude Code was slow to name its open agents.

## [0.2.17] - 2027-01-01

### Added
- A Starter actions page in the settings. It turns each button at the right end of the empty bar on or off, and shows the bar as it will look. History and Folders can be added to the ones you had.
- The page says whether your choice fits: a green strip when it does, and an amber one that names the buttons that do not. A colored meter shows the room that each button takes.

### Fixed
- When one button too many was on for the width of the bar, or with larger text, all of them disappeared. Now as many show as fit.

## [0.2.16] - 2027-01-01

### Added
- Text size, on the Appearance page of the settings: from 50 to 150 percent, for the text in the bar, the results, the previews, and the menu. Interface size still changes everything together.
- After `>`, a first word such as `claude`, `codex`, `grok`, or the name of one of your own places shows only those places and marks the match. `> grok explain this` sends "explain this", and the preview shows the exact text. Any other first word stays part of your message.
- Colors in the agent views. What an agent is doing has a color in the list, and each line of its details has its own: status, computer, ID, process, times, model, branch, and folder.

### Changed
- `>` starts new agents only. Open agents and earlier chats are no longer in its list. To write to an open agent, use `@` and Message it. A saved prompt can still go to open agents and recent chats.
- The second line of every result is quieter, so names stand out more.

### Fixed
- The agents list jumped back to the top every few seconds while you scrolled. It now stays where you left it, and so does the message list.
- Typing after `>` did not change the list.

## [0.2.15] - 2027-01-01

### Added
- A message can start a new agent in more places: Claude Code, Codex, Grok, and Gemini on the web, Antigravity, and the Grok apps, besides the command lines and the Claude and ChatGPT desktop apps. BloodType lists only what your computer can start. Claude Code and Grok on the web, Antigravity, and Grok Build open with your message filled in. For the others your message is copied, and you paste it.
- Blanks in saved prompts. Save `review = Review {file} and name the three biggest risks`, then type `# review login.rs`. With several blanks, put commas between the words.
- The Prompts and Commands pages and the `#` list show a worked example with the blank in its own color. Previews of prompts color their blanks too.

### Removed
- The Folders button in the empty bar. Typing `/` or `~` opens folders as before.

### Fixed
- The agents list was empty when your agents run on another computer, and it did not say why. It now offers "Look for agents on NAME" for each computer in your ssh setup that is off. One Enter switches it on and lists its agents. The message list offers the same while no agent is open.
- When no agent is open anywhere, the list says where BloodType looked and offers to start one.

## [0.2.14] - 2027-01-01

### Changed
- The folders where BloodType looks for programs on another computer are a plain list in the code. It looks in the same places as before.

## [0.2.13] - 2027-01-01

### Added
- Commands of your own. A word opens a page, a file, or an app, runs a program, or does several of these in order: `docs My docs = https://example.com/search?q={text} then app Files`. Each command is a small text file, and the new Commands page of the settings makes and changes them.
- A command that runs a program shows its exact steps and asks for a second Enter the first time, and again after every change to its file.
- 84 ready-made searches, among them Google, YouTube, GitHub, Stack Overflow, Hacker News, Reddit, X, LinkedIn, Amazon, npm, PyPI, and ArchWiki. Type `yt cats` and press Enter. All are off until you switch them on.
- At the very first start, a welcome page lets you pick the searches you want.
- `blood-type do yt cats` runs a command from a script or from a keyboard shortcut of your desktop.
- `commands` lists your commands and the searches that are on. When nothing matches and Google or DuckDuckGo is on, a row offers a web search.

### Changed
- Quick links are commands now. BloodType moves the ones you have by itself, once.
- When you type only the word of a small function, an app stands above it only if a word of the app's name starts with it. `yt` no longer puts Rhythmbox first.

## [0.2.12] - 2027-01-01

### Added
- A history of what you typed: the clock beside the settings button, Ctrl+H, or `!`. Search it, use a text again, copy it, remove it, or clear everything. It keeps 200 texts on your computer, and a switch turns it off.
- Agents on your other computers. Switch a computer from your ssh setup on in the settings, under Search, and its open agents, recent chats, and projects show beside the ones here, with its name. Messages, tripwires, and new chats work there too.

### Changed
- A click selects a result, and a double-click opens it. Open with one click, in the settings under Search, brings the old way back.
- When you write a message, a new chat in Claude Code, Codex, and each of their installed desktop apps stands right below the open agents. They were at the end of a long list before.

### Fixed
- An empty list of agents now says which computers it covers. It gave no hint that agents on another computer were left out.

## [0.2.11] - 2027-01-01

### Added
- A history of your agents. `what happened at 2pm` shows how each Claude Code agent stood at that moment, with the changes, messages, and questions around it. Days, `2 hours ago`, and an agent's name work too, and `history` shows the last 24 hours.
- Enter on a moment starts a new chat that gets the story, with the folders and sessions of the agents.
- The history stays on your computer for 14 days and includes the text of your messages. `history clear` removes it, and the switch for Agent history on the Platelets page stops it.

## [0.2.10] - 2027-01-01

### Added
- Make your own small function by saying what you want: `make: show my unsaved git work in ~/Projects`. Claude Code or Codex writes the platelet in a folder of its own, BloodType checks it and sends faults back, and nothing runs before you allow it on the Platelets page. The agent is told to put as much as possible into scripts and to use a model only where judgment is needed.
- `make: NAME: what to change` changes one of your own platelets. The version before stays in `platelet-drafts`.

## [0.2.9] - 2026-12-31

### Added
- Agents can ask you. `blood-type mcp` gives Claude Code and Codex the tool `ask_user`: the question waits in the bar with its choices, and one key answers it. You can also write your own answer, go to the agent, or decline. The README has the two commands that connect them.
- `tell_user`, a short message from an agent on your desktop.
- Small functions as agent tools: ports, dates, timers, UUIDs, and your own platelets with `for_agents: yes`. A tool that changes something waits until you allow that one call.
- Skills inside an allowed platelet are offered to agents as files to read. Nothing is installed.

### Changed
- A result without a second line stands in the middle of its row.

### Fixed
- Long text in the preview sometimes broke its lines too early.

## [0.2.8] - 2026-12-31

### Added
- Saved prompts: `#` lists them, and Enter sends one to an open or a new agent. Save with `# review = Review my changes`, with Ctrl+S on a typed message, or on the new Prompts page of the settings. A small number shows how often you sent each one. Every prompt is a Markdown file of your own.
- `@` shows your open agents, with those that wait for you first. Enter goes to the agent, Ctrl+Enter writes to it, and Alt+Enter tells you when it is idle. Two agents at work in the same folder get a warning.
- Tripwires: `when parser is idle, tell docs to update the guide`, or `when parser needs me, tell me`. BloodType watches, acts once, and keeps them over a restart.

### Changed
- In the settings, Ctrl+3 opens Prompts, and the pages after it moved by one.

### Fixed
- Ctrl+Enter and Ctrl+comma did nothing in the bar on Linux. They work now.
- A small function, such as `uuid`, sometimes did not answer the last letter that was typed.

## [0.2.7] - 2026-12-31

### Added
- Platelets: small functions for the bar, and a way to add your own. A platelet is a folder with a `platelet.yml`, scripts, and, if you like, agent skills, specs, and docs. `specs/platelet.yml` is the contract.
- Your own platelets run only after you allow them, in a sandbox that holds them to the folders, network, and programs they named. Change one byte, and BloodType asks again.
- Port finder: `port 3000` shows which program uses the port, and a second Enter stops it. `ports` lists all.
- Dates and time zones: `days until june 12`, `june 12 + 3 weeks`, `5pm london`, and `time in tokyo`.
- Timers: `timer 10 min tea` rings even after a restart, and `timers` lists and stops them.
- Quick links: a word of your own opens an address with the rest of the line in it, such as `gh blood`.
- Generators: `uuid` and `password 24`. BloodType keeps neither.
- Settings, Platelets: switch the built-in ones off, read what your own may touch, allow them or take that back, and edit quick links.
- `blood-type platelet check`, `list`, `try`, and `contract`.

## [0.2.6] - 2026-12-31

### Added
- A calculator. Type `12*4`, `100 + 16%`, `20% of 50`, `2^10`, or `sqrt(2)`, and the answer is the first result. Enter copies it, Alt+Enter copies the question with the answer, and Tab puts the answer in the bar to go on with.
- Unit conversions, such as `72 kg in lb`, `350 F in C`, `5 ft 10 in in cm`, and `3 GB in MB`: length, mass, temperature, volume, area, speed, time, data, energy, pressure, power, and angle.
- The menu of a converted answer also copies the number without its unit.

Everything is calculated on your computer. Dates, phone numbers, and year ranges are searched as before; start with `=` to calculate them.

## [0.2.5] - 2026-12-31

### Added
- The bar says which agent gets your message before you press Enter, and the panel names it again after delivery.
- Open agents come first under their own heading, with what each is doing: idle, working, waiting for your answer or for permission, or in the background.
- The preview of a chat shows its status, folder, ID, process, start, and last message. Codex chats show the model and the Git branch.
- Two agents with the same name show a short ID. You can also find an agent by its ID, process number, or branch.
- Codex chats that look open are marked "Probably open". Codex does not say which are open, so BloodType looks at the files its programs hold open, and misses some.

### Changed
- The list is read again every 5 seconds while it is shown. If the agent you chose closes, BloodType says so and waits for a second Enter.

### Fixed
- When two open agents share a name and Claude Code gives no address for the chosen one, the message is refused. Before, it could reach the other one.

## [0.2.4] - 2026-12-31

### Added
- Send a message to Claude Code or Codex from the bar. Type `>` and your message, or choose the last row of any search. It goes to an open chat, a recent chat, or a new chat in one of your projects, on the command line or in the desktop app. Tab finds another place.
- An open Claude Code chat gets the message through a small helper Claude, and its answer shows in BloodType. The helper may only pass messages, and BloodType checks that it passed yours on unchanged.
- Settings, Search: Send at once, which can be turned off to only fill messages in, and places of your own, each a name and a command.

Messages work on Linux and macOS, and only when Claude Code or Codex is installed. The Mac part is not run on a real Mac yet.

## [0.2.3] - 2026-12-31

### Added
- A new gradient editor: 2 to 8 color stops that you add, drag, recolor, and remove, with Reverse and Space evenly.
- Gradients at any angle, set with a dial, or in a circle around a center you drag.
- A Contrast switch in the appearance settings. Off, your colors are used exactly as picked: no warnings, no fixes, and no colors that change by themselves.

### Changed
- Gradients are drawn as one smooth picture across the bar and the results. A two color gradient from an earlier version looks as before.
- The buttons "Top to bottom" and "Left to right" gave way to the dial, and "Swap colors" is now "Reverse".

## [0.2.2] - 2026-12-31

### Added
- A right click anywhere on the bar opens a menu: Settings, and where the results show: Auto, left of the bar, right of the bar, or above it.
- The two bottom corners of the results resize the whole interface when you drag them. It can now be as small as 50%, down from 80%. The settings window stays at 80% or more.
- The corner radius goes up to 28 points, which makes the bar a full pill.

### Changed
- A right click on the bar opened the settings before. They are now the first line of its menu.

### Fixed
- Settings: the hands of the skin tone buttons were blank from the second time the settings opened.
- Linux: GNOME no longer shows "BloodType is ready" when the panel opens over another app.
- The word beside the Enter key at the bottom of the results was cut off at some sizes.

## [0.2.1] - 2026-12-30

### Changed
- The app id is `io.github.SteveBenner.BloodType`. GNOME asks for the shortcut once more, and macOS for its permissions. If BloodType started at login, switch that on again.

## [0.2.0] - 2026-12-30

### Added
- Updates: BloodType looks for a new release on GitHub when it starts and every hour, and offers it with its notes, date, and size. Install, wait a day, or skip that version.
- An update is installed only when its signature, checksum, size, and version are right. If anything is wrong, the version you have stays.
- Settings, Report an issue: write what happened, see everything that is attached, and open it as a filled-in issue on GitHub.
- A switch for the automatic check. With `BLOOD_TYPE_NO_UPDATES=1`, BloodType never asks GitHub.

### Changed
- BloodType is open source under the MIT license.
- BloodType now connects to GitHub, and only there. Before, it used no network at all.

### Fixed
- The color picker takes the keyboard: Escape closes it, and Tab and the arrow keys move in it. Before, keys were dropped while it was open.
- macOS: the Dock opens the panel even when the backing behind the bar could not be hidden.

## [0.1.9] - 2026-12-30

### Fixed
- macOS: the black pane behind the bar is gone. The ui package puts a solid backing into every panel window, and the panel covers the whole screen; BloodType now hides that backing and the window shadow. In a picture of the window, 100% of it was solid before, and 97.6% is clear after.
- macOS: Alt+Space (Option+Space) opens the panel. BloodType gave the system the number of the character in place of the number of the key, so it listened to Option+U and still reported the shortcut as active. Space was key 32 before, which is U on a Mac, and is key 49 after. Every other shortcut that can be recorded had the same fault.
- Windows: letters, function keys, and most signs had the wrong number too; Space, digits, Tab, and Enter were right. F1 was 57364 before and is 112 after. Both systems now have their own key table in `domain/hot_key.blood`.

## [0.1.8] - 2026-12-30

### Added
- A right click on the bar opens the settings. Results and emoji keep their own menu.

### Changed
- The app is called BloodType everywhere it is seen: `BloodType.app`, windows, menus, settings, and messages. The program is still `blood-type`. The app id changed too, so macOS and GNOME ask for their permissions once more. Start at login moves to the new name by itself. Older entries below keep the name Type.

### Fixed
- macOS: emoji and skin tones are drawn, with the system's own emoji font. BloodType looked only for Google's emoji font in Linux folders, so none appeared.

## [0.1.7] - 2026-12-30

### Fixed
- macOS: opening Type.app shows the search panel. Before, the app started hidden, and only the shortcut showed the panel, so it looked broken.
- macOS: clicking Type in the Dock, or opening the app again, shows the panel while Type runs. Blood's window library drops that event, so Type now listens for it itself.
- macOS: the panel takes the keyboard without bringing the whole app to the front, as launchers do there.
- macOS: the first panel stays open when macOS interrupts it with a permission question.

## [0.1.6] - 2026-12-30

### Fixed
- macOS: Type no longer says that Spotlight is off while Spotlight is still counting. The count takes about 14 seconds with 690,000 files, and Type gave up after 15. It now waits up to a minute.

## [0.1.5] - 2026-12-30

### Added
- Files on cloud drives are found by name: FUSE mounts such as pCloud, rclone, and google-drive-ocamlfuse, and synced folders such as Dropbox, OneDrive, Nextcloud, and MEGA. Type lists them itself and downloads nothing for that. Network shares and FUSE programs that Type does not know can be switched on.
- Settings, Index: the section Cloud and network drives, with the state and a switch for each drive.
- The rule group Cloud drive leftovers: Git files and the work files of Dropbox, Google Drive, Nextcloud, ownCloud, and MEGA are left out inside drives.
- `blood-type status` lists the drives.

### Changed
- A new icon: a drop of blood before an underscore, like a waiting prompt. The tray icon and the About page show the same mark.
- The app entry on Linux is called BloodType.
- On a cloud or network drive, only files up to 8 MB are read for a preview, and the next rows are not prepared.
- Files on a mounted drive no longer use up the places of local files when names are loaded from Ubuntu's index.

### Removed
- The rule group Cloud and network drives, which hid these drives. A switch for each drive takes its place.

### Fixed
- Quit ends Type within five seconds when a drive does not answer.

## [0.1.4] - 2026-12-30

### Added
- `packaging/macos/build.sh` makes `Type.app` on a Mac with Apple silicon, with an icon and a signature for local use.

### Fixed
- macOS: Type starts at once. It waited up to 10 seconds, because it asked for permission to use System Events before anything else. It now asks when emoji are first searched.
- macOS: files are found again. The question for every file name matched nothing on macOS 27, so Type reported an empty index.
- macOS: file names and dates come from Spotlight in one stream, newest first, instead of one look at every file on the disk. In a home folder with 689,000 files, 250,000 names are ready about 30 seconds after the start, and Quit no longer waits for them.
- Type asks for the state of the index once at a time. On a large home folder on macOS, five counts of 12 seconds each had to finish before the names were loaded.

## [0.1.3] - 2026-12-30

### Changed
- The command, the package, and the folders for settings and data are named `blood-type`. They were named `btype` up to 0.1.2, and older entries keep that name. Type does not move an older installation by itself: rename the folder `btype` to `blood-type` under `~/.config` and `~/.local/share` before the first start, and switch Start at login off and on again.

### Fixed
- Alt+Space held for more than half a second no longer closes the panel again. GNOME repeats the shortcut while the keys are down, and each repeat opened or closed the panel. Repeats now count as one press until the key comes up.

## [0.1.2] - 2026-12-30

### Added
- The bar can be moved: drag it by any part that is not text or a button. Type opens where it was last put, on every display size.
- Guide lines while the bar moves, made from the size of the screen: left, center, and right by top, upper, middle, lower, and bottom. The bar snaps to them, and the center pulls the strongest. A double click on the bar brings it back to its first place.
- A menu on every result, by a right click or Shift+F10: open, open with another app, the app's own actions, open in the terminal, show in folder, copy the path or the name, hide from the results, and move to the Trash. The Trash asks for a second press.
- The results open above the bar when there is no room below it.

### Changed
- An empty field shows only the bar. The results open with the first letter, and Down lists running apps and what was opened last.
- Enter and a click on a folder go inside and list its content. The word on the row is Browse. Ctrl+Enter opens the folder in the file manager.
- The panel is one clear window over the visible screen. Only the part around the bar takes the pointer, and a click beside it reaches the program below.

## [0.1.1] - 2026-12-30

### Fixed
- Alt+Space no longer fills the field with spaces, and the first space of a search is no longer lost. The panel took the keyboard while Space was still down, and GNOME never reports that key's release. Type now takes the keyboard when the key comes up, and ignores a space in an empty field.
- One press of Escape closes an empty panel again after Alt+Space opened it.
- The Linux installer refreshes an existing icon cache, so the Type icon shows without a new login.

## [0.1.0] - 2026-12-30

### Added
- One search field for apps, files, folders, emoji, and Type's own actions. Results filter on every key, show which letters matched, and load in pages of 60 while you scroll.
- Previews beside the list: pictures, SVG, code with colors, Markdown, text, folders, and app details drawn by Type itself, and PDF, Office, and video through the thumbnailers of the system. Previews are kept in memory and on disk, within fixed limits.
- Learned ranking, from what you opened for which letters. A switch turns it off, and a button clears it.
- Emoji by name and keyword, with recents and skin tones.
- Folder browsing with `/` and `~`.
- Exclusion rules: 144 patterns in 13 groups, each with its own switch, and room for your own. On Ubuntu, Apply writes them into the system index, counts files before, and can restore the old settings.
- Two themes, Savant Dark and Savant Light, and Auto. Size, opacity, corner radius, every color, and a gradient can be changed, saved as presets, and are checked for readable contrast.
- Eight ways for the panel to open, None among them.
- A global shortcut through GNOME's portal, a button that frees Alt+Space for Type and gives it back, a tray icon, one instance per user, and start at login.
- The commands `btype`, `toggle`, `settings`, `status`, `quit`, and `scene`, which draws one screen to a picture.
- Adapters for macOS and Windows. They compile, and nobody has run them yet.
