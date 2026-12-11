require('vis')

local plug_path = (os.getenv('XDG_CONFIG_HOME') or os.getenv('HOME') ..
	                  '/.config') .. '/vis/plugins/vis-plug'
if not pcall(require, 'plugins/vis-plug') then
	os.execute(
		'git clone --quiet https://github.com/erf/vis-plug "' .. plug_path .. '"')
end
local plug = require('plugins/vis-plug')
local plugins = {
	{'codeberg.org/luxanna/vis-autoclose'}, {'lutobler/vis-commentary'},
 {'codeberg.org/muhq/vis-lspc'}, {'milhnl/vis-format', alias = 'format'},
 {'codefloe.com/mcepl/vis-fzf-open', alias = 'fzf'},
	-- {'codeberg.org/iambird/viscosity', alias = 'viscos'},
--{'codeberg.org/wf/vis-paw'}, 
{'erf/vis-cursors'}
}
plug.init(plugins, true)

local format = plug.plugins.format
format.formatters.cpp = format.stdio_formatter('clang-format')

vis.events.subscribe(vis.events.INIT, function() end)

vis.events.subscribe(vis.events.WIN_OPEN, function(win)
	vis:command('set number')
	vis:command('set tabwidth 2')
	vis:command('set autoindent')
	vis:map(vis.modes.NORMAL, ' w', function() vis:command('w') end)
	vis:map(vis.modes.NORMAL, ' q', function() vis:command('q') end)
	vis:map(vis.modes.NORMAL, '=', format.apply)
	vis:map(vis.modes.NORMAL, ' ff', ':fzf<Enter>')
end)
