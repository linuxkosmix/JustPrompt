# JustPrompt
Oh my Zsh theme. Just a prompt and nothing else.


## HOW TO INSTALL

First: Install Oh my Zsh:
```bash
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
```

Then:
```bash
mkdir -p "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes" && curl -fsSL https://raw.githubusercontent.com/linuxkosmix/JustPrompt/main/justprompt.zsh-theme -o "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/justprompt.zsh-theme"
```

And last:
```bash
nano ~/.zshrc
```
Change ZSH_THEME to `ZSH_THEME="justprompt"`

Apply changes by:
```bash
exec zsh
```


## HOW TO CUSTOMIZE JUSTPROMPT

JustPrompt can be customized directly in its theme file.

Open:

`~/.oh-my-zsh/custom/themes/justprompt.zsh-theme`

Find the `USER CONFIGURATION` section.

### Change your distribution name

```bash
JP_DISTRO="YourDistro"
```

### Change colors

```bash
JP_DISTRO_BG="green"
JP_DISTRO_FG="black"

JP_PATH_BG="blue"
JP_PATH_FG="white"

JP_GIT_BG="green"
JP_GIT_FG="black"

JP_PROMPT_FG="white"
```

Colors support named values and HEX (`#RRGGBB`)
on compatible terminals.

### Change symbols

```bash
JP_FOLDER_ICON=""
JP_GIT_ICON=""
JP_PROMPT_SYMBOL="❯"
```

Powerline and Nerd Font symbols require
a compatible font.

### Apply changes

Save the theme file and run:

```bash
exec zsh
```


