local waywall = require("waywall")
local helpers = require("waywall.helpers")

local home_dir = os.getenv("HOME")
local layout = "dan"

local read_file = function(name)
    local file = io.open(home_dir .. "/.config/waywall/" .. name, "r")
    if not file then return nil end
    local data = file:read("*a")
    file:close()

    return data
end

local config = {
    input = {
        layout = "",
        sensitivity = 11.90,
        repeat_rate = 50,
        repeat_delay = 300,
        remaps = {
            ["MB4"] = "Backspace",
            ["MB5"] = "Home",
        }
    },
    theme = {
        background = "#2e3440ff",
        ninb_anchor = "bottomright",
        ninb_opacity = 1.0
    },
    shaders = {
        ["pie_chart"] = {
            vertex = read_file("pie_chart.vert"),
            fragment = read_file("pie_chart.frag"),
        },
    },
}

-- Eye magnifier
helpers.res_mirror(
    {
        src = {x = 177,     y = 7902,   w = 30,     h = 580},
        dst = {x = 0,       y = 315,    w = 768,    h = 450},
    },
    384, 16384
)
helpers.res_image(
    home_dir .. "/Pictures/measuring_overlay.png",
    {
        dst = {x = 0,       y = 315,    w = 768,    h = 450},
    },
    384, 16384
)

-- F3 Entity Count
helpers.res_mirror({
    src = { x = 0, y = 36, w = 49, h = 9 },
    dst = { x = 550, y = 200, w = 196, h = 36 },
    color_key = {
        input = "#dddddd",
        output = "#ffffff",
    },
}, 350, 900)

-- Thin pie numbers
helpers.res_mirror({
    src = { x = 257, y = 679, w = 84, h = 42 },
    dst = { x = 1150, y = 650, w = 504, h = 252 },
    shader = "pie_chart",
}, 350, 900)

-- -- Glowdar
-- local resolution = { x = 1920, y = 1080 }
-- local glowdar = { x = 1668, y = 730, size = 5, shadow = 2 }
--
-- for i = 0, 3, 1 do
--     helpers.res_mirror( -- mob_spawner
--         {
--             src = { x = resolution.x - 93, y = resolution.y - 221 + 8 * i, w = 33, h = 9 },
--             dst = { x = glowdar.x, y = glowdar.y, w = 33 * glowdar.size, h = 9 * glowdar.size },
--             depth = 3,
--             color_key = { input = "#4de1ca", output = "#FFFFFF" }
--         },
--         0, 0
--     )
--     helpers.res_mirror(     -- mob_spawner
--         {
--             src = { x = resolution.x - 93, y = resolution.y - 221 + 8 * i, w = 33, h = 9 },
--             dst = { x = glowdar.x + glowdar.shadow, y = glowdar.y + glowdar.shadow, w = 33 * glowdar.size, h = 9 * glowdar.size },
--             depth = 2,
--             color_key = { input = "#4de1ca", output = "#000000" }
--         },
--         0, 0
--     )
-- end

local ingame_override = false

local function ingame_only(func)
    return function()
        if ingame_override then
            return func()
        else
            return helpers.ingame_only(func)()
        end
    end
end

local function toggle_ingame_override()
    ingame_override = not ingame_override
end

local function pcal(func)
    return function ()
        local status, _ = pcall(func)
        return status
    end
end

local resolutions = {
    thin = pcal(ingame_only(helpers.toggle_res(350, 900))),
    eye = pcal(helpers.toggle_res(384, 16384, 0.8634803836976988)),
    wide = pcal(ingame_only(helpers.toggle_res(1920, 320))),
}

local is_ninb_running = function()
    local handle = io.popen("ps aux | grep '[n]inb'")
    local result = handle:read("*l")
    handle:close()
    return result ~= nil
end

local ninb = function()
    if not is_ninb_running() then
        waywall.exec("ninbr")
        waywall.show_floating(true)
    else
        helpers.toggle_floating()
    end
end

local crafting = true
local off_text = nil

local toggle_layout = function()
    waywall.set_keymap({
        layout = crafting and layout or "",
    })
    if crafting and off_text then
        off_text:close()
        off_text = nil
    elseif not crafting then
        off_text = waywall.text("searchcrafting off", { x = 10, y = 360, color = "#FFFFFF", size = 4 })
    end
    crafting = not crafting
end

config.actions = {
    -- Resolutions
    ["Shift-B"] = resolutions.thin,
    ["Ctrl-N"] = resolutions.eye,
    ["Shift-G"] = resolutions.wide,
    ["Ctrl-H"] = toggle_ingame_override,

    -- Ninjabrain Bot
    ["Ctrl-G"] = ninb,

    -- Disable narrator
    ["*-Ctrl-B"] = function() end,

    -- Toggle crafting layout
    ["*-Ctrl-l"] = toggle_layout,
}

return config
