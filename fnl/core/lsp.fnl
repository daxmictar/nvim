(local lsp (require :lib.lsp))

(local servers [:clangd
				:cssls
				:fennel_ls
				:gopls
				:lua_ls
				:mojo
				:nil_ls
				:nushell
				:rust_analyzer
				:taplo
				:tinymist
				:ty
				:vimdoc_ls
				:zls])

;; enable all defined servers
(lsp.enable servers)

(fn callback [event]
  (let [client (vim.lsp.get_client_by_id event.data.client_id)]
	(when (and client (client:supports_method :textDocument/inlayHint))
	  (vim.keymap.set :n :<leader>th (fn []
									   (vim.lsp.inlay_hint.enable (not (vim.lsp.inlay_hint.is_enabled {:bufnr event.buf}))))
					  {:desc "[T]oggle Inlay [H]ints"}))
	(when (vim.g.have_nerd_font)
	  (let [signs {:ERROR "" :WARN "" :INFO "" :HINT "" }]
		(let [diagnostics {}]
		  (collect [ty icon (pairs signs)]
			(let [diagnostic (. vim.diagnostics.severity ty)]
			  (tset diagnostics diagnostic icon)
		  (vim.diagnostic.config {:signs {:text diagnostics}}))))))))

(fn setup [_self]
  (let [cmd (require :lib.command)]
	(-> (cmd.autogrp/create :lsp :clear)
		(: :on :LspAttach :lsp callback))))

{: setup}

