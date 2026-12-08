# Aliases

Personal terminal aliases for development.

## Setup

### Windows

1. Run `Test-Path -Path $PROFILE.CurrentUserAllHosts` to test if you have a profile set up. If it returns `False`, run `New-Item -ItemType File -Path $PROFILE.CurrentUserAllHosts -Force` to create one.

1. Run `cd (Split-Path $PROFILE.CurrentUserAllHosts)` to move to the path of your profile.

1. Clone the repo with `git clone https://github.com/TyHil/aliases.git`.

1. Add `. "$PSScriptRoot\aliases\aliases.ps1"` to your `Profile.ps1` file.

1. Run `. $PROFILE.CurrentUserAllHosts` to load its commands and `aliases:test` to test it's working.

### MacOS and Linux

1. Run `ls -la ~/.zshrc ~/.bashrc` to test if you have a config set up. If it fails, run `touch ~/.zshrc` or `touch ~/.bashrc`.

1. Run `cd ~` to move to your home directory.

1. Clone the repo with `git clone https://github.com/TyHil/aliases.git`.

1. Add `source ~/aliases/aliases.sh` to your `~/.zshrc`, `~/.bashrc`, or `~/.bash_aliases` file.

1. Run `source ~/.zshrc` or `source ~/.bashrc` to load its commands and `aliases:test` to test it's working.

## Updating

1. Run `aliases:update` then restart or re-source your terminal.
