# OpenCode Setup Complete!

Plugin installed: `sudo-tee/opencode.nvim` (full Neovim frontend)

## Keybinds

**Custom Global Keybinds:**
- `<leader>0` - Toggle Opencode panel
- `<leader>s` - Select/switch session
- `<leader>n` - Create new session (opens input)
- `<leader>a` - Quick chat with current selection/line (works in normal and visual mode)

**Internal Window Keybinds (default preserved):**

Input Window:
- `Enter` - Submit prompt
- `Esc` - Close Opencode
- `Tab` - Toggle between input/output panes
- `@` - Mention files from your project
- `/` - Show available commands
- `~` - File picker
- `C-c` - Cancel running request

Output Window:
- `]]` - Next message
- `[[` - Previous message
- `i` - Focus input window
- `Esc` - Close Opencode

Permission Prompts:
- `a` - Accept once
- `A` - Accept all
- `d` - Deny

## Usage

1. Open nvim in your project
2. Press `<leader>0` to open Opencode panel (appears on right side)
3. Type your prompt in the input window
4. Press `Enter` to submit
5. Agent responds and makes changes automatically
6. See changes reflected in your editor

## Tips

- Select text before opening Opencode to include it in context
- Type `@` in input to mention files from your project
- Type `/` in input to see available commands
- Press `<Tab>` to toggle between input/output panes
- Use `<leader>a` for quick questions about selected code

## Notes

- Default global keymaps have been disabled in favor of custom keymaps
- Internal window keymaps (above) remain as defaults for ease of use
- Use `:Opencode` command to see all available commands
