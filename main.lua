local defaults = {
	rules = {
		{
			folder = "Downloads",
			sort = { by = "mtime", reverse = true, dir_first = true },
		},
	},
}

local function apply(sort, options)
	for _, key in ipairs({ "by", "reverse", "dir_first", "sensitive", "translit" }) do
		if options[key] ~= nil then
			sort[key] = options[key]
		end
	end

	return sort
end

local function apply_yazi_defaults(sort)
	sort.by = rt.mgr.sort_by
	sort.reverse = rt.mgr.sort_reverse
	sort.dir_first = rt.mgr.sort_dir_first
	sort.sensitive = rt.mgr.sort_sensitive
	sort.translit = rt.mgr.sort_translit

	return sort
end

local function setup(_, options)
	options = options or defaults
	local rules = options.rules or defaults.rules

	ps.sub("ind-sort", function(sort)
		local cwd = cx.active.current.cwd

		for _, rule in ipairs(rules) do
			if cwd:ends_with(rule.folder) then
				return apply(sort, rule.sort)
			end
		end

		return apply_yazi_defaults(sort)
	end)
end

return { setup = setup }
