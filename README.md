<h1 align="center">Herdr Portrait</h1>

<p align="center">
  A portrait layout for the <a href="https://herdr.dev">Herdr</a> desktop app, built on its 0.1.19 look.<br>
  Your terminals and agents fill the top of a tall screen, and your spaces and agents sit in a dock underneath.
</p>

<p align="center">
  <img alt="Herdr 0.1.19 or later" src="https://img.shields.io/badge/herdr-0.1.19%2B-3b82f6">
  <img alt="macOS and Linux" src="https://img.shields.io/badge/platform-macOS%20%7C%20Linux-555">
  <img alt="No mods needed" src="https://img.shields.io/badge/mods-shipped%20only-2ea44f">
</p>

<p align="center">
  <img src="screenshots/portrait-dark.png" width="520" alt="The Portrait layout: Claude Code above a git diff, with Spaces and Agents in a dock below">
</p>

## Why

Herdr's default layout puts the spaces and agents sidebar on the left, which suits a wide
screen. On a monitor turned on its side, that sidebar takes width you'd rather give to your
terminals and leaves empty space at the bottom of the list. Portrait moves the sidebar into a
dock under the panes, so each terminal gets the full width of the screen.

## Features

- **The 0.1.19 look.** Tabs, pane headers and programs share one rounded surface, and the
  active tab takes the color of a full-screen program.
- **Folder and branch in every pane header**, as in the default layout.
- **A dock with Spaces and Agents side by side.** It includes the *Search or run* box,
  each space's branch, the agent count in the Agents heading, and the machine and settings
  footer. Drag the boundary above the dock to resize it.
- **Files and Changes beside the panes**, opened from the buttons at the top right.
- **The same Settings › Look options as the default layout:** Pane gaps, Space marks and
  Helpers.
- **Uses only mods that ship with Herdr** (`sheet-tabs`, `sheet-pane`, `sheet-side`, `files`,
  `changes`), so fixes to them in Herdr updates reach this layout too.
- **Light and dark.** It follows the theme you pick in Herdr.

## Screenshots

<table>
  <tr>
    <td align="center"><img src="screenshots/portrait-changes.png" width="280" alt="Changes panel beside the panes"><br><sub>Changes beside the panes</sub></td>
    <td align="center"><img src="screenshots/portrait-fullscreen.png" width="280" alt="A full-screen program filling the pane edge to edge"><br><sub>Full-screen programs, edge to edge</sub></td>
    <td align="center"><img src="screenshots/portrait-light.png" width="280" alt="The layout in the light Paper theme with the Files panel open"><br><sub>Light theme, with Files</sub></td>
  </tr>
</table>

## Portrait + Nearhost

A second layout, `Portrait-Nearhost` ("Portrait + Nearhost" in Settings), adds a column on the
left for the [Nearhost panel](https://github.com/nearhost/herdr): your dev servers' `.test`
addresses, server connections, requests waiting for an answer and recent activity, next to the
same Portrait layout. Above it sits a
[GitHub pull requests panel](https://github.com/lucasprag/herdr-github-prs); drag the line between
the two to share out the height. Drag the column's edge to resize it (240 to 960px), or hide it with its header
button and bring it back with the tab bar's sidebar button.

<p align="center">
  <img src="screenshots/portrait-nearhost.png" width="620" alt="Portrait with the Nearhost panel in a column on the left">
</p>

It needs two mods installed: `nearhost` from [nearhost/herdr](https://github.com/nearhost/herdr),
and `github-prs` from [lucasprag/herdr-github-prs](https://github.com/lucasprag/herdr-github-prs),
which also needs the [GitHub CLI](https://cli.github.com) signed in. Without them, Herdr's settings
mark the layout as needing a missing mod. The screenshot above predates the pull requests panel.

## Portrait + PRs

A third layout, `Portrait-PRs` ("Portrait + PRs" in Settings), has only the pull requests panel in
the left column, for machines without Nearhost. It needs the `github-prs` mod and the GitHub CLI,
as above. Drag the column's edge to resize it (240 to 960px).

## Requirements

- The Herdr desktop app (`herdr-app`) **0.1.19 or later**. Earlier versions don't ship the
  `sheet-*` mods that this layout uses.
- `bash` and `ln` for the install script (macOS and Linux). On Windows, copy the files in
  `layouts/` you want into Herdr's `layouts` folder by hand.

## Install

```sh
git clone https://github.com/edcs/herdr-portrait.git ~/Code/edcs/herdr-portrait
~/Code/edcs/herdr-portrait/install.sh
```

`install.sh` symlinks each file in `layouts/` into `~/.config/herdr-app/layouts`, or into
`$HERDR_APP_HOME/layouts` if that variable is set. If a real file with the same name is already
there, it's renamed to `<name>.pre-link-<time>` rather than overwritten.

Because the files are linked rather than copied, a `git pull` updates the layout, and Herdr
reloads it straight away.

## Use

Open **Settings › Look** and pick **Portrait**, **Portrait + Nearhost** or **Portrait + PRs**. You can also press <kbd>Ctrl</kbd>
<kbd>Shift</kbd> <kbd>L</kbd> to cycle through layouts, or run:

```sh
herdr-app do layout.switch '{"name":"Portrait"}'
```

### Options

These appear in the layout's card under **Settings › Look**.

| Option      | Values              | What it does                                              |
| ----------- | ------------------- | --------------------------------------------------------- |
| Pane gaps   | Off, 4, 8, 12       | Space between split panes. With a gap, each pane gets its own rounded frame. |
| Space marks | Color, Letter       | Marks each space with a color dot, or with its first letter. |
| Helpers     | Show, Folded        | Whether an agent's helpers start expanded in the Agents list. |

## Layout

```text
┌──────────────────────────────────────────┐
│ ● ● ●  tab │ tab │ +        Files Changes │  sheet-tabs
├──────────────────────────────┬───────────┤
│ pane header · folder · branch│           │
│                              │  Files /  │  sheet-pane
│           terminals          │  Changes  │  (panel opens on demand)
│                              │           │
├──────────────────────────────┴───────────┤
│ Search or run      │ Agents 3            │
│ Spaces          +  │ Working …           │  sheet-side
│ ● api              │ Idle …              │  (spaces | agents)
│ ● website          │                     │
├────────────────────┴─────────────────────┤
│ This computer ⌄                        ⚙ │  sheet-side foot
└──────────────────────────────────────────┘
```

Node ids (`tabs`, `sheet`, `main`, `panel`, `dock`, `spaces`, `agents`) match Herdr's own
layout wherever they have the same job. This lets the shipped mods and the Pane gaps option
find the nodes they act on.

## Customize

Edit `layouts/Portrait.json`. Herdr reloads it when you save, and `herdr-app status` reports
any errors. Herdr's layout reference is in `~/.config/herdr-app/AGENTS.md` on any machine
with Herdr installed.

Sizes you change by dragging, and panels you show or hide, are saved per machine in
`~/.config/herdr-app/layouts/.state/`, not in this repo.

## Keeping up with Herdr

Herdr replaces its own `main` layout on every update, but it never changes personal layouts
like this one. After a Herdr release that changes the default look:

1. Compare `~/.config/herdr-app/layouts/main.json` with `layouts/Portrait.json`.
2. Carry over the changes, leaving out the sidebar's structure.
3. Update `cloned_from.version` to the new release.

## Uninstall

```sh
rm ~/.config/herdr-app/layouts/Portrait{,-Nearhost,-PRs}.{json,svg}
```

Rename any `Portrait.*.pre-link-*` backups to bring back an older version.

---

<sub>Herdr Portrait is an unofficial personal layout. It isn't made by or affiliated with the Herdr project.</sub>
