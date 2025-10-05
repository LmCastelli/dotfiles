# Moderately modified but mostly stolen from https://github.com/andrejewski/dotfiles.git

# Dotfiles

These are my configuration files for `zsh` and `git`.
They include aliases, custom functions, and more aliases.

## Note, I run the initialize script first as it installs git and zsh via brew, which I prefer

The `initialize.sh` script downloads the baseline software and apps
that I use. This is for fresh macOS devices. It is based on using Homebrew bundles to load all your software. If you use VS Code's default sync tool to keep your extensions up to date, then make sure you add the '--no-vscode' flag to your `brew bundle` commands.

If you want to outright use my files without cherry-picking snippets,
clone this repo and run `zsh restore.sh` in the terminal. That command will write my
configs to the right places for your MacOS user, overriding anything that already exists.

## Fresh computers

Here are the steps (macOS):

1. Download `dotfiles`:

   ```sh
   cd && mkdir -p Projects
   cd Projects
   download `dotfiles` repo as a zip file and extract into ~/Projects/dotfiles
   cd dotfiles
   zsh initialize.sh
   zsh restore.sh
   ```

## Back up your settings

Make new branch before backing up current Mac settings to the repo file versions #bestPractices

    ```sh
    cd ~/Projects/dotfiles/
    git checkout -b updatedDotfiles
    zsh backup.sh
    ```

### Optionals

1. Get Fira Code or your preferred font:
   - [Download fonts](https://github.com/tonsky/FiraCode)
   - `Open Font Book` and add all fonts from download.
   - Choose `Resolve automatically`

# VS Code Settings via Sync

    - installed via `brew` in the initialize script
    - login to `Sync`` to retrieve your settings and extensions from the cloud.
