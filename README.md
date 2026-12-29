Terminal & Dotfiles Backup Guide
Bare Git repository workflow with Homebrew Brewfile and custom Oh My Zsh setup
This guide backs up your complete WSL/Linux terminal environment—Zsh, Starship, Fastfetch, Git config,
custom Oh My Zsh files, and Homebrew formulae—using a bare Git repository with no symlinks or
nested Git conflicts.
1. Initialize the Bare Git Repo (One-Time Setup)
git init --bare "$HOME/.dotfiles"
alias dotfiles='/usr/bin/git --git-dir="$HOME/.dotfiles/" --work-tree="$HOME"'
dotfiles config --local status.showUntrackedFiles no
echo 'alias dotfiles="/usr/bin/git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME"' >>
~/.zshrc
2. Track Your Terminal Configs
Stage only your configuration files and custom Oh My Zsh directory:
# Shell & Git
dotfiles add ~/.zshrc ~/.bashrc ~/.bash_logout ~/.profile ~/.gitconfig
# Prompt & System Info
dotfiles add ~/.config/starship.toml
dotfiles add ~/.config/fastfetch/
# Custom Oh My Zsh files only (skip upstream plugins, cache, and themes)
dotfiles add ~/.oh-my-zsh/custom/
3. Back Up Homebrew Packages (Brewfile)
Export your installed Homebrew formulae ( fastfetch , fzf , ncurses , starship , tree , yyjson ) to a
reusable Brewfile :
brew bundle dump --file=~/Brewfile --force
dotfiles add ~/Brewfile
4. Commit and Push to Remote
dotfiles status
dotfiles commit -m "Backup terminal configs and Brewfile"
dotfiles branch -M main
dotfiles remote add origin git@github.com:<your-username>/dotfiles.git
dotfiles push -u origin main
Terminal & Dotfiles Backup Guide Page 1 of 2
5. Restore on a New Machine / Fresh WSL
git clone --bare https://github.com/<your-username>/dotfiles.git "$HOME/.dotfiles"
alias dotfiles='/usr/bin/git --git-dir="$HOME/.dotfiles/" --work-tree="$HOME"'
dotfiles checkout
dotfiles config --local status.showUntrackedFiles no
brew bundle --file=~/Brewfile
Tip: If dotfiles checkout reports a conflict with a default .zshrc , back it up or remove it ( rm ~/.zshrc )
and run dotfiles checkout again.
6. What to Track vs. What to Skip
Category Paths Reason
Track
~/.zshrc , ~/.bashrc , ~/.bash_logout ,
~/.profile , ~/.gitconfig
Core shell initialization, aliases, and
Git settings
Track
~/.config/starship.toml ,
~/.config/fastfetch/
Prompt theme, icons, Fastfetch
modules, and logo art
Track ~/.oh-my-zsh/custom/ , ~/Brewfile
User overrides and reproducible
Homebrew package list
Skip
~/.oh-my-zsh/ (root), cache/ , log/ , plugins/ ,
themes/
Upstream Git repo; reinstall via Oh
My Zsh installer
Skip
.zsh_history , .bash_history , .zcompdump ,
.viminfo , *.bak
Local state, command history, and
temporary backups
Skip
.cache/ , .vscode-server/ , .copilot/ ,
.dotnet/ , projects/
App caches, IDE servers, and
separate codebases
7. Useful Tree & Dotfile Aliases
alias t='tree -C -L 2 -I ".git|node_modules"'
alias ta='tree -a -C -L 2 -I ".git|node_modules"'
alias td='tree -d -L 2 -I ".git|node_modules"'
alias tdot="find . -name '.*' ! -name '.' ! -name '..' | sort"
Terminal & Dotfiles Backup Guide Page 2 of 2
