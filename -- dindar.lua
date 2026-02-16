-- tzx_loader.lua
-- Simple Secure Loader

local tzx = {}
tzx.version = "1.0.0"

-- Banner
function tzx.banner()
    print("=================================")
    print("        T Z X   L O A D E R     ")
    print("=================================")
    print("Version: " .. tzx.version)
    print("=================================")
end

-- File Exists Check
function tzx.fileExists(name)
    local f = io.open(name, "r")
    if f ~= nil then
        io.close(f)
        return true
    else
        return false
    end
end

-- Simple Key System
local correct_key = "TZX-2026"

function tzx.auth()
    io.write("Enter License Key: ")
    local key = io.read()

    if key == correct_key then
        print("Access Granted ✅")
        return true
    else
        print("Invalid Key ❌")
        return false
    end
end

-- Load Script
function tzx.loadScript(path)
    if tzx.fileExists(path) then
        print("Loading: " .. path)
        local chunk, err = loadfile(path)
        if chunk then
            chunk()
        else
            print("Error: " .. err)
        end
    else
        print("File not found ❌")
    end
end

-- Main
tzx.banner()

if tzx.auth() then
    io.write("Enter script name to load (example.lua): ")
    local script = io.read()
    tzx.loadScript(script)
else
    print("Exiting...")
end

