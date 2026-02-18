# vimwiki-checkbox-states

Five-state GTD checkbox system for [vimwiki](https://github.com/vimwiki/vimwiki), with color highlighting for each state.

## States

| Symbol | Meaning     | How to reach                  |
|--------|-------------|-------------------------------|
| `[ ]`  | Todo        | start state / cycle back      |
| `[/]`  | In progress | `<C-Space>` ×1                |
| `[>]`  | Deferred    | `<C-Space>` ×2                |
| `[X]`  | Done        | `<C-Space>` ×3                |
| `[-]`  | Cancelled   | `glx` (separate toggle)       |

- `<C-Space>` cycles through the four active states
- `glx` toggles the cancelled state independently (excluded from parent completion math)
- Parent list items show aggregate completion percentage based on children

## Requirements

- Vim 8+ or Neovim
- [vimwiki](https://github.com/vimwiki/vimwiki) plugin

## Installation

### 1. Add to `~/.vimrc`

Inside your vimwiki config block (after `g:vimwiki_list`):

```vim
let g:vimwiki_listsyms = ' />X'
let g:vimwiki_listsym_rejected = '-'
```

See [`vimrc.snippet`](vimrc.snippet) for the exact lines to copy.

### 2. Copy the syntax file

```bash
mkdir -p ~/.vim/after/syntax/
cp after/syntax/vimwiki.vim ~/.vim/after/syntax/vimwiki.vim
```

If you already have a `~/.vim/after/syntax/vimwiki.vim`, append the contents instead.

## Colors

| State       | Color  | Hex       |
|-------------|--------|-----------|
| `[/]` in progress | yellow | `#e5c07b` |
| `[>]` deferred    | blue   | `#61afef` |
| `[X]` done        | dimmed | (vimwiki default) |
| `[-]` cancelled   | dimmed | (vimwiki default) |

Colors are set via `guifg` (GUI/true-color) and `ctermfg` (terminal 256-color) so they work in both environments.

## How it works

- `g:vimwiki_listsyms` is a string where the first character = 0% complete and the last = 100%. `<C-Space>` cycles through each character in order.
- `g:vimwiki_listsym_rejected` is a separate character toggled by `glx` and excluded from parent completion percentages — useful for cancelled tasks that shouldn't drag down a project's progress.
- `after/syntax/vimwiki.vim` runs after vimwiki's own syntax file, adding highlight rules for `[/]` and `[>]` without overriding vimwiki's built-in dimming of `[X]` and `[-]`.

## License

MIT © [patmcwelch](https://github.com/patmcwelch)
