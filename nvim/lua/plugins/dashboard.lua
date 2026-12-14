-- start screen: LazyVim's actions on the left, hot keys grouped by intent on the right.
-- panes fold into one column on narrow terminals. Full list: <leader>fk (cheatsheet.md)
local groups = {
  { "Find", { { "␣␣", "file in project" }, { "␣sg", "text in project" }, { "␣sf", "function in file" } } },
  { "Read", { { "gd", "go to definition" }, { "gr", "who uses this" }, { "K", "type and docs" } } },
  { "Change", { { "␣ca", "quick fix or import" }, { "␣cr", "rename everywhere" } } },
}

-- pad by display width: "␣" is 3 bytes, so string.format would misalign
local function pad(s, w)
  return s .. string.rep(" ", w - vim.fn.strdisplaywidth(s))
end

-- same shape as LazyVim's buttons on the left: label first, key flush right
local function line(key, desc, hl)
  -- label (not key): a key field would bind it as a dashboard shortcut
  return { pane = 2, desc = { desc, hl = hl or "desc" }, label = { key, hl = "key" } }
end

local function hotkeys()
  -- top spacer lines the right column up with the buttons under the logo
  local items = {
    {
      pane = 2,
      text = "",
      padding = 7,
      -- only when both panes fit; stacked in one column the spacer is just a gap
      enabled = function(o)
        return vim.api.nvim_win_get_width(0) >= o.width * 2 + o.pane_gap
      end,
    },
  }
  for _, g in ipairs(groups) do
    table.insert(items, { pane = 2, text = { { g[1], hl = "title" } } })
    for _, k in ipairs(g[2]) do
      table.insert(items, line(k[1], k[2]))
    end
    items[#items].padding = 1
  end
  local all = line("␣fk", "every hot key", "footer")
  all.padding = 1
  table.insert(items, all)
  return items
end

return {
  "folke/snacks.nvim",
  opts = {
    dashboard = {
      preset = {
        header = [[
██╗   ██╗ ██╗ ██╗  ██████╗             ♪ 
██║   ██║███║███║ ██╔════╝          𝄞    
██║   ██║╚██║╚██║ ██║  ███╗      {}      
╚██╗ ██╔╝ ██║ ██║ ██║   ██║   z          
 ╚████╔╝  ██║ ██║ ╚██████╔╝ z            
  ╚═══╝   ╚═╝ ╚═╝  ╚═════╝               ]],
      },
      sections = {
        { section = "header" },
        { section = "keys", padding = 1 },
        { section = "startup", padding = 1 },
        hotkeys,
      },
    },
  },
}
