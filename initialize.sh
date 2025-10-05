
# Initial setup script for new Mac

alias i='echo Installing'

i 'macOS fixes'
# this covers things like trackpad, menubar icons shown, finder views, etc
bash mac-os-fixes.sh

i 'Xcode'
# Install Xcode Command Line Tools
xcode-select --install &> /dev/null

# Wait until the installation is complete by checking for the existence of the SDK path
until [ -d "/Library/Developer/CommandLineTools" ]; do
   sleep 5
done

echo "Xcode Command Line Tools have been successfully installed."

i 'Homebrew and Bundle Apps'

/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
export PATH="/opt/homebrew/bin:$PATH" >> ~/.zshrc
source ~/.zshrc
# VS Code extensions managed via native sync, not in Brewfile
brew bundle install --file=./Brewfile.txt

i 'Cleaning up Homebrew'
brew cleanup

i 'Oh-My-Zsh'

/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

unalias i
