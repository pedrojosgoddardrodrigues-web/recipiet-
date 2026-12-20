-- Recipiet para KOReader
-- Lê o recipes.json exportado pelo app web Recipiet (mesma pasta do plugin)
-- e mostra as receitas numa lista simples, boa pra tela e-ink.

local DataStorage = require("datastorage")
local InfoMessage = require("ui/widget/infomessage")
local Menu = require("ui/widget/menu")
local TextViewer = require("ui/widget/textviewer")
local UIManager = require("ui/uimanager")
local WidgetContainer = require("ui/widget/container/widgetcontainer")
local json = require("json")
local _ = require("gettext")

local Recipiet = WidgetContainer:extend{
    name = "recipiet",
    is_doc_only = false,
}

local function plugin_dir()
    return DataStorage:getDataDir() .. "/plugins/recipiet.koplugin"
end

local function load_recipes()
    local path = plugin_dir() .. "/recipes.json"
    local file = io.open(path, "r")
    if not file then return nil, path end
    local content = file:read("*a")
    file:close()
    local ok, data = pcall(json.decode, content)
    if not ok or type(data) ~= "table" then return nil, path end
    if data.recipes then return data.recipes, path end
    return data, path
end

local function recipe_text(recipe)
    local lines = {}
    table.insert(lines, recipe.title or _("Receita sem nome"))
    table.insert(lines, "")
    if recipe.time and recipe.time ~= "" then
        table.insert(lines, _("Tempo: ") .. recipe.time)
    end
    if recipe.servings and recipe.servings ~= "" then
        table.insert(lines, _("Rendimento: ") .. recipe.servings)
    end
    table.insert(lines, "")
    table.insert(lines, _("INGREDIENTES"))
    table.insert(lines, recipe.ingredients or "")
    table.insert(lines, "")
    table.insert(lines, _("MODO DE PREPARO"))
    table.insert(lines, recipe.steps or "")
    table.insert(lines, "")
    table.insert(lines, "-- Recipiet 🍲")
    return table.concat(lines, "\n")
end

function Recipiet:show_recipes()
    local recipes, path = load_recipes()
    if not recipes or #recipes == 0 then
        UIManager:show(InfoMessage:new{
            text = _("Nenhuma receita encontrada.\n\nExporte o recipes.json no app Recipiet e coloque o arquivo em:\n") .. path,
        })
        return
    end

    local items = {}
    for _, recipe in ipairs(recipes) do
        table.insert(items, {
            text = recipe.title or _("Receita sem nome"),
            mandatory = recipe.time or "",
            callback = function()
                UIManager:show(TextViewer:new{
                    title = recipe.title or "Recipiet",
                    text = recipe_text(recipe),
                })
            end,
        })
    end

    UIManager:show(Menu:new{
        title = "Recipiet 🍲",
        item_table = items,
    })
end

function Recipiet:init()
    self.ui.menu:registerToMainMenu(self)
end

function Recipiet:addToMainMenu(menu_items)
    menu_items.recipiet = {
        text = _("Recipiet"),
        sorting_hint = "tools",
        callback = function() self:show_recipes() end,
    }
end

return Recipiet
