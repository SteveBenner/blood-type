# Send via BloodType in the file manager

Right-click files or folders, choose **Send via BloodType**, and pick a place. The file goes out with that click, and a desktop message says whether it arrived. **Choose in BloodType…** opens the bar with the files loaded instead, so you can change the name and add a message first.

The submenu lists the clipboard, your devices, people, other computers, open agents, places that start a new agent, AI apps, and messengers. It asks the running BloodType each time, so it shows what you can reach now, up to 40 places. Places that cannot take what you selected are left out.

## Ubuntu (Files)

The script is in the release and in the source. If you have neither, run `git clone https://github.com/SteveBenner/blood-type.git` and change into that folder.

```sh
sudo apt install python3-nautilus
packaging/file-manager/ubuntu.sh install
nautilus -q
```

The last command closes your Files windows, and the next one has the menu. Remove it with `packaging/file-manager/ubuntu.sh remove`.

## macOS (Finder)

```sh
/Applications/BloodType.app/Contents/Resources/file-manager/macos.sh install
```

The entry is a Finder extension inside BloodType.app, off until you run this. If it does not show, switch it on in System Settings, General, Login Items & Extensions, Finder. Use `remove` to switch it off. It leaves together with the app.

## Windows (Explorer)

```powershell
powershell -ExecutionPolicy Bypass -File packaging\file-manager\windows.ps1 install
```

This script is **untested**: BloodType has no Windows release yet, and the script stops when it finds no `blood-type.exe`. Explorer needs a fixed list, so run it again when your places change. On Windows 11 the entry is under "Show more options". Use `remove` to take it out.

## For agents and scripts

`blood-type places` prints the same list as JSON, `blood-type send --to ID FILE...` sends, and `blood-type load FILE...` opens the bar. The skill in `skills/blood-type/SKILL.md` teaches an agent to set up the menu. Copy the folder `skills/blood-type` into your agent's skills folder, such as `~/.claude/skills` or `~/.codex/skills`.

## What happens to your file

Your file is never changed, moved, or deleted. A new name applies to the copy only. BloodType forgets the path when the file is sent, and keeps it only in its own history on this computer, which you can switch off or clear.
