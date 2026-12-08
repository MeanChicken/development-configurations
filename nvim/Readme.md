# Neovim Configuration

A personal Neovim configuration focused on development, code navigation, language server integration, testing, debugging and Git workflows.

## Language setup

### C#

Run the following commands inside Neovim:

```vim
:MasonInstall csharp-language-server tree-sitter-cli
:TSInstall c_sharp
```

## Plugins

| Plugin | Purpose |
| --- | --- |
| `barbar.nvim` | Buffer tabs and navigation |
| `nvim-web-devicons` | File type icons |
| `nvim-tree.lua` | File explorer |
| `plenary.nvim` | Shared Lua utilities |
| `fzf-lua` | Fuzzy file and content search |
| `nvim-autopairs` | Automatic bracket and quote pairing |
| `lualine.nvim` | Status line |
| `git-blame.nvim` | Inline Git blame information |
| `trouble.nvim` | Diagnostics, references and quickfix lists |
| `neotest-golang` | Go test adapter |
| `FixCursorHold.nvim` | CursorHold event handling |
| `nvim-nio` | Asynchronous Lua utilities |
| `neotest` | Test runner interface |
| `auto-session` | Session management |
| `vim-visual-multi` | Multiple cursors |
| `lspsaga.nvim` | Enhanced LSP interface and code actions |
| `mason.nvim` | Language server and development tool management |
| `render-markdown.nvim` | Markdown rendering inside Neovim |
| `nvim-dap` | Debug Adapter Protocol client |
| `nvim-dap-go` | Go debugging integration |
| `nvim-dap-ui` | Debugging interface |
| `nvim-dap-virtual-text` | Inline debugging values |
| `diffview.nvim` | Git diffs, history and merge views |
| `git-conflict.nvim` | Merge conflict resolution |
| `harpoon` | Quick navigation between marked files |

## Keybindings

The leader key is `\` (backslash). Unless otherwise specified, shortcuts are used in normal mode. Multi-key sequences are pressed sequentially.

### Files, buffers and panels

Source: `combinations.lua`

| Keybinding | Action |
| --- | --- |
| `Alt+s` | Save file |
| `Alt+e` / `Alt+y` | Scroll down / up |
| `Alt+h` / `Alt+l` | Previous / next buffer |
| `Alt+w` | Close buffer |
| `Alt+t` | Reveal current file in NvimTree |
| `Alt+n` or `Alt+1` | Toggle NvimTree |
| `Alt+[` | Toggle diagnostics panel |
| `Alt+]` | Close diagnostics panel |
| `\f` | Fuzzy-find files |
| `\g` | Search file contents |

### LSP and diagnostics

Sources: `lspconfig.lua`, `combinations.lua`

| Keybinding | Action |
| --- | --- |
| `Space+e` | Show diagnostic |
| `Space+q` | Open diagnostics/location list |
| `[d` / `]d` | Previous / next diagnostic |
| `gD` | Go to declaration |
| `gd` | Go to definition |
| `gi` | Go to implementation |
| `gr` | Find references |
| `K` | Hover documentation |
| `Ctrl+k` | Signature help |
| `Space+D` | Go to type definition |
| `Space+rn` | Rename symbol |
| `Space+ca` | Open code actions (lightbulb) |
| `Space+f` | Format |
| `Space+wa` / `Space+wr` | Add / remove workspace folder |
| `Space+wl` | List workspace folders |
| `gh` | Lspsaga finder |
| `\gi` | Lspsaga implementation |
| `\gc` | Incoming calls |
| `\gr` | Lspsaga references |
| `\,m` | Lspsaga code actions |
| `\bf` | Format |

**Code actions:** Move the cursor to the line with the lightbulb and press `Space`, `c`, `a`, or use `\,m` for the Lspsaga interface.

### Testing

Sources: `neotest.lua`, `combinations.lua`

| Keybinding | Action |
| --- | --- |
| `\mr` | Run test |
| `\mf` | Run current file's tests |
| `\mra` | Run tests for the working directory |
| `\ms` | Stop tests |
| `\mo` / `\mO` | Open test output |
| `\mi` | Toggle test summary |
| `\td` | Debug nearest test |

### Debugging

Sources: `dap.lua`, `combinations.lua`

| Keybinding | Action |
| --- | --- |
| `F9` | Toggle breakpoint |
| `Ctrl+Shift+F8` | Conditional breakpoint |
| `F5` / `Shift+F5` | Continue / stop |
| `F7` | Step into |
| `F8` | Step over |
| `Shift+F8` | Step out |
| `Shift+F9` | Debug Go test |
| `\dt` / `\dT` | Debug current / last Go test |
| `\ds` | Debug test by name |
| `\du` | Toggle debug UI |
| `\dr` | Open debug REPL |
| `\dR` | Rerun last debug session |
| `Alt+F8` or `\de` | Evaluate expression (normal or visual mode) |

### Completion

Source: `cmp.lua` — insert mode.

| Keybinding | Action |
| --- | --- |
| `Ctrl+b` / `Ctrl+f` | Scroll completion documentation |
| `Ctrl+Space` | Open completion |
| `Ctrl+e` | Cancel completion |
| `Enter` | Confirm completion |
| `Tab` / `Shift+Tab` | Next / previous completion choice |

### Harpoon

Source: `harpoon.lua`

| Keybinding | Action |
| --- | --- |
| `\a` | Add current file |
| `Ctrl+e` | Toggle Harpoon menu |
| `Ctrl+h` | Jump to entry 1 |
| `Ctrl+t` | Jump to entry 2 |
| `Ctrl+n` | Jump to entry 3 |
| `Ctrl+s` | Jump to entry 4 |
| `Ctrl+Shift+p` / `Ctrl+Shift+n` | Previous / next entry |

### Trouble

Source: `trouble.lua`

| Keybinding | Action |
| --- | --- |
| `\xx` | Toggle Trouble |
| `\xw` / `\xd` | Workspace / document diagnostics |
| `\xq` / `\xl` | Quickfix / location list |
| `gR` | Trouble references |

### Git conflicts

Source: `git-conflict.lua`

| Keybinding | Action |
| --- | --- |
| `[x` / `]x` | Previous / next conflict |
| `\co` | Choose ours |
| `\ct` | Choose theirs |
| `\cb` | Choose both |
| `\cn` | Choose none |
| `\cd` | Delete conflict block |
| `\cq` | List conflicts |
| `\cr` | Refresh highlights |

### Diffview

Source: `diffview.lua`

| Keybinding | Action |
| --- | --- |
| `\gd` | Open Diffview |
| `\gh` / `\gH` | Current-file / branch history |
| `\gc` | Close Diffview |
| `\gm` | Open merge view |

#### Inside Diffview

| Keybinding | Action |
| --- | --- |
| `j` / `k` | Navigate between files |
| `Enter` / `o` | Open diff |
| `s` | Stage / unstage file |
| `S` / `U` | Stage / unstage all |
| `X` | Restore |
| `R` | Refresh |
| `[x` / `]x` | Previous / next conflict |
| `Tab` / `Shift+Tab` | Navigate between files in the view |
| `g?` | Help |

#### Merge conflict resolution inside Diffview

| Keybinding | Action |
| --- | --- |
| `\co` | Choose ours |
| `\ct` | Choose theirs |
| `\cb` | Choose base |
| `\ca` | Choose all |
| `\cn` | Choose none |
| `\cO` / `\cT` | Choose ours / theirs for all conflicts in the file |
| `2do` / `3do` | Get changes from ours / theirs in a three-way diff |

## Compatibility and mapping notes

- Some mappings require an attached language server or an active plugin.
- macOS/Ghostty-specific `<Char-0x…>` alternatives for Alt bindings may not work in Windows terminals.
- `\cb` means **both** in Git Conflict but **base** in Diffview.
- `\gc` is listed for both Lspsaga incoming calls and closing Diffview. The effective mapping depends on scope and configuration load order.
- `Ctrl+e` is used for completion cancellation in insert mode and the Harpoon menu in normal mode.
- Plugins may provide additional built-in mappings not listed here.

To inspect the active mapping and its source:

```vim
:verbose nmap \gc
:verbose nmap <Space>ca
:verbose imap <C-e>
```
