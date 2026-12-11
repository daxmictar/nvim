(local languages {:css
	              :cuda
				  :dockerfile
				  :fennel
				  :git_config
				  :gitignore
				  :gomod
				  :gosum
				  :gosum
				  :gowork
				  :haskell
				  :bash
				  :c
				  :cmake
				  :cpp
				  :go
				  :javascript
				  :markdown
				  :nix
				  :nu
				  :python
				  :rust
				  :typescript
				  :zig})

(fn setup [_self]
  (let [ts vim.treesitter
		cmd (require :lib.command)]
  (each [_ lang (pairs languages)]
    (when (ts.add lang)
	  (-> (cmd.autogrp/create lang :noclear)
		  (: :on :FileType lang (fn [event] (ts.start event.buf lang))))))))

{: setup}
