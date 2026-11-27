-- Ghostty: ~/.config/ghostty/config
rex.bind("alt+cmd+right", "client.tab.next")
rex.bind("alt+cmd+left", "client.tab.previous")
rex.bind("shift+cmd+w", "pane.close")
rex.bind("shift+cmd+[", "pane.split", { direction = "up" })
rex.bind("shift+cmd+]", "pane.split", { direction = "right" })
rex.bind("shift+cmd+x", "pane.close")
rex.bind("cmd+j", "pane.focus", { direction = "down" })
rex.bind("cmd+k", "pane.focus", { direction = "up" })
rex.bind("cmd+l", "pane.focus", { direction = "right" })
rex.bind("shift+cmd+left", "pane.focus", { direction = "left" })
rex.bind("shift+cmd+down", "pane.focus", { direction = "down" })
rex.bind("shift+cmd+up", "pane.focus", { direction = "up" })
rex.bind("shift+cmd+right", "pane.focus", { direction = "right" })
rex.bind("shift+cmd+l", "com.superlogical.terminal.clear")

rex.action{
  name  = "scratch",
  title = "Open Scratch Window",
  run   = function(ctx, args)
    rex.session.new_window{
      layout = rex.layout.block{
        flavor  = "com.superlogical.terminal.shell",
        options = { cwd = os.getenv("HOME") .. "/dev/scratch" },
      },
    }
  end,
}

rex.bind("shift+cmd+n", "scratch")

rex.action{
  name  = "focus_mode",
  title = "Focus Mode",
  run   = function(ctx, args)
    rex.client.queue("pane.zoom")
    rex.client.queue("client.sidebar.toggle")
  end,
}

rex.bind("shift+cmd+f", "focus_mode")
