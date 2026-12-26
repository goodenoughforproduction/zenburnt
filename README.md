# zenburnt

Zenburn color theme files for a set of terminal tools.

The palette is based on the original Zenburn by Jani Nurminen:
<https://github.com/jnurmine/Zenburn>

## Covered applications

| Application | File | Installed to |
| --- | --- | --- |
| [Alacritty](https://alacritty.org) (>= 0.13) | `zenburn.toml` | `~/.config/alacritty/themes/zenburn.toml` |
| [Zellij](https://zellij.dev) (>= 0.41) | `zenburn.kdl` | `~/.config/zellij/themes/zenburn.kdl` |
| [Helix](https://helix-editor.com) | `helix_zenburn.toml` | `~/.config/helix/themes/zenburnt.toml` |
| Helix, transparent background (inherits `zenburnt`) | `helix_zenburn_transparent.toml` | `~/.config/helix/themes/zenburnt_transparent.toml` |
| [elio](https://github.com/elio-rs/elio) | `elio_zenburn.toml` | `~/.config/elio/theme.toml` |
| Kiro CLI | `kiro_cli_zenburn.json` | `~/.kiro/themes/zenburn.json` |

## Install

Requires [Nushell](https://www.nushell.sh).

```sh
nu install.nu
```

The script copies each file to the location above and creates missing
folders. An existing elio `theme.toml` that differs is saved as
`theme.toml.bak` first.

Then select the theme in each application, for example `theme "zenburn"` in
the Zellij config, `theme = "zenburnt"` in Helix, and an `import` of the
theme file in Alacritty.

## License

[MIT](LICENSE)
