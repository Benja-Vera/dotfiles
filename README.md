# My personal configuration files

## Step by step setup

### Some essential tools

Install `rsync`, `curl` and `git` as basic tools for my work, as well as the `zathura` PDF viewer

```bash
sudo apt install rsync curl git zathura
```

GitHub authentication must be set up. This requires running

```bash
git config --global credential.helper cache
```

Then, one needs to create a Personal Access Token (PAT) to be used as a password in the first git operation. It should be stored afterwards and have the expiration date specified in the creation of the token. A similar method must be followed when cloning `LaTeX` repos coming from Overleaf via the provided git integration.

### Homebrew package manager

In order to install Homebrew, run the following command taken directly from [their website](brew.sh) (requires sudo access)

```
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

After this, one is prompted to run the post installation steps required to add the Homebrew folder to the PATH, this must be done in order for it to work properly. It also requires installing build tools:

```bash
sudo apt-get install build-essential
```

We can now install packages via Homebrew. It is the easiest way to install many things, such as the `tree-sitter` required for my `neovim` configuration:

```bash
brew install tree-sitter tree-sitter-cli
```

We can now install neovim:

```bash
brew install neovim
```

Neovim will not work properly without a clipboard manager, which depends on the windowing system. For `wayland` the solution would be

```bash
sudo apt install wl-copy
```

If only `X11` is available, install `xclip` instead.

The yazi file manager can also be installed along with all its dependencies (check against [the documentation](https://yazi-rs.github.io/docs/installation#homebrew)):

```bash
brew install yazi ffmpeg-full sevenzip jq poppler fd ripgrep fzf zoxide resvg imagemagick-full font-symbols-only-nerd-font
brew link ffmpeg-full imagemagick-full -f --overwrite
```

It is also very useful to use the provided shell wrapper, to be pasted on `.bashrc`:

```bash
function y() {
	local tmp cwd; tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd" || builtin true
	command rm -f -- "$tmp"
}
```

We may now clone the GitHub repo containing configs for `yazi` and `neovim` into the `.config` directory. To do so without interfering with the existing config directory, run this from home:

```bash
git clone https://github.com/Benja-Vera/dotfiles dotfiles-temp
cp -rn dotfiles-temp/. ~/.config/
```

In the current state, running `nvim` installs all required plugins and only fails then trying to install certain language servers, like `pyright`. This is because they require `node` and `npm` to be installed via the following:

```bash
sudo apt install nodejs npm
```

To make `neovim` the editor of choice for `yazi`, one needs to add the following line to the `.bashrc` file:

```bash
export EDITOR=nvim
```

### Julia

According to [the documentation](https://docs.julialang.org/en/v1/manual/installation/), the following command installs `julia` on Linux systems:

```bash
curl -fsSL https://install.julialang.org | sh
```

After installation, one needs to add the Julia general package registry. This can be done by installing a mock package or by instantiating some existing project. I'm sure there is a command for just adding the general registry, but I can't be bothered to look it up. However, from experience, the general registry must be added before installing the following amazing autoformatter for `julia`:

```
pkg> app add Runic
```

### Fonts

The following installs the `oh-my-posh` utility for easily installing fonts:

```bash
curl -s https://ohmyposh.dev/install.sh | bash -s
```

Then, just running `oh-my-posh font install meslo` will install what I currently use.


### TexLive compiler and Quarto cli

Follow the standard installation for the `texlive-full` metapackage:

```bash
sudo apt update
sudo apt install texlive-full
```

And finally, install the `quarto` utility as a `.deb` package from [its official webpage](https://quarto.org/docs/get-started/).

