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
| Escape | Clear the field, then close |

### Move the bar

Drag the bar by any part that is not text or a button. Guide lines show the grid of your screen, and the bar snaps to them, most easily in the center. BloodType opens where you left it. A double click on the bar brings it back to its first place.

A right click on the bar opens a menu with the settings and the side where the results show: left of the bar, right of it, above it, or Auto. Auto shows them below the bar, and above it when the bar is low on the screen.

Drag a bottom corner of the results to make everything larger or smaller.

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

BloodType connects to GitHub and nowhere else, to look for its own new releases and to download one when you press Install. It sends its own version and nothing about you; as with every website, GitHub sees the address of your connection. The switch is in Settings, Updates, and `BLOOD_TYPE_NO_UPDATES=1` turns it off for good. An issue report leaves your computer only when you send it in your browser. It writes its settings, the results you chose, and a cache of previews under your home folder, and you can switch the learning off or clear it. The log never holds a search text, a file name, or clipboard text.

## More

- [FEATURES.md](FEATURES.md): every feature with its state
- [ROADMAP.md](ROADMAP.md): BloodType's own file indexer in 0.3.0, and asking apps from the bar after that
- [THIRD-PARTY.md](THIRD-PARTY.md): the work of others in BloodType
- `specs/`: the app spec and the design
- [CONTRIBUTING.md](CONTRIBUTING.md) and [SECURITY.md](SECURITY.md): how to report a problem

## License

MIT. See [LICENSE](LICENSE).
