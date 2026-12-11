(fn enable [servers]
  "Enable all given lsp servers."
  (vim.lsp.enable servers))

(fn method? [client method]
  "Check if the given `method` is supported by the current LSP `client`."
  (and client (client:supports_method method)))

(fn get-client [id]
  "Get an LSP client table by its `id`."
  (vim.lsp.get_client_by_id id))

(fn get-id [event]
  "Get an LSP client through a callback `event`."
  (?. event.data.client_id))

(fn set-workspace [event]
  "Assign the workspace to the root of the client on the given `event`."
  (let [client (get-id event)]
	(when (client.root_dir)
	  (vim.cmd.bcd client.root_dir))))

{: enable : method? : get-client : get-id : set-workspace}
