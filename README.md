# My VIM configuration

## Prerequisites

- Vim >= 9.0
- curl
- bash
- ripgrep (optional)

## Get started

1. Install Vim
2. Download `.vimrc` from this project
3. Copy it in `$HOME/.vimrc` or `%HOME%\\_vimrc` for Windows
4. Run `vim` and then `:PlugInstall`
5. Restart Vim and you are good to go !

## Development

For development, the procedure is a bit different because we want the project 
to live in its own folder but `.vimrc` has to be in `$HOME`.

The solution is to make a symlink from `$HOME/.vimrc` to the "real" `.vimrc`.

1. Install Vim
2. Clone this project
3. Go to the HOME directory (`cd $HOME` / `cd %HOME%` / `cd $env:HOME`)
4. Make a symlink with `ln -s .vimrc <PATH_TO_PROJECT>/.vimrc` or `mklink _vimrc <PATH_TO_PROJECT>/.vimrc` for Windows
5. Run `vim` and then `:PlugInstall`
6. Restart Vim and you are good to go !

