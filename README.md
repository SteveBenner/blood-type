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
| `blood-type platelet` | Check, list, and try platelets |

| Key | What it does |
|---|---|
| Up, Down | Previous or next result |
| Down in an empty field | List running apps and what you opened last |
| Enter | What the action word on the row says: Open, Browse, Switch, Copy, or Run. Browse goes into the folder and lists it |
| Ctrl+Enter | Show the file in its folder, or open the folder in the file manager |
| Alt+Enter | Copy the path |
| Tab, Shift+Tab | Into the selected folder, or complete the name. One folder up |
| Right click, or Shift+F10 | The menu of a result: open with another app, open in the terminal, copy the path or name, hide, move to the Trash |
| `:` | Search emoji. Tab changes the skin tone |
| `/` or `~` | List a folder |
| `>` | Write to Claude Code or Codex |
| `@` | Open agents, those that wait for you first |
| `#` | Your saved prompts |
| Ctrl+S | Save the typed message as a prompt |
| Ctrl+comma | Open the settings |
| Escape | Clear the field, then close |

### Move the bar

Drag the bar by any part that is not text or a button. Guide lines show the grid of your screen, and the bar snaps to them, most easily in the center. BloodType opens where you left it. A double click on the bar brings it back to its first place.

A right click on the bar opens a menu with the settings and the side where the results show: left of the bar, right of it, above it, or Auto. Auto shows them below the bar, and above it when the bar is low on the screen.

Drag a bottom corner of the results to make everything larger or smaller.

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
| `gh blood` | A quick link of your own, set on the Platelets page of the settings |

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

### Send a message to Claude Code or Codex

Type `>` and your message, and press Enter. The bar names the agent that gets it. The list shows open agents first, with what each is doing, then recent chats and new chats in your projects, on the command line or in the desktop app. The preview shows the folder, ID, process, and times of a chat. Press Tab to find another one by typing. In a normal search, the last row sends what you typed.

- An open Claude Code chat gets the message through a small helper Claude that uses your own account, and its answer shows in BloodType. The chat sees it as a message from another session, so it may ask you before it does something.
- The desktop apps open with the message filled in, and you press Enter there. An existing Codex app chat opens with the message copied, for you to paste.
- Everything else is sent at once in a new terminal window. Send at once, on the Search page of the settings, turns that off.
- Claude Code says which chats are open, but Codex does not. A Codex chat marked "Probably open" is a guess from the files that Codex holds open, and some open chats are missed.
- A place of your own is a name and a command, such as `Notes = codex -C ~/Notes {message}`.

This needs Claude Code or Codex on Linux or macOS. It has not been run on a real Mac yet.

### Save prompts

Type `# review = Review my unsaved changes` to save a prompt, or press Ctrl+S while you write a message. `#` lists your prompts: type to filter, press Enter, and choose the open agent or new chat that gets it. Tab puts a prompt of one line in the bar so that you can change it first. The small number says how often you sent it.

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

The Appearance page of the settings changes the theme, size, opacity, corners, and colors. A gradient has 2 to 8 colors, at any angle or in a circle: press its bar to add a color, and drag a color to move it. BloodType keeps text readable. The Contrast switch turns that off, and your colors are then used exactly as picked.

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

BloodType connects to GitHub and nowhere else, to look for its own new releases and to download one when you press Install. It sends its own version and nothing about you; as with every website, GitHub sees the address of your connection. The switch is in Settings, Updates, and `BLOOD_TYPE_NO_UPDATES=1` turns it off for good. A message to Claude Code or Codex leaves only when you send it, and then through that program. What you write after `make:` goes the same way. A platelet of your own reaches the network only when it says so and you allowed it. An issue report leaves your computer only when you send it in your browser. It writes its settings, the results you chose, a cache of previews, and the history of your agents with your messages under your home folder. You can switch the learning and the history off or clear them. The log never holds a search text, a message, a file name, or clipboard text.

## More

- [FEATURES.md](FEATURES.md): every feature with its state
- [ROADMAP.md](ROADMAP.md): BloodType's own file indexer in 0.3.0, and asking apps from the bar after that
- [THIRD-PARTY.md](THIRD-PARTY.md): the work of others in BloodType
- `specs/`: the app spec and the design
- [CONTRIBUTING.md](CONTRIBUTING.md) and [SECURITY.md](SECURITY.md): how to report a problem

## License

MIT. See [LICENSE](LICENSE).
