# Shell completion

Follow the instructions for your shell to enable tab completion.
After upgrading Moon, regenerate the script to pick up new commands
and options.

## Bash

With `bash-completion` enabled, save the script in your user
completions directory.

```shell
mkdir -p ~/.local/share/bash-completion/completions
moon shell-completion --shell bash > ~/.local/share/bash-completion/completions/moon
```

This installs the completion script. You may have to log out and
log back in to your shell session for the changes to take effect.

### Bash (macOS/Homebrew)

Homebrew stores bash completion files within the Homebrew directory.
With the `bash-completion` brew formula installed, run the command:

```shell
mkdir -p "$(brew --prefix)/etc/bash_completion.d"
moon shell-completion --shell bash > "$(brew --prefix)/etc/bash_completion.d/moon.bash-completion"
```

## Fish

Fish completion files are commonly stored in
`$HOME/.config/fish/completions`. Run the command:

```shell
mkdir -p ~/.config/fish/completions
moon shell-completion --shell fish > ~/.config/fish/completions/moon.fish
```

This installs the completion script. You may have to log out and
log back in to your shell session for the changes to take effect.

## Elvish

Append the script to the shared `completers` module. Use `>>` to
preserve completions for other commands.

```shell
mkdir -p ~/.config/elvish/lib
moon shell-completion --shell elvish >> ~/.config/elvish/lib/completers.elv
```

Add the following line to `~/.config/elvish/rc.elv` to load the module.

```text
use completers
```

## Zsh

ZSH completions are commonly stored in any directory listed in
your `$fpath` variable. To use these completions, you must either
add the generated script to one of those directories, or add your
own to this list.

Adding a custom directory is often the safest bet if you are
unsure of which directory to use. First create the directory; for
this example we'll create a hidden directory inside our `$HOME`
directory:

```shell
mkdir -p ~/.zfunc
```

Then add the following lines to your `.zshrc` just before
`compinit`:

```shell
fpath+=~/.zfunc
```

Now you can install the completions script using the following
command:

```shell
moon shell-completion --shell zsh > ~/.zfunc/_moon
```

To enable completion, start a new Zsh session or run:

```shell
. ~/.zshrc
```

## PowerShell

In PowerShell 5.0 or later, create your profile if needed and save
the completion script in a separate file next to it. The script's
`using namespace` statements must come before other statements.

```powershell
if (-not (Test-Path -LiteralPath $PROFILE)) {
    New-Item -ItemType File -Path $PROFILE -Force | Out-Null
}
moon shell-completion --shell powershell |
    Set-Content -LiteralPath "${PROFILE}.moon.ps1" -Encoding UTF8
```

Add the following line to the file at `$PROFILE` once, including
the leading dot and space.

```powershell
. "${PROFILE}.moon.ps1"
```

Restart PowerShell to enable completion. To update the script,
rerun the `moon shell-completion` pipeline above.

## Custom locations

If you save the script elsewhere, configure your shell to load it from
that location. See your shell's documentation for instructions.

Adapted from the `rustup completions` command.
