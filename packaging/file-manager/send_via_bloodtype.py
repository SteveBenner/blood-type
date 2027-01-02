import json
import os
import shutil
import subprocess
import time

from gi.repository import GObject, Nautilus

NAME = "Send via BloodType"
ASK_SECONDS = 0.6
FRESH_SECONDS = 3.0
LABEL_MOST = 80


def program():
    own = os.path.expanduser("~/.local/bin/blood-type")
    return own if os.access(own, os.X_OK) else shutil.which("blood-type")


def start(arguments):
    found = program()
    if found:
        subprocess.Popen([found, *arguments], stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL,
                         stderr=subprocess.DEVNULL, start_new_session=True)


def fits(place, paths):
    if not place["folders"] and any(os.path.isdir(path) for path in paths):
        return False
    if not place["most"]:
        return True
    try:
        return all(0 < os.path.getsize(path) <= place["most"] for path in paths)
    except OSError:
        return False


class SendViaBloodType(GObject.GObject, Nautilus.MenuProvider):
    def __init__(self):
        super().__init__()
        self.places = []
        self.asked = 0.0
        start(["places"])

    def ask(self):
        found = program()
        if not found or time.monotonic() - self.asked < FRESH_SECONDS:
            return
        self.asked = time.monotonic()
        try:
            said = subprocess.run([found, "places"], stdin=subprocess.DEVNULL, capture_output=True, timeout=ASK_SECONDS)
            if said.returncode == 0:
                seen = json.loads(said.stdout)
                self.places = seen["places"]
                if not seen["ready"]:
                    self.asked = 0.0
        except (OSError, subprocess.TimeoutExpired, ValueError, KeyError) as why:
            print(f"{NAME}: the places were not read: {why}", flush=True)

    def get_file_items(self, files):
        paths = [file.get_location().get_path() for file in files]
        if not paths or not all(paths) or not program():
            return []
        self.ask()
        top = Nautilus.MenuItem(name="BloodType::send", label=NAME)
        menu = Nautilus.Menu()
        top.set_submenu(menu)
        number = 0
        for place in self.places:
            if fits(place, paths):
                number += 1
                item = Nautilus.MenuItem(name=f"BloodType::place{number}", label=place["label"][:LABEL_MOST].replace("_", "__"),
                                         tip=place["group"])
                item.connect("activate", lambda _item, to: start(["send", "--to", to, *paths]), place["id"])
                menu.append_item(item)
        choose = Nautilus.MenuItem(name="BloodType::choose", label="Choose in BloodType…", tip="Change the name, add a message, and pick any place")
        choose.connect("activate", lambda _item: start(["load", *paths]))
        menu.append_item(choose)
        return [top]

    def get_background_items(self, _folder):
        return []
