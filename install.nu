#!/usr/bin/env nu

# Install the Zenburn theme files for each tool into its config directory.
# Existing elio theme.toml is backed up to theme.toml.bak when it differs.

def install-file [src: string, dest: string] {
  let dest = ($dest | path expand)
  mkdir ($dest | path dirname)
  cp -f $src $dest
  print $"installed ($src) -> ($dest)"
}

def main [] {
  cd ($env.FILE_PWD)

  install-file zenburn.toml ~/.config/alacritty/themes/zenburn.toml
  install-file zenburn.kdl ~/.config/zellij/themes/zenburn.kdl
  install-file helix_zenburn.toml ~/.config/helix/themes/zenburnt.toml
  install-file helix_zenburn_transparent.toml ~/.config/helix/themes/zenburnt_transparent.toml
  install-file kiro_cli_zenburn.json ~/.kiro/themes/zenburn.json

  # elio reads a single theme.toml, so keep a backup of any different one.
  let elio = ("~/.config/elio/theme.toml" | path expand)
  if ($elio | path exists) and ((open --raw $elio) != (open --raw elio_zenburn.toml)) {
    cp -f $elio $"($elio).bak"
    print $"backed up ($elio) -> ($elio).bak"
  }
  install-file elio_zenburn.toml $elio
}
