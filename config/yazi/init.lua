function Entity:icon()
	local icon = th.icon:match(self._file)
	if not icon then
		return ""
	else
		return icon.text .. " "
	end
end
