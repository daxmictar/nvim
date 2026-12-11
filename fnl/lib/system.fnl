(local string (require :lib-string))

(lambda hostname []
  "Returns the full hostname of the system."
  (vim.fn.hostname))

(lambda hostname-prefix []
  "Returns the first component of the system's hostname"
  (string.prefix (hostname) "."))
