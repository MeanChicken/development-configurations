barbar.nvim
nvim-web-devicons
nvim-tree.lua
plenary.nvim
fzf-lua
nvim-autopairs
lualine.nvim
git-blame.nvim
trouble.nvim
neotest-golang
FixCursorHold.nvim
nvim-nio
neotest
auto-session
vim-visual-multi
lspsaga.nvim
mason.nvim
render-markdown.nvim
nvim-dap
nvim-dap-go
nvim-dap-ui
nvim-dap-virtual-text
diffview.nvim
git-conflict.nvim
harpoon

```
:MasonInstall csharp-language-server tree-sitter-cli
:TSInstall c_sharp
```



Here are the custom keymaps defined in your config. Plugins may also provide additional built-in mappings. Your leader key is the default backslash (\), since the config doesn’t set a different one.

Files, buffers, and panels
From combinations.lua:

Alt+s — save
Alt+e / Alt+y — scroll down / up
Alt+h / Alt+l — previous / next buffer
Alt+w — close buffer
Alt+t — reveal current file in NvimTree
Alt+n or Alt+1 — toggle NvimTree
Alt+[ — toggle diagnostics panel; Alt+] — close it
\f — fuzzy-find files; \g — search file contents
The config also defines macOS/Ghostty-specific <Char-0x…> equivalents for several Alt bindings; those may not work in your Windows terminal.

LSP and diagnostics
From lspconfig.lua and combinations.lua:

Space+e — show diagnostic; Space+q — diagnostics/location list
[d / ]d — previous / next diagnostic
gD — declaration; gd — definition; gi — implementation; gr — references
K — hover documentation; Ctrl+k — signature help
Space+D — type definition; Space+rn — rename; Space+ca — code action
Space+f — format; Space+wa / Space+wr — add / remove workspace folder; Space+wl — list workspace folders
gh — Lspsaga finder; \gi — implementation; \gc — incoming calls; \gr — references; \,m — code action; \bf — format
Tests and debugging
From neotest.lua, combinations.lua, and dap.lua:

\mr — run test; \mf — run current file’s tests; \mra — run tests for the working directory
\ms — stop tests; \mo / \mO — open test output; \mi — toggle test summary; \td — debug nearest test
F9 — toggle breakpoint; Ctrl+Shift+F8 — conditional breakpoint
F5 / Shift+F5 — continue / stop; F7 / F8 / Shift+F8 — step into / over / out
Shift+F9 — debug Go test; \dt / \dT — debug current / last Go test; \ds — debug a test by name
\du — toggle debug UI; \dr — open debug REPL; \dR — rerun last debug session
Alt+F8 or \de — evaluate expression (normal or visual mode)
Completion and Harpoon
From cmp.lua and harpoon.lua:

In insert mode: Ctrl+b / Ctrl+f — scroll completion docs; Ctrl+Space — open completion; Ctrl+e — cancel; Enter — confirm; Tab / Shift+Tab — move through completion choices.
\a — add current file to Harpoon; Ctrl+e — toggle Harpoon menu; Ctrl+h, Ctrl+t, Ctrl+n, Ctrl+s — jump to entries 1–4; Ctrl+Shift+p / Ctrl+Shift+n — previous / next entry.
Trouble and Git conflicts
From trouble.lua, git-conflict.lua, and diffview.lua:

\xx — toggle Trouble; \xw / \xd — workspace / document diagnostics; \xq / \xl — quickfix / location list; gR — Trouble references
[x / ]x — previous / next conflict
\co / \ct / \cb / \cn — choose ours / theirs / both / none; \cd — delete conflict block; \cq — list conflicts; \cr — refresh highlights
\gd — open Diffview; \gh / \gH — current-file / branch history; \gc — close Diffview; \gm — open merge view
Inside Diffview: j / k — move between files; Enter / o — open diff; s — stage/unstage; S / U — stage all / unstage all; X — restore; R — refresh; [x / ]x — previous / next conflict; g? — help. Tab / Shift+Tab move between files in the view.
Diffview conflict choices: \co / \ct / \cb / \ca / \cn — ours / theirs / base / all / none; \cO / \cT — choose ours / theirs for all conflicts in the file. 2do / 3do get changes from ours / theirs in a 3-way diff.
Some mappings only become available when the related plugin is installed or an LSP is attached. Also, \cb means “both” in the Git-conflict plugin but “base” inside Diffview.

