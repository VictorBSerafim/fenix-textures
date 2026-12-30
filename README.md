# Fenix Textures

[![English](https://img.shields.io/badge/English-1f6feb?style=for-the-badge)](README.md)
[![Mudar para português](https://img.shields.io/badge/Portugu%C3%AAs-30363d?style=for-the-badge)](README.pt-BR.md)

The single resource pack of my Minecraft 1.21.4 server. It joins the textures of all my plugins, so players download one file.

## Folders

- `packs/NAME`: the textures of one plugin.
- `packs/shared`: files that more than one plugin needs, such as `copper_ingot.json`.
- `dist`: the finished packs. Published files never change, because servers may be using their links.

## Build

You need JDK 21 and a shell (Git Bash on Windows).

```sh
./build.sh JDK21_BIN VERSION
```

The result is `dist/fenix-textures-VERSION.zip`, and the command shows its sha1. The build stops if two folders have the same file.

## Licenses

Each folder keeps its own license, which also goes inside the zip:

- `packs/chestpack`: [GPL-3.0](packs/chestpack/LICENSE.txt), because it uses textures from [Iron Chests](https://github.com/progwml6/ironchest). See the [credits](packs/chestpack/CREDITS.txt).
- The other folders: MIT. See the `LICENSE.txt` in each one.
