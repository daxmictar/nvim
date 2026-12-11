(local auto-reload-events [:FocusGained :BufEnter :CursorHold :CursorHoldI])

(fn reload/now []
  "Automatically reloads a buffer."
  (when (not= vim.fn.mode :c)
    (vim.cmd :checktime)))

(fn reload/notify []
  "Notifies the user that the current buffer has been reloaded."
  (vim.notify "File changed on disk. Buffer reloaded."))

{: reload/now : reload/notify}
