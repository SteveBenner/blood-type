# BloodType

A keyboard launcher and omnibar. Press Alt+Space, type a few letters, and press Enter: BloodType opens the app, folder, or file, switches to the app when it already runs, or copies the emoji. The selected result shows a preview beside the list.

The command is `blood-type`. BloodType is written in [Blood](https://github.com/anomalyco/blood), needs no account, and keeps your files, searches, and choices on your computer.

## Platforms

| System | State |
|---|---|
| Ubuntu 26.04 with GNOME on Wayland | Run and checked, in a separate desktop session without a screen. See [FEATURES.md](FEATURES.md) |
| macOS 15 or newer on Apple silicon | Built and started on macOS 27.2 and 27.3: opening the app, clicking it again, or Option+Space shows the panel, and the file names from Spotlight load. Typing, opening, and previews are not checked yet |
| Windows | Written and compiled, never run |

## Use

| Command | What it does |
|---|---|
| `blood-type` | Start BloodType in the background, or open the panel when it runs |
| `blood-type toggle` | Open or close the panel. Starts BloodType when it does not run |
| `blood-type settings` | Open the settings |
| `blood-type status` | Print the state as JSON |
| `blood-type quit` | Stop BloodType |
| `blood-type do WORD TEXT` | Run one of your commands or searches, for example `blood-type do yt cats` |
| `blood-type places` | List every place that can take a file, as JSON |
| `blood-type send --to ID FILE` | Send files to one of these places. `--text` adds a message |
| `blood-type load FILE` | Open the panel with the files loaded |
| `blood-type platelet` | Check, list, and try platelets |

| Key | What it does |
|---|---|
| Up, Down | Previous or next result |
| Down in an empty field | List running apps and what you opened last |
| Enter | What the action word on the row says: Open, Browse, Switch, Copy, or Run. Browse goes into the folder and lists it |
| Ctrl+Enter | Show the file in its folder, or open the folder in the file manager |
| Alt+Enter | Copy the path |
| Tab, Shift+Tab | Into the selected folder, or complete the name. One folder up |
| Click, double-click | Select a result, open it. The Search page of the settings can make one click open it |
| Right click, or Shift+F10 | The menu of a result: open with another app, open in the terminal, copy the path or name, hide, move to the Trash |
| `:` | Search emoji. Tab changes the skin tone |
| `/` or `~` | List a folder |
| `>` | Write to an agent or an AI app |
| Shift+Enter | Send what you typed: choose the place, then press Enter |
| F2 | Change the name that a loaded file arrives under |
| Ctrl+C | Copy the text you selected in a talk |
| `send:` | Send a message to an app, a device, an agent, or the clipboard |
| `more:` | More starter actions |
| `@` | Open agents, those that wait for you first |
| `#` | Your saved prompts |
| `!`, Ctrl+H, or the clock | What you typed before |
| Ctrl+S | Save the typed message as a prompt |
| Ctrl+comma | Open the settings |
| Escape | Clear the field, then close |

### Move the bar

Drag the bar by any part that is not text or a button. Guide lines show the grid of your screen, and the bar snaps to them, most easily in the center. BloodType opens where you left it. A double click on the bar brings it back to its first place.

A right click on the bar opens a menu with the settings and the side where the results show: left of the bar, right of it, above it, or Auto. Auto shows them below the bar, and above it when the bar is low on the screen.

Drag a bottom corner of the results to make them wider, narrower, taller, or shorter, up to the edge of the screen. Move the bar up for more height. A double click on a corner brings back the usual size. To make everything larger or smaller, use Interface size on the Appearance page of the settings. Drag the line between the results and the preview to give one of them more room, and double-click it for equal halves.

### Calculate and convert

Type a calculation, and the first result is the answer: `12*4`, `100 + 16%`, `20% of 50`, `10 mod 3`, `2^10`, or `sqrt(2)`. Enter copies the answer, Alt+Enter copies the question too, and Tab puts the answer in the bar so that you can go on.

`72 kg in lb` converts units. It knows length, mass, temperature, volume, area, speed, time, data, energy, pressure, power, and angle, and adds up `5 ft 10 in in cm`. Cups, pints, gallons, and tons are the US ones. There are no currencies, because their rates would need the internet.

Functions are `sqrt`, `cbrt`, `abs`, `round`, `floor`, `ceil`, `exp`, `ln`, `log`, `log2`, `sin`, `cos`, `tan`, `asin`, `acos`, and `atan`. Angles are in radians; write `sin(30°)` or `sin(30 deg)` for degrees. Start with `=` to calculate something that looks like a date, such as `=10/5/2026`.

### Small functions

| Type | What you get |
|---|---|
| `ports`, `port 3000`, `port node` | The program behind a port. Enter stops it after a second press |
| `days until june 12`, `june 12 + 3 weeks` | The days, or the date |
| `5pm london`, `5pm london in tokyo`, `time in tokyo` | The time here or there |
| `timer 10 min tea`, `timers` | A timer that rings even after a restart, and the list |
| `uuid`, `password 24` | A random UUID or password. BloodType keeps neither |
| `when parser is idle, tell docs to update the guide` | A tripwire: BloodType waits for that agent, then sends the message. With `tell me`, it shows a notification |
| `what happened at 2pm`, `history` | What your agents did, and what you told them |
| `commands` | Your commands and the searches that are on |

### Search websites

Type a word and what you look for: `yt cats` searches YouTube, `gh blood` searches GitHub, and `npm vite` searches npm. BloodType has 84 of these searches, and all are off until you pick yours: at the first start, or later on the Commands page of the settings.

### Make your own commands

Write a command in one line on the Commands page: its word, a name if you like, `=`, and what it does.

```text
docs Our docs = https://docs.example.com/search?q={text}
work,w Start work = app Firefox then https://mail.example.com then ~/Projects
up = run git -C ~/notes pull then say {previous}
sum = type > summarize {clipboard}
```

| Step | What it does |
|---|---|
| An address, `~/folder`, or `/path` | Opens it |
| `app NAME` | Opens an app |
| `run PROGRAM ...` | Runs a program and waits for it, at most two minutes |
| `start PROGRAM ...` | Starts a program and goes on |
| `terminal PROGRAM ...` | Runs it in a terminal window |
| `platelet ID COMMAND ...` | Uses one of your platelets |
| `copy TEXT`, `say TEXT` | Copies the text, or shows it as a notification |
| `type TEXT` | Puts the text into the bar. It must be the last step |

`{text}` is the rest of your line, `{1}` to `{9}` are its single words, `{clipboard}` is what you copied last, `{date}` and `{time}` are now, and `{previous}` is what the last program printed. A command stops at the first step that fails and says which one.

Each command is also a text file in `~/.local/share/blood-type/commands`, named after its word, with one step in each line. `name:` and `also:` lines at its top set the name and more words, and `#` starts a comment.

`run`, `start`, and `terminal` use no shell, so text you type is never run as code. They have the same rights as you, without a sandbox. A command with one of these steps or a platelet therefore shows its exact steps and waits for a second Enter the first time, and again whenever its file changes. Saving it on the Commands page counts as that permission.

To give a command a key of its own, add a custom shortcut in your desktop's keyboard settings that runs `blood-type do WORD`.

### Write a platelet

These functions are platelets, and you can add your own. A platelet is a folder in `~/.local/share/blood-type/platelets`, or `~/Library/Application Support/blood-type/platelets` on a Mac:

```
branches/
  platelet.yml
  scripts/list.py
```

```yaml
platelet: 1
id: branches
name: Branches
version: 1.0.0
about: "Lists the Git branches of a project"
commands:
  - id: list
    words: [branches]
    title: "List branches"
    by: {script: scripts/list.py}
may:
  read: [~/Projects]
  programs: [git]
```

```python
#!/usr/bin/env python3
import json, pathlib, subprocess, sys

ask = json.load(sys.stdin)
folder = pathlib.Path.home() / "Projects" / ask["input"]
git = ["git", "-C", folder, "branch", "--format=%(refname:short)"]
for name in subprocess.run(git, capture_output=True, text=True, check=True).stdout.split():
    print(json.dumps({"row": {"id": name, "title": name, "copy": name}}))
```

A script reads one line of JSON and prints one line for each result. It must be executable. Skills for agents, specs, and docs can lie next to the scripts.

- `blood-type platelet check FOLDER` reports every fault with its line, and `blood-type platelet contract` prints all the rules.
- Nothing runs before you press Allow on the Platelets page. That page shows what the platelet may touch. When a file of it changes, BloodType asks again.
- Scripts run in a sandbox, by bubblewrap on Linux and sandbox-exec on macOS. They reach only what the definition names, and never your keys, browser profiles, or mail. `processes: yes` is the exception: such a script can reach other programs, and through them your files, and the page says so.
- On Linux this needs the package `bubblewrap`. Windows runs no scripts.

### Let an agent write it

Type `make:` and what you want, such as `make: show my unsaved git work in ~/Projects`, and press Enter. Claude Code or Codex writes the platelet in a folder for drafts, and BloodType checks it. Look at it on the Platelets page, then allow it. `make: NAME: what to change` changes one of your own.

Your line goes to that agent, and so do the files of the platelet that you change. Name the folders and programs it should use, because the agent cannot look at your computer.

### Send a message anywhere

Type your message, then press Shift+Enter or click Send at the bottom right. You can also start with `send:`. The list shows every place that can take it, with the one you used last on top:

- **Paste into the app you were in** puts it at the cursor there. The first time, GNOME opens a window named Remote Desktop: turn on Allow Remote Interaction and press Share. BloodType uses this only to press the paste keys. On a Mac, System Events must be allowed for BloodType. Windows has no paste.
- **Copy** puts it on the clipboard.
- **Your devices** are the computers paired in [Angio](https://github.com/SteveBenner/angio). Angio must be running here, and the message lands on the clipboard of the other computer.
- **People and other computers** come from [Aorta](https://github.com/SteveBenner/aorta), when it is installed here. Store people there once. Aorta delivers by Telegram, iMessage, or as a text file, and BloodType shows what it reports.
- **Open agents**, new agents, messengers, web pages, and your own places work as described below.

Tab searches the list. Your message is on the clipboard before a paste is tried, so nothing is lost when one fails.

### Send files and folders

Open the bar and drag files or folders onto it. The bar closes when you click another window, and comes back when you start to drag within ten seconds. Each load shows as a chip beside your message:

- Click the name, or press F2, to change it. The copy arrives under the new name, and your own file keeps its name. Several files go together under their own names.
- Type a message if you want one, press Tab to find the place, and press Enter to send.
- People, devices, and other computers get a copy. Angio takes single files up to 64 MB and no folders.
- An agent on this computer is told where the file is, and nothing is copied. For an agent on another of your computers, the file is first copied to Downloads/BloodType there.
- For a web page, a messenger, or Copy, the file goes on the clipboard, and you paste it.

BloodType forgets where the file is once it is sent. Only the history of what you typed keeps it, and Use loads it again.

"Send via BloodType" can also be in the right-click menu of your file manager, with these places as a submenu. Scripts for Ubuntu, macOS, and Windows add and remove it: see [the guide](docs/file-manager-menu.md), or give your agent the skill in [skills/blood-type](skills/blood-type/SKILL.md).

### Send a message to an agent or an AI app

Type `>` and your message, and press Enter to start a new agent with it. The list shows everything on your computer that can start one, and the bar names the one that gets the message. In a normal search, the last row sends what you typed.

Claude Code and Codex come first. They run on the command line, as `claude -p` and `codex exec`, in your home folder and with your own settings, and the answer shows in BloodType. A message within 15 minutes continues the same chat. They can't ask you for a permission there, so what your settings don't allow is refused. The web pages come next, then new terminal windows and desktop apps.

Start with a name to pick the place: `> grok explain this` shows only Grok and sends "explain this". The names are `claude`, `codex`, `chatgpt`, `grok`, `gemini`, `antigravity`, your own places, and your other computers. Any other first word is part of the message. Tab searches the whole list instead, and then your message stays as it is.

To write to an agent that is already open, type `@`, select it, and choose Message it with Ctrl+Enter. A saved prompt can go to open agents and recent chats too. An agent whose program is not running is paused: it opens in a new terminal with your message.

To copy from a talk, drag over the text, double-click a word, or click three times for a whole line, and press Ctrl+C, or Cmd+C on a Mac. Copy chat, at the bottom right, copies the whole talk, oldest message first.

- An open Claude Code chat gets the message through a small helper Claude that uses your own account, and its answer shows in BloodType. The chat sees it as a message from another session, so it may ask you before it does something.
- A new agent can also start in Claude Code or Codex in a terminal window, in the Claude or ChatGPT desktop app, in Antigravity, in a Grok app, or on the web pages of Claude Code, Codex, Grok, and Gemini. Only those that your computer can start are listed.
- Claude Code and Grok on the web open with your message filled in. Codex and Gemini on the web take no text from outside, so your message is copied, and you paste it there.
- The desktop apps open with the message filled in, and you press Enter there. An existing Codex app chat opens with the message copied, for you to paste.
- Everything else is sent at once in a new terminal window. Send at once, on the Search page of the settings, turns that off.
- Claude Code says which chats are open, but Codex does not. A Codex chat marked "Probably open" is a guess from the files that Codex holds open, and some open chats are missed.
- A place of your own is a name and a command, such as `Notes = codex -C ~/Notes {message}`.

This works on Linux and macOS. It has not been run on a real Mac yet.

### Use agents on your other computers

The Search page of the settings lists the computers from your ssh setup, under Other computers. All are off at first. `@` also offers "Look for agents on NAME" for each one that is off, and Enter there switches it on. When one is on, its open agents, recent chats, and projects show beside the ones here, with its name on each row. Messages, tripwires, and the agent history work with them too, and a new chat opens in a terminal window that is connected to that computer.

BloodType uses your ssh keys and never asks for a password, so a computer has to answer `ssh NAME` without one. Claude Code or Codex must be installed there.

### Find what you typed

Click the clock in the lower left corner, press Ctrl+H, or type `!`. Enter puts a text back into the bar without running it, Ctrl+Enter copies it, and Alt+Enter removes it. BloodType keeps the last 200 texts that opened or sent something, on this computer only. Remember what you type, on the Search page of the settings, turns that off.

### Save prompts

Type `# review = Review my unsaved changes` to save a prompt, or press Ctrl+S while you write a message. `#` lists your prompts: type to filter, press Enter, and choose the open agent or new chat that gets it. Tab puts a prompt of one line in the bar so that you can change it first. The small number says how often you sent it.

A word in braces is a blank. Save `# review = Review {file} and name the three biggest risks`, then type `# review login.rs` to fill it in. With several blanks, put commas between the words.

Each prompt is a Markdown file in `~/.local/share/blood-type/prompts`, or `~/Library/Application Support/blood-type/prompts` on a Mac. The Prompts page of the settings renames, changes, opens, and removes them. Write prompts of several lines in their file.

### See who needs you

`@` lists the open agents: first those that wait for your answer or permission, then those at work, then the idle ones. Enter goes to the agent, in its tmux pane, window, or app. On Wayland, no program may raise the window of another one, so a terminal without tmux may stay where it is, and BloodType says so. Two agents at work in the same folder get a warning.

### Look back

`what happened at 2pm` shows how every agent stood at that moment, and what happened half an hour before and after it: changes, your messages, and the questions you answered. `what happened yesterday parser`, `what happened 2 hours ago`, and `history`, for the last 24 hours, work too. Enter on the first line starts a new chat that knows this story.

BloodType writes this down while it runs, in `~/.local/share/blood-type/flight`, or `~/Library/Application Support/blood-type/flight` on a Mac. It keeps 14 days, including the text of your messages, and nothing leaves the computer until you start a chat from it. `history clear` removes everything. To stop it, turn off Agent history on the Platelets page of the settings. Codex does not report what it is doing, so only your messages to it appear.

### Let agents ask you

An agent can put a question on your desktop and wait for the answer. Add BloodType to your agents once:

```
claude mcp add --scope user blood-type -- blood-type mcp
codex mcp add blood-type -- blood-type mcp
```

On a Mac, write `/Applications/BloodType.app/Contents/MacOS/blood-type mcp` after the `--`. Codex ends a tool after 60 seconds, so put `tool_timeout_sec = 3600` under `[mcp_servers.blood-type]` in its `config.toml`.

A message tells you who asks what. Open BloodType: the question is there, and Enter picks the first choice. You can also write an answer, go to the agent, or decline. To make agents use it more often, tell them in your `CLAUDE.md` or `AGENTS.md` to ask with `ask_user`.

The agent also gets the small functions as tools: ports, dates, timers, UUIDs, and the commands of your own platelets that set `for_agents: yes`. What only reads runs at once. What changes something, such as starting a timer, waits until you allow that one call.

### Change the look

The Appearance page of the settings changes the theme, size, opacity, corners, and colors. Interface size changes everything, and Text size changes only the text, from 50 to 150 percent. Compactness moves rows and lines closer together, so more results fit. A gradient has 2 to 8 colors, at any angle or in a circle: press its bar to add a color, and drag a color to move it. BloodType keeps text readable. The Contrast switch turns that off, and your colors are then used exactly as picked.

### Choose the buttons in the bar

The empty bar shows a few buttons at its right end. The Starter actions page of the settings turns each one on or off: Emoji, Clipboard, Message, Agents, Prompts, History, Folders, and More. More is the three dots at the end: it lists the actions that the bar does not show, and Enter opens one. The page shows your bar as it will look. When you choose more than fit, a strip turns from green to amber and names those that are left out. Smaller text makes room for more.

### The first start on GNOME

- GNOME asks once whether BloodType may use Alt+Space. Wayland gives no app a global key without that question.
- GNOME itself uses Alt+Space for the window menu. The Shortcut page of the settings has a button that frees the key and another that gives it back.
- Files come from Ubuntu's own index. If it is empty or skips your folders, the Index page says so, counts what an index of your home folder would hold with your exclusion rules, and changes the system settings only when you press Apply. Restore brings back the old values.

### Cloud drives

BloodType finds files on pCloud, on Google Drive and others through rclone or google-drive-ocamlfuse, and in the synced folders of Dropbox, OneDrive, Nextcloud, and similar programs. It reads names, sizes, and dates, and downloads nothing for that. Git files and the leftovers of sync programs are left out. Network shares, such as SMB, NFS, and sshfs, are listed too but start switched off. The Index page of the settings has a switch for each drive.

A preview does read the selected file, so BloodType shows one only for files up to 8 MB on such a drive. Google Drive through GNOME's Online Accounts is not supported, because it shows ids in place of file names.

## Build

You need Blood 0.0.26, Clang 19 or newer, wgpu-native v29, and the development packages for Wayland, XCB, xkbcommon, FreeType, HarfBuzz, and Fontconfig. The headers and the library of wgpu-native must be in a system folder such as `/usr/local/include/webgpu` and `/usr/local/lib`, because Blood reads the headers of a dependency from nowhere else.

```sh
blood build blood_type.main --release -o blood-type
packaging/linux/install.sh ./blood-type
```

The script puts the program in `~/.local/bin` and adds the app entry and its icon. The app entry must be installed, or GNOME does not offer the global shortcut.

On a Mac you need Blood 0.0.26 and the Xcode command line tools. This makes `BloodType.app` in the folder you name:

```sh
packaging/macos/build.sh build
```

The app is signed for local use only. A copy that a browser downloaded is stopped by macOS until you allow it in System Settings under Privacy & Security. macOS asks before BloodType may use System Events, which it needs to paste an emoji.

## Privacy

BloodType connects to GitHub and nowhere else, to look for its own new releases and to download one when you press Install. It sends its own version and nothing about you; as with every website, GitHub sees the address of your connection. The switch is in Settings, Updates, and `BLOOD_TYPE_NO_UPDATES=1` turns it off for good. A message to an agent or an AI app leaves only when you send it, and then through that program. On the web, the message is part of the address, so Claude Code and Grok get it as soon as their page opens. A file leaves only when you send it, from the bar or from the menu of your file manager, and then the same way, or through Aorta, Angio, or your own ssh. What you write after `make:` goes the same way. A platelet of your own reaches the network only when it says so and you allowed it. A website search opens in your browser, so that website sees what you typed. A program that one of your commands starts can do what you can. An issue report leaves your computer only when you send it in your browser. It writes its settings, the results you chose, a cache of previews, and the history of your agents with your messages under your home folder. You can switch the learning and the history off or clear them. The log never holds a search text, a message, a file name, or clipboard text.

## More

- [FEATURES.md](FEATURES.md): every feature with its state
- [ROADMAP.md](ROADMAP.md): BloodType's own file indexer in 0.3.0, and asking apps from the bar after that
- [THIRD-PARTY.md](THIRD-PARTY.md): the work of others in BloodType
- `specs/`: the app spec and the design
- [CONTRIBUTING.md](CONTRIBUTING.md) and [SECURITY.md](SECURITY.md): how to report a problem

## License

MIT. See [LICENSE](LICENSE).
