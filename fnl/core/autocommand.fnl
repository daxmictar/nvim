(fn setup [_self]
  (let [cmd (require :lib.command)
		buf (require :lib.buffer)]
	;; terminal autocmds
	(-> (cmd.autogrp/create :terminal :clear)
		(: :on :TermOpen :* "setlocal nonumber"))
	(-> (cmd.autogrp/create :terminal :noclear)
		(: :on :TermOpen :* (vim.opt_local.shell :nu)))
	;; markdown related autocmds
	(-> (cmd.autogrp/create :markdown :clear)
		(: :on :FileType :markdown "setlocal linebreak"))
	;; highlighting on yanking text
	(-> (cmd.autogrp/create :highlight :clear)
		(: :on :TextYankPost :highlight (vim.hl.hl_op)))
	;; buffer related autocommands
	(-> (cmd.autogrp/create :reload :clear)
		(: :on [:FocusGained :BufEnter :CursorHold :CursorHoldI] :* (buf.reload/now)))
	(-> (cmd.autogrp/create :reload-notify :clear)
		(: :on :FileChangedShellPost "*" (buf.reload/notify)))))

{: setup}
