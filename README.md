# folder-rules.yazi

A small [Yazi](https://yazi-rs.github.io/) plugin that applies sorting rules based on the current directory.

By default it sorts:

- directories ending in `Downloads` by modification time, newest first;
- all other directories according to Yazi's configuration.

## Installation

### From this local folder

Symlink the repository into Yazi's plugin directory:

```sh
mkdir -p ~/.config/yazi/plugins
ln -s /path/to/folder-rules.yazi ~/.config/yazi/plugins/folder-rules.yazi
```

Using a symlink means changes made in this repository are immediately available to Yazi. If the destination already exists, remove it or choose a different plugin name before creating the link.

Enable the plugin in `~/.config/yazi/init.lua`:

```lua
require("folder-rules"):setup()
```

Restart Yazi after changing the configuration.

### From GitHub

Install the repository with Yazi's package manager:

```sh
ya pkg add blackdaemon/folder-rules
```

Then enable it in `~/.config/yazi/init.lua`:

```lua
require("folder-rules"):setup()
```

Restart Yazi after changing the configuration.

## Configuration

Pass folder-specific sorting rules to `setup()`:

```lua
require("folder-rules"):setup {
	rules = {
		{
			folder = "Downloads",
			sort = { by = "mtime", reverse = true, dir_first = false },
		},
		{
			folder = "Pictures/Screenshots",
			sort = { by = "btime", reverse = true, dir_first = false },
		},
	},
}
```

`folder` is matched against the end of the current directory path. Rules are checked from top to bottom, and the first match wins. If no rule matches, the plugin restores the default sorting settings from the `[mgr]` section of `yazi.toml`. Omitting `rules` uses the plugin's built-in `Downloads` rule.

Each `sort` table can set any of these fields:

- `by`: `natural`, `alphabetical`, `mtime`, `btime`, `extension`, `size`, `random`, or `none`;
- `reverse`: reverse the resulting order;
- `dir_first`: list directories before files;
- `sensitive`: sort case-sensitively;
- `translit`: transliterate filenames while sorting.

Call `setup()` without arguments to retain the built-in `Downloads` rule described above.

The plugin uses Yazi's `ind-sort` event, so rules are applied whenever Yazi determines the sorting settings for a directory.

## Compatibility

Works on Yazi 26.9.1 and on Yazi nightly (tested with the nightly build of 2026-12-03, `7edd4cc`).
No specific action is needed on nightly: the `ind-sort` event and the `rt.mgr` sort settings it relies on are
unchanged there.

## License

MIT
