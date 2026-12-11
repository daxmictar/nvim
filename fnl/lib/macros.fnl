;; fennel-ls: macro-file
;; [nfnl-macro]

(fn load! [mod ?opts]
  "Loads the given module by invoking its `setup` method."
  (assert-compile (= (type mod) :string) "Bad call to load!")
  `(: (require ,mod) :setup ,?opts))

(fn set! [key ?value]
  "Sets a global option where
  - if ?value is not nil then `key` is assigned to `?value`;
  - if `key` begins with `:no` then the corresponding key is set to `false`;
  - otherwise `key` is set to `true`."
  (assert-compile (not= key nil) "Provided key is nil.")
  (local prefix?# (fn [s p]
					(= (string.sub s 1 (length p)) p)))
  (case [key ?value]
	[key value] `(tset vim.opt ,key ,value)
	(where [key] (prefix?# key :no)) `(tset vim.opt ,(string.sub key 3) false)
	[key] `(tset vim.opt ,key true)))

(fn extension! [file-type extension]
  "Associates the file type `file-type` with the given `extension`."
  `(vim.filetype.add {:extension {,extension ,file-type}}))

(fn toggle [name]
  "Switches a boolean value to its negation."
  `(set ,name (not ,name)))

{: load! : set! : extension! : toggle}
