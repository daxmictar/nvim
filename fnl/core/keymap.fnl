(local map vim.keymap.set)

;; word wrapping
(map :n :k "v:count == 0 ? 'gk' : 'k'" {:expr true :silent true})
(map :n :j "v:count == 0 ? 'gj' : 'j'" {:expr true :silent true})

;; convenience aliases
(map :n :<leader>so ":update<CR> source<CR>" {:desc "[so]urce the current file buffer."})
(map :n :<leader>w ":write<CR>" {:desc "[w]rite to the current buffer"})
(map :n :<Esc> "<cmd>nohlsearch<CR>" {:desc "Cancel the current highlight group."})
(map :t :<Esc><Esc> "<C-\\><C-n>" {:desc "Exit terminal mode."})
(map :n :<C-u> "<Nop>")

(local buf vim.lsp.buf)

(map :n "<leader>f" buf.format {:desc "[f]ormat the current buffer."})
(map :n :<leader>rn buf.rename {:desc "[R]e[n]ame the variable under the cursor."})
(map [:n :x] :<leader>ca buf.code_action {:desc "Select a [c]ode [a]ction from the diagnostic under the cursor."})
(map :n :gD buf.declaration {:desc "[g]o to the [D]eclaration of the symbol under the cursor."})

(local diagnostic vim.diagnostic)

(map :n :<leader>d diagnostic.open_float {:desc "Open the [d]iagnostic message underneath cursor."})
(map :n :<leader>q diagnostic.setloclist {:desc "Open the diagnostic list buffer underneath the current buffer."})
(map :n "]d" (fn [] (diagnostic.jump {:count -1 :float true})) {:desc "Go to the next diagnostic message."} )
(map :n "[d" (fn [] (diagnostic.jump {:count 1 :float true})) {:desc "Go to the previous diagnostic message."} )

;; Conjure keymappings
(set vim.g.conjure#mapping#doc_word false)
(set vim.g.conjure#filetypes [:clojure :fennel :scheme :list :janet])

(local cmd vim.cmd)

(map :n :<A-e> (fn [] (cmd :ConjureEvalCurrentForm)) {:desc "[Conjure] Evaluate the current form under the cursor."})
(map :n :<A-r> (fn [] (cmd :ConjureEvalRootForm)) {:desc "[Conjure] Evaluate the root form under the cursor."})
(map :n :<A-c> (fn [] (cmd :ConjureEvalCommentCurrentForm)) {:desc "[Conjure] Evaluate the current form and place the result as a comment under the cursor."})
(map :n :<A-b> (fn [] (cmd :ConjureEvalBuf)) {:desc "[Conjure] Evaluate the current buffer from memory."})
(map :n :<A-v> (fn [] (cmd :ConjureEvalVisual)) {:desc "[Conjure] Evaluate the visual selection."})
(map :n :<A-v> (fn [] (cmd :ConjureEvalFile)) {:desc "[Conjure] Evaluate the file from disk."})


