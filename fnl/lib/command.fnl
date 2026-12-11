(local Group {})
(set Group.__index Group)

(lambda autocmd/create [event pattern action ?opts]
  "Creates an autocommand for the given `event`"
  (let [cmd vim.nvim_create_autocmd]
	(cmd event
		 {: pattern
		  :group (?. ?opts :group)
		  :once (?. ?opts :once)
		  (case (type action)
			:string :command
			:function :callback) action})))


(lambda autogrp/create [name ?clear]
  "Creates (or returns) an autocommand group called `name` as a `Group` table."
  (let [grp vim.nvim_create_augroup]
	(setmetatable {: name
				   :id (grp name
							{:clear (case ?clear
									  :clear true
									  :noclear false
									  _ nil)})}
				   Group)))

(lambda usercmd/create [event action]
  (let [api vim.api]
	(api.nvim_create_user_command event action)))

(lambda Group.on [self event pattern action]
  "Registers an autocommand for `event` in this group."
  (autocmd/create event pattern action {:group self.id})
  self)

(lambda Group.on-once [self event pattern action]
  "Registers a once-only autocommand for `event` in this group."
  (autocmd/create event pattern action {:group self.id :once true})
  self)


{: Group : autocmd/create : autogrp/create : usercmd/create}
