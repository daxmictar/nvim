(lambda map [modes lhs rhs ?opts]
  "Create a new keybinding for `lhs`."
 (vim.keymap.set modes lhs rhs ?opts))

(lambda group [lhs name ?buffer]
  "Create a new keybinding group with `whichkey`"
  (let [wk (require :which-key)]
	(wk.add {1 lhs :group name :buffer ?buffer})))

{: map : group}
