(lambda usercmd/create [event action]
  (let [api vim.api
		pack vim.pack]
	(api.nvim_create_user_command event 
										
										
										
										
										
										

(fn setup [_self]
  (-> (usercmd/create :PackUpdate (fn [info]
                                     (match (?. info.fargs)
                                       (where [args] (= args 0)) 
                                         (vim.pack.update {:force true})
                                       (where [args] (> args 0)) 
                                         (each [pkg args]
                                           pack.update [pkg] {:force true})))))))))
