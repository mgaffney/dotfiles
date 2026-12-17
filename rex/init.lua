rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })
rex.bind("ctrl+a>r", "client.config.reload")
rex.bind("ctrl+a>c", "client.tab.new")
rex.bind("ctrl+a>v", "pane.split", { direction = "right" })
rex.bind("ctrl+a>s", "pane.split", { direction = "down" })
rex.bind("ctrl+a>z", "pane.zoom")
rex.bind("ctrl+a>shift+,", "pane.resize", { amount = 5, direction = "left" })
rex.bind("ctrl+a>shift+.", "pane.resize", { amount = 5, direction = "right" })
rex.bind("ctrl+a>shift+=", "pane.resize", { amount = 5, direction = "up" })
rex.bind("ctrl+a>-", "pane.resize", { amount = 5, direction = "down" })
rex.bind("ctrl+a>=", "pane.balance")
rex.bind("ctrl+a>shift+\\", "pane.balance")

rex.bind("ctrl+-", "pane.send_key", { key = "ctrl+shift+-" })
rex.bind("ctrl+2", "pane.send_key", { key = "ctrl+space" })
rex.bind("ctrl+3", "pane.send_key", { key = "esc" })
rex.bind("ctrl+4", "pane.send_key", { key = "ctrl+\\" })
rex.bind("ctrl+5", "pane.send_key", { key = "ctrl+]" })
rex.bind("ctrl+6", "pane.send_key", { key = "ctrl+shift+6" })
rex.bind("ctrl+7", "pane.send_key", { key = "ctrl+shift+-" })
rex.bind("ctrl+8", "pane.send_key", { key = "backspace" })


rex.bind("ctrl+a>shift+4", "session.rename")
rex.bind("ctrl+a>,", "client.tab.rename")

-- tmux: matching bindings are already present above.

-- Ghostty: no key bindings to migrate.
--
package.path = os.getenv("HOME")
  .. "/.local/share/nvim/lazy/vim-rex-navigator/rex/?.lua;"
  .. package.path

require("vim-rex-navigator").setup {
  focus_left   = "ctrl+h",
  focus_down   = "ctrl+j",
  focus_up     = "ctrl+k",
  focus_right  = "ctrl+l",

  move_left    = "ctrl+shift+h",
  move_down    = "ctrl+shift+j",
  move_up      = "ctrl+shift+k",
  move_right   = "ctrl+shift+l",

  resize_left  = "ctrl+alt+h",
  resize_down  = "ctrl+alt+j",
  resize_up    = "ctrl+alt+k",
  resize_right = "ctrl+alt+l",

  close        = "alt+w",
}
