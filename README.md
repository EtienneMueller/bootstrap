# Bootstrap

This repo is for me personally to speed up setting up my Mac after resetting it.

## Steps

### 1. Run the bootstrap script from the terminal:

```zsh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/EtienneMueller/bootstrap/main/bootstrap.sh)"
```

This will install:
- Set up Touch ID for `sudo`
- Install Xcode Command Line Tools
- Install Homebrew and following tools:
  - firefox, obsidian, git, gh, stow, proton pass cli
- Authenticate GitHub
- Clone (private) dotfiles repo to `~/Developer`
- Download pCloud installer and install

### 2. Log in to accounts

Log in to:
- Firefox + PW manager
- sync pCloud Documents folder

### 3. Run install script from private repository

Do everything else, like:
- Create symlinks
- Download all other casks via homebrew
- Edit Mac OS settings
