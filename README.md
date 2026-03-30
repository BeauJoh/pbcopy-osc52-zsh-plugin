# pbcopy-osc52-zsh-plugin

A lightweight Zsh plugin that provides a `pbcopy` command for copying text to your **local clipboard over SSH/tmux** using OSC 52 escape sequences.

Works well for remote HPC environments, SSH sessions, and tmux workflows.

---

## ✨ Features

- Copy files or stdin to your local clipboard
- Works over SSH and nested tmux sessions
- Zero dependencies (requires `base64`)
- Tab completion identical to `ls`

---

## 🚀 Installation (Oh My Zsh)

Clone into your custom plugins directory:

```bash
git clone https://github.com/BeauJoh/pbcopy-osc52-zsh-plugin \
  ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/pbcopy-osc52-zsh-plugin
```

Add to your plugins list in `~/.zshrc`:

```zsh
plugins=(... pbcopy-osc52-zsh-plugin)
```

Reload your shell:

```bash
source ~/.zshrc
```

---

## 📦 Usage

### Copy a file

```bash
pbcopy file.txt
```

### Copy multiple files

```bash
pbcopy file1.txt file2.txt
```

### Pipe input

```bash
cat file.txt | pbcopy
```

### Copy command output

```bash
git diff | pbcopy
```

---

## ⚠️ Notes

- Uses OSC 52 escape sequences — support depends on your terminal.
- Large payloads may be truncated depending on terminal/tmux limits.
- Works best with terminals like:
  - iTerm2
  - kitty
  - WezTerm

---

## 🛠 Troubleshooting

### Clipboard not working in tmux

Add to your `.tmux.conf`:

```tmux
set -s set-clipboard on
```

Then restart tmux.

---

### Completion not working

Clear the zsh completion cache:

```bash
rm -f ~/.zcompdump*
exec zsh
```

---

## 🔧 Customization

If you already have a system `pbcopy` (e.g., macOS), rename the function:

```zsh
osc52copy() { ... }
compdef osc52copy=ls
```

---

## 📜 License

```text
MIT License

Copyright (c) 2026 Beau Johnston

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the “Software”), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED “AS IS”, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
```
