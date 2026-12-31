# Third-party work in BloodType

| Work | Where it is used | License |
|---|---|---|
| The Blood 0.0.26 standard library and its packages `ui`, `ui.app`, `ui.tokens`, `motion`, `fuzzy`, `image`, `svg`, `md`, `syntax`, `xml`, and what these need | Compiled into the program | MIT, Copyright (c) 2026 Anomaly |
| wgpu-native v29, https://github.com/gfx-rs/wgpu-native | Linked into the program on Linux, to draw | Apache-2.0 or MIT |
| Emoji names, keywords, and groups, made from the Unicode emoji files and the Unicode CLDR annotations | `domain/emoji_data.blood` | Unicode License V3, Copyright (c) 1991-2026 Unicode, Inc. |

The license texts are in `packaging/licenses/`. The library file of wgpu-native also holds Rust libraries of other authors, under MIT, Apache-2.0, or similar terms.

Emoji pictures are read from the font that the system has installed. BloodType ships no font and no picture of an emoji.

The idea of a launcher in Blood came from https://github.com/davidpdrsn/blood-launcher. That project has no license, and nothing of it, neither code, text, nor data, is part of BloodType.
