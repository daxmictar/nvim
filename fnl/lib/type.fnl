(fn is? [val t]
  "Check if the given `val` is of type `t`."
  (when (= (type val) t) true))

(fn fn? [val]
  "Check if `val` is of type `function`."
  is? val :function)

(fn str? [val]
  "Check if `val` is of type `string`."
  is? val :string)

(fn tbl? [val]
  "Check if `val` is of type `table`."
	is? val :table)

(fn file? [val]
  "Check if `val` is of type `file`."
  is? val :file)

(fn num? [val]
  "Check if `val` is of type `number`."
  is? val :number)

{: is? : fn? : str? : tbl? : file? : num?}
