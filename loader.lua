
-- VOID PC LOADER
-- Owner: Zugs_Blox

local URL = "https://raw.githubusercontent.com/vo1047809-stack/VOID-PC/main/main.lua"

local success, err = pcall(function()
    local source = game:HttpGet(URL)
    assert(#source > 0, "Arquivo vazio")

    local execute = loadstring(source)
    assert(execute, "Erro ao compilar")

    execute()
end)

if not success then
    warn("[VOID PC] " .. tostring(err))
end
