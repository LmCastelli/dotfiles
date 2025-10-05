
# Computer => Dotfiles

# zsh
cp ~/.zshrc ./.zshrc

# psql colors
cp ~/.psqlrc ./.psqlrc

# git
cp ~/.gitconfig ./.gitconfig
cp ~/.gitignore ./.gitignore

# brew formulae and casks
brew bundle dump --force --no-vscode --describe --file=./Brewfile.txt
