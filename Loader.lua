--[[
	█████   ████   █████████   ███████████    ████           ████
	▒▒███   ███▒   ███▒▒▒▒▒███ ▒█▒▒▒███▒▒▒█   ▒▒███          ▒▒███
	▒███  ███    ▒███    ▒███ ▒   ▒███  ▒     ▒███   ██████  ▒███
	▒███████     ▒███████████     ▒███        ▒███  ███▒▒███ ▒███
	▒███▒▒███    ▒███▒▒▒▒▒███     ▒███        ▒███ ▒███ ▒███ ▒███
	▒███ ▒▒███   ▒███    ▒███     ▒███        ▒███ ▒███ ▒███ ▒███
	█████ ▒▒████ █████   █████    █████    ██ █████▒▒██████  █████
	▒▒▒▒▒   ▒▒▒▒ ▒▒▒▒▒   ▒▒▒▒▒    ▒▒▒▒▒    ▒▒ ▒▒▒▒▒  ▒▒▒▒▒▒  ▒▒▒▒▒

    -- Made by Nikoleto Scripts, if you encounter issues, open a ticket in the Discord server.
    GitHub: https://github.com/nikoladhima
    Discord: https://discord.gg/DsGCKtxxEN / @nikoleto._
]]

if workspace.DistributedGameTime < 3 then
	task.wait(3 - workspace.DistributedGameTime)
end

local Base = "NikoletoScripts/KAT.lol/"
for _,Path in {"NikoletoScripts", "NikoletoScripts/KAT.lol", Base .. "src"} do
	pcall(function()
		if not isfolder(Path) then
			makefolder(Path)
		end
	end)
end

local function LoadScript(Path, CurrentFileName, ...)
	local Success, Result = xpcall(function(...)
		local Exists = isfile(Base .. Path)
		local Source = Exists and readfile(Base .. Path) or game:HttpGet("https://raw.githubusercontent.com/nikoladhima/KAT.lol/main/" .. Path .. "?q=" .. tostring(tick()))
		local Chunk, Error = loadstring(Source, Path)
		if not Chunk then
			error(Error)
		end

		if not Exists and writefile then
			writefile(Base .. Path, Source)
		end

		return Chunk(...)
	end, function(Error)
		return debug.traceback("LoadScript Error: " .. tostring(Error), 2)
	end, ...)

	if not Success then
		error(Result, 0)
	end

	if type(Result) == "table" and Result["Failed"] then
		error("[KAT.lol/" .. CurrentFileName .. " | ERROR] Failed to load " .. Path .. ", Result: " .. tostring(Result["Value"]), 2)
	end

	return Result
end

local Result = LoadScript("src/Init.luau", "Loader.lua", {
	["Start"] = tick(),
	["LoadScript"] = LoadScript
})

if type(Result) == "table" and Result["Failed"] then
    error("[KAT.lol] Fatal load error:\n" .. tostring(Result["Value"]), 0)
end
