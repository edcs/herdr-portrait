# herdr-portrait

Personal layouts for the Herdr desktop app (`herdr-app`), kept in one place and
linked into each machine's `~/.config/herdr-app/layouts`.

## Layouts

- **Portrait**: the 0.1.19 "Herdr" (`main`) look turned for a tall screen. Tabs
  and the sheet (panes, with Files and Changes beside them) on top, and a dock
  below with Spaces and Agents side by side and the machines/settings footer.
  It uses the shipped `sheet-tabs`, `sheet-pane` and `sheet-side` mods, so it
  picks up their fixes when Herdr updates. Settings › Look offers the same Pane
  gaps, Space marks and Helpers options as the default layout. There is no
  sidebar button, because the dock isn't a sidebar.

## Install

```sh
git clone https://github.com/edcs/herdr-portrait ~/Code/edcs/herdr-portrait   # already there on Syncthing machines
~/Code/edcs/herdr-portrait/install.sh
```

`install.sh` symlinks every file in `layouts/` into Herdr's layouts folder
(`$HERDR_APP_HOME/layouts` if set). Edits in the repo show up in Herdr at once.
Your clicks (sizes, hidden panels) stay in Herdr's own `layouts/.state/`, per machine.

## Updating after a Herdr release

Herdr's own `main` layout is read-only and replaced on each start, so after an
update compare `~/.config/herdr-app/layouts/main.json` with `layouts/Portrait.json`,
carry over what changed, and bump `cloned_from.version`.
