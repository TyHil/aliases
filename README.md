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

1. ...
