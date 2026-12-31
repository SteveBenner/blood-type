# Changelog

This project follows semantic versioning.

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
