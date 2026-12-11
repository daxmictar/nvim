(local cmd (require :command))

(fn pre-install [pkg hook]
  (cmd.create/autocmd :PackChanged {:callback hook}))

(fn post-install [pkg hook])

{: pre-install : post-install}
