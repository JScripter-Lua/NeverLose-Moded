# NeverLose UI Library Moded

---

## Table of Contents

- [Overview](#overview)
- [Load Order](#load-order)
- [Step 1 — Load the Library](#step-1--load-the-library)
- [Step 2 — AddTheme](#step-2--addtheme)
- [Step 3 — CreateMenuIcon](#step-3--createmenuicon)
- [Step 4 — Notifications, Logger, Indicator](#step-4--notifications-logger-indicator)
- [Step 5 — CreateWindow](#step-5--createwindow)
- [Step 6 — Watermark](#step-6--watermark)
- [Step 7 — Tabs](#step-7--tabs)
- [Step 8 — Sections](#step-8--sections)
- [Step 9 — Elements](#step-9--elements)
  - [Label](#label)
  - [Toggle](#toggle)
  - [Slider](#slider)
  - [Dropdown](#dropdown)
  - [Keybind](#keybind)
  - [Color Picker](#color-picker)
  - [Text Input](#text-input)
  - [Button](#button)
  - [Option (Sub-row)](#option-sub-row)
- [Step 10 — UserSettings](#step-10--usersettings)
- [Step 11 — Reading Flags](#step-11--reading-flags)
- [Step 12 — Notifications & Logs](#step-12--notifications--logs)
- [Step 13 — Window Account Info](#step-13--window-account-info)
- [Key System](#key-system)
- [Case-Insensitive API](#case-insensitive-api)
- [Common Mistakes](#common-mistakes)
- [Quick Reference](#quick-reference)

---

## Overview

NeverLose is a Roblox executor UI library styled after CS2 cheat menus. It provides:

| Feature | Description |
|---|---|
| **Themes** | Live-swap accent, background, text, icon colours |
| **Menu Icon** | Floating toggle icon pinned centre-left of screen |
| **FireKeybind** | Bindable blocks that track the live keybind automatically |
| **Case-Insensitive API** | Call any method in any casing — `addtoggle`, `ADDTOGGLE`, `AddToggle` all work |
| **Key System** | Separate NeverLose-themed key validation window |
| **Config saving** | Automatic per-flag config saving to a folder |

---

## Load Order

> ⚠️ This order **must** be followed every time. Calling things in the wrong order will break colours, icons, or the window entirely.

```
1.  Load library          ← loadstring / require
2.  AddTheme              ← optional, before CreateWindow
3.  CreateMenuIcon        ← optional, before CreateWindow
4.  CreateNotification    ← before CreateWindow
5.  CreateLogger          ← before CreateWindow
6.  CreateIndicator       ← before CreateWindow
7.  CreateWindow          ← main window
8.  AttachMenuIcon        ← immediately after CreateWindow
9.  Watermark             ← immediately after CreateWindow
10. AddTabLabel / AddTab  ← build tabs
11. AddSection            ← build sections inside each tab
12. Elements              ← AddLabel, AddToggle, AddButton, etc.
13. UserSettings          ← window.UserSettings elements
14. Main loop             ← while true loops go LAST
```

---

## Step 1 — Load the Library

```lua
local NeverLose = loadstring(game:HttpGet'https://pastefy.app/DyUjjYWd/raw')()
```

---

## Step 2 — AddTheme

Call **before** `CreateWindow`. Colours take effect immediately and update all already-created elements live.

Every field is optional — omit any you don't want to change.

```lua
NeverLose:AddTheme({
    Name        = "My Theme",               -- label only, no visual effect

    Accent      = Color3.fromRGB(78, 127, 252),  -- toggle ON, slider fill,
                                                  -- tab icon, stroke glow
    Background  = Color3.fromRGB(8, 8, 13),      -- main window background
    Surface     = Color3.fromRGB(20, 22, 27),    -- section panel background
    Outline     = Color3.fromRGB(45, 48, 58),    -- divider lines, UIStroke
    Text        = Color3.fromRGB(255, 255, 255), -- label text
    Placeholder = Color3.fromRGB(140, 140, 155), -- textbox placeholder
    Button      = Color3.fromRGB(78, 127, 252),  -- button background
    Icon        = Color3.fromRGB(255, 255, 255), -- watermark / indicator icons
})
```

**Pink theme example:**

```lua
NeverLose:AddTheme({
    Name        = "Lumi Sakura",
    Accent      = Color3.fromRGB(255, 120, 180),
    Background  = Color3.fromRGB(35,  20,  30),
    Surface     = Color3.fromRGB(60,  30,  50),
    Outline     = Color3.fromRGB(255, 160, 200),
    Text        = Color3.fromRGB(255, 220, 235),
    Placeholder = Color3.fromRGB(200, 140, 170),
    Button      = Color3.fromRGB(255, 140, 190),
    Icon        = Color3.fromRGB(255, 180, 210),
})
```

You can call `AddTheme` again at any time to swap themes live.

---

## Step 3 — CreateMenuIcon

A floating square icon pinned to the **centre-left** of the screen.

- **Tap/click** → toggles the UI (fires the live keybind)
- **Drag** → moves the icon, clamped to screen edges (can never leave the screen)

Call **before** `CreateWindow`.

```lua
local MenuIcon = NeverLose:CreateMenuIcon({

    -- Icon source — pick ONE:
    Image       = "crosshairs",                    -- built-in icon name
    -- Image    = "rbxassetid://120358385035996",  -- Roblox asset ID string
    -- Image    = 120358385035996,                 -- numeric asset ID
    -- Image    = "https://example.com/icon.png",  -- HTTPS image URL

    Size        = 48,            -- icon size in pixels (default 48)

    IconColor   = Color3.fromRGB(255, 255, 255),  -- image/text tint colour
    BGColor     = Color3.fromRGB(20, 22, 27),     -- background square colour
    StrokeColor = Color3.fromRGB(78, 127, 252),   -- border glow colour
    StrokeThick = 1.5,                             -- border thickness (px)

    Draggable   = true,   -- true = user can drag it | false = fully locked
})
```

**Runtime API** — change anything after creation:

```lua
MenuIcon:SetIcon("flame")
MenuIcon:SetIconColor(Color3.fromRGB(255, 100, 100))
MenuIcon:SetBGColor(Color3.fromRGB(30, 10, 10))
MenuIcon:SetStrokeColor(Color3.fromRGB(255, 80, 80))
MenuIcon:SetStrokeThick(2)
MenuIcon:SetSize(64)
MenuIcon:SetDraggable(false)
MenuIcon:SetVisible(false)   -- hide entirely
MenuIcon:SetVisible(true)    -- show again
```

---

## Step 4 — Notifications, Logger, Indicator

Create all three **before** `CreateWindow`.

```lua
local Notification = NeverLose:CreateNotification()   -- popup, top-right
local Logging      = NeverLose:CreateLogger()          -- log strip, left side
local Indicator    = NeverLose:CreateIndicator()       -- pill badge, left side
```

---

## Step 5 — CreateWindow

One window per script.

```lua
local window = NeverLose:CreateWindow({
    Logo             = NeverLose.GlobalLogo,       -- header image (rbxassetid)
    Name             = "Neverlose",                -- large title
    Content          = "Counter-Strike 2",         -- small subtitle
    Size             = NeverLose.Scales.Default,   -- window dimensions
    ConfigFolder     = "NeverLoseConfigs",          -- config save folder name
    Enable3DRenderer = false,                       -- render on a 3D part
    Keybind          = "RightControl",             -- toggle key (KeyCode name)
})
```

**Available sizes:**

| Key | Dimensions |
|---|---|
| `NeverLose.Scales.Small` | 540 × 380 |
| `NeverLose.Scales.Mobile` | 640 × 385 |
| `NeverLose.Scales.Default` | 640 × 480 ← recommended |
| `NeverLose.Scales.Large` | 800 × 600 |

**Attach MenuIcon immediately after:**

```lua
-- Automatically adds "Icon Size" + "Icon Draggable" to UserSettings
-- and makes the icon pulse when the window opens/closes
window:AttachMenuIcon(MenuIcon)
```

**Other window methods:**

```lua
window:ToggleInterface()        -- show/hide programmatically
window:SetSize(NeverLose.Scales.Large)
window:Set3DRender(true)
window.Keybind = "Insert"       -- update the active keybind
NeverLose:FireKeybind()         -- fire the toggle from anywhere in code
```

---

## Step 6 — Watermark

A compact pill bar in the top-right corner showing live info blocks.

```lua
local Watermark = window:Watermark()
```

**AddBlock** — adds one info cell:

```lua
-- AddBlock(iconName, displayText)
local pingBlock = Watermark:AddBlock("chart-four-vertical-bars", "0MS")
local uiBlock   = Watermark:AddBlock("cube-vertexes", "Neverlose")
```

**Input** — make a block clickable:

```lua
-- No argument → fires the real-time keybind automatically
-- Tracks whatever keybind the user has set, even if they change it
uiBlock:Input()

-- With a function → runs custom code on click
uiBlock:Input(function()
    window:ToggleInterface()
end)
```

**Other watermark methods:**

```lua
pingBlock:SetText("42MS")       -- update the displayed text
Watermark:SetRender(true)       -- show the watermark bar
Watermark:SetRender(false)      -- hide the watermark bar
```

---

## Step 7 — Tabs

Tab labels are plain-text separators in the sidebar. Tabs are clickable entries.

```lua
window:AddTabLabel("AIMBOT")       -- separator text, not clickable

local Rage = window:AddTab({
    Icon = "crosshairs",           -- built-in icon name
    Name = "Rage",                 -- display name
    -- Type = "Double"             -- default: two columns (left + right)
    -- Type = "Single"             -- one full-width column
})

local Legit = window:AddTab({
    Icon = "mouse-scrollwheel",
    Name = "Legit",
})

window:AddTabLabel("VISUALS")

local Visuals = window:AddTab({
    Icon = "eye",
    Name = "Visuals",
})
```

---

## Step 8 — Sections

Sections are panels inside a tab. Position is `"left"` (default) or `"right"`.

```lua
local Main      = Rage:AddSection({ Name = "MAIN" })
local Selection = Rage:AddSection({ Name = "SELECTION", Position = "left" })
local Other     = Rage:AddSection({ Name = "OTHER",     Position = "right" })
local AntiAim   = Rage:AddSection({ Name = "ANTI-AIM",  Position = "right" })
```

> Both left and right columns scroll independently.

---

## Step 9 — Elements

All elements are placed inside a **Section** (or `window.UserSettings`).

> **All method names are case-insensitive.**  
> `:AddToggle()` = `:ADDTOGGLE()` = `:addtoggle()` = `:AdDtOgGlE()`

---

### Label

A plain text row. Most elements are chained after a label.

```lua
-- Simple label
local myLabel = Main:AddLabel("Ragebot")

-- Word-wrapped label (pass true as second argument)
Main:AddLabel("Line one\nLine two", true)
```

---

### Toggle

```lua
local myLabel = Main:AddLabel("Silent Aim")

myLabel:AddToggle({
    Default  = false,          -- initial value
    Flag     = "SilentAim",   -- key in NeverLose.Flags table
    Callback = function(value)
        print("Silent Aim:", value)  -- fires whenever changed
    end,
})

-- Add a hover tooltip to the label row
myLabel:ToolTip("Silently redirects shots toward the target")
```

---

### Slider

```lua
Main:AddLabel("Field of View"):AddSlider({
    Min      = 0,
    Max      = 360,
    Default  = 90,
    Rounding = 0,        -- decimal places (0 = integers only)
    Type     = "°",      -- unit suffix after the number
    Size     = 100,      -- slider bar width in pixels
    Flag     = "FOV",
    Callback = print,

    -- Replace specific values with a custom string:
    Nums     = { [0] = "Auto" },  -- shows "Auto" when value is 0
})
```

---

### Dropdown

**Single select:**

```lua
Main:AddLabel("Target Priority"):AddDropdown({
    Default  = "Highest Damage",
    Values   = { "Highest Damage", "Automatic", "Lowest Damage" },
    Flag     = "TargetPriority",
    Callback = print,
})
```

**Multi select** — `Default` must be a **table**:

```lua
Main:AddLabel("Hitboxes"):AddDropdown({
    Default  = { "Head" },      -- ← table, not a string
    Multi    = true,
    Values   = { "Head", "Body", "Arms", "Legs" },
    Flag     = "Hitboxes",
    Callback = print,
})
```

---

### Keybind

```lua
Main:AddLabel("Trigger Key"):AddKeybind({
    Default   = "E",
    Blacklist = { "W", "A", "S", "D" },  -- keys the user cannot bind
    Flag      = "TriggerKey",
    Callback  = function(key)
        print("New key:", key)
    end,
})
```

---

### Color Picker

```lua
Main:AddLabel("ESP Colour"):AddColorPicker({
    Default  = Color3.fromRGB(255, 0, 0),  -- or hex: "#FF0000"
    Flag     = "ESPColor",
    Callback = function(color)
        print("Colour:", color)
    end,
})
```

---

### Text Input

`:AddInput()` and `:AddTextInput()` are identical — use either.

```lua
Main:AddLabel("Custom Tag"):AddInput({
    Default     = "",
    Placeholder = "Enter tag...",
    Numeric     = false,    -- true = only numbers allowed
    Size        = 100,      -- width in pixels
    Flag        = "Tag",
    Callback    = function(text)
        print("Tag:", text)
    end,
})
```

---

### Button

> ⚠️ `AddButton` is called **on the Section directly**, not on a Label.

```lua
-- ✓ Correct
Main:AddButton({
    Icon     = "arrow-rotate-right",   -- built-in icon name
    Name     = "Reset Values",
    Callback = function()
        print("Reset!")
    end,
    ToolTip  = "Resets everything to default",  -- optional
})

-- ✗ Wrong — AddButton does not exist on a label handle
-- Main:AddLabel("Something"):AddButton({...})
```

---

### Option (Sub-row)

`:AddOption()` creates a collapsible sub-section attached to a label. It opens when the user clicks the gear icon on the label row.

```lua
local silentLabel = Main:AddLabel("Silent Aim")
silentLabel:AddToggle({ Default = false, Flag = "SA" })

-- Sub-rows only appear when the option icon is clicked
local opt = silentLabel:AddOption()
opt:AddLabel("Perfect Silent Aim"):AddToggle({ Default = false, Flag = "PerfectSA" })
opt:AddLabel("Hide Shot"):AddToggle({ Default = false, Flag = "HideShot" })
opt:AddLabel("FOV Scale"):AddSlider({ Min = 0, Max = 100, Default = 50 })
```

---

## Step 10 — UserSettings

`window.UserSettings` is a built-in section that opens when the user clicks the account card at the bottom-left of the window. Uses the exact same API as a normal section.

> ⚠️ Do **not** manually add `"Icon Size"` or `"Icon Draggable"` — these are added automatically by `window:AttachMenuIcon()`.

```lua
window.UserSettings:AddLabel("Menu Keybind"):AddKeybind({
    Default  = "RightControl",
    Callback = function(key)
        -- Always update window.Keybind so FireKeybind tracks it
        window.Keybind = key
    end,
})

window.UserSettings:AddLabel("Menu Scale"):AddDropdown({
    Default  = "Default",
    Values   = { "Default", "Large", "Mobile", "Small" },
    Callback = function(v)
        window:SetSize(NeverLose.Scales[v])
    end,
})

window.UserSettings:AddLabel("3D Menu"):AddToggle({
    Default  = false,
    Callback = function(v)
        window:Set3DRender(v)
    end,
})

window.UserSettings:AddButton({
    Icon     = "discord",
    Name     = "Discord",
    Callback = function()
        print("Discord clicked")
    end,
})
```

---

## Step 11 — Reading Flags

Any element with a `Flag` can be read or written at any time.

```lua
-- Read current value
local isOn = NeverLose.Flags["SilentAim"]:GetValue()

-- Set a new value (also fires the element's Callback)
NeverLose.Flags["FOV"]:SetValue(180)

-- Check in a loop
task.spawn(function()
    while true do task.wait(0.1)
        if NeverLose.Flags["Ragebot"]:GetValue() then
            -- do ragebot stuff
        end
    end
end)
```

---

## Step 12 — Notifications & Logs

**Notification** — popup in the top-right:

```lua
Notification.new({
    Title    = "NeverLose",
    Content  = "Script loaded.",
    Duration = 5,           -- seconds before auto-dismiss
})
```

**Logger** — timestamped entry in the left-side strip:

```lua
-- Logging.new(iconName, message, duration)
Logging.new("crosshairs",       "Hit target for 97 damage", 10)
Logging.new("crosshairs-slash", "Missed shot", 10)
```

---

## Step 13 — Window Account Info

Fills the user card at the bottom-left of the window. All fields optional.

```lua
window:SetAccount({
    Profile  = NeverLose.UserProfile,                         -- auto headshot
    Username = game.Players.LocalPlayer.DisplayName,
    Expires  = "Lifetime",    -- any string: "30 days", "Never", etc.
})
```

---

## Key System

A standalone NeverLose-themed key validation window. Load and use it separately from the main UI.

```lua
local KeySystem = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/YourRepo/NeverLose/main/KeySystem.luau"
))()

local ks = KeySystem.new({
    Title       = "NeverLose Keysystem",
    Author      = "NeverLose Team",
    Description = 'Enter your key to continue.',

    ValidKeys   = { "BananaV4", "Cool6769", "FindMyGuy40" },

    GetKeyLink  = "https://linkhere.com",      -- copied when Get Key clicked
    DiscordLink = "https://discord.gg/...",    -- copied when Discord clicked

    Size      = UDim2.fromOffset(420, 240),
    AutoScale = false,   -- true = scales with screen resolution

    -- Theme (defaults to NeverLose dark)
    Accent     = Color3.fromRGB(78, 127, 252),
    Background = Color3.fromRGB(8, 8, 13),

    -- Icons (built-in name, rbxassetid://, or numeric id)
    WindowIcon  = "rbxassetid://120358385035996",
    GetKeyIcon  = "link",
    SubmitIcon  = "check-large",
    DiscordIcon = "discord",

    OnSuccess = function(key)
        -- Valid key — load your main script here
        print("Accepted:", key)
    end,

    OnFail = function(key)
        warn("Wrong key attempt:", key)
    end,
})
```

**Runtime API:**

```lua
ks:SetTitle("New Title")
ks:SetDescription("New description")
ks:SetAccent(Color3.fromRGB(255, 120, 180))
ks:SetSize(UDim2.fromOffset(480, 260))
ks:SetWindowIcon("flame")
ks:AddKey("AnotherKey123")
ks:Destroy()
```

---

## Case-Insensitive API

Every method on every returned object accepts any casing. All of the following are identical:

```lua
section:AddToggle({})
section:ADDTOGGLE({})
section:addtoggle({})
section:AdDtOgGlE({})
```

This applies to **all** elements and all objects — `window`, `Tab`, `Section`, `handle`, `ToggleLib`, `SliderLib`, `DropdownLib`, `KeybindLib`, `ColorPickerLib`, `TextBoxLib`, `Watermark`, `Indicator`, `Logging`.

---

## Common Mistakes

### ✗ `AddButton` on a label

```lua
-- Wrong
section:AddLabel("Something"):AddButton({ Name = "Click" })

-- Correct — AddButton goes directly on the section
section:AddButton({ Name = "Click", Callback = function() end })
```

---

### ✗ Passing a call result to `Input()`

```lua
-- Wrong — calls ToggleInterface immediately, passes nil to Input
uiBlock:Input(window:ToggleInterface())

-- Correct — no argument fires the keybind automatically
uiBlock:Input()

-- Correct — wrap in a function if you need custom logic
uiBlock:Input(function()
    window:ToggleInterface()
end)
```

---

### ✗ Duplicating auto-added UserSettings entries

```lua
-- Wrong — AttachMenuIcon already adds these
window.UserSettings:AddLabel("Icon Size"):AddSlider({...})
window.UserSettings:AddLabel("Icon Draggable"):AddToggle({...})

-- Correct — just call AttachMenuIcon, they appear automatically
window:AttachMenuIcon(MenuIcon)
```

---

### ✗ Setup code after a blocking loop

```lua
-- Wrong — AddTab never runs because the loop blocks forever
while true do task.wait(1) end

local Rage = window:AddTab({ Name = "Rage" })  -- never reached

-- Correct — all setup before the loop
local Rage = window:AddTab({ Name = "Rage" })
-- ... all sections and elements ...

while true do task.wait(1)                      -- loop last
    -- live updates here
end
```

---

### ✗ Not updating `window.Keybind` after user changes it

```lua
-- Wrong — FireKeybind still fires the old key
window.UserSettings:AddLabel("Menu Keybind"):AddKeybind({
    Default  = "RightControl",
    Callback = function(key)
        -- forgot to update window.Keybind
    end,
})

-- Correct
window.UserSettings:AddLabel("Menu Keybind"):AddKeybind({
    Default  = "RightControl",
    Callback = function(key)
        window.Keybind = key  -- ← always do this
    end,
})
```

---

### ✗ Multi-select dropdown with a string default

```lua
-- Wrong
:AddDropdown({ Default = "Head", Multi = true, ... })

-- Correct — Default must be a table when Multi = true
:AddDropdown({ Default = { "Head" }, Multi = true, ... })
```

---

## Quick Reference

| Object | How to get it | Key methods |
|---|---|---|
| `window` | `NeverLose:CreateWindow()` | `:AddTab()` `:AddTabLabel()` `:Watermark()` `:SetAccount()` `:SetSize()` `:ToggleInterface()` `:AttachMenuIcon()` |
| `Tab` | `window:AddTab()` | `:AddSection()` |
| `Section` | `tab:AddSection()` | `:AddLabel()` `:AddButton()` |
| `handle` | `section:AddLabel()` | `:AddToggle()` `:AddSlider()` `:AddDropdown()` `:AddKeybind()` `:AddColorPicker()` `:AddInput()` `:AddOption()` `:ToolTip()` |
| `ToggleLib` | `handle:AddToggle()` | `:GetValue()` `:SetValue()` |
| `SliderLib` | `handle:AddSlider()` | `:GetValue()` `:SetValue()` |
| `DropdownLib` | `handle:AddDropdown()` | `:GetValue()` `:SetValue()` |
| `KeybindLib` | `handle:AddKeybind()` | `:GetValue()` `:SetValue()` |
| `ColorPickerLib` | `handle:AddColorPicker()` | `:GetValue()` `:SetValue()` |
| `TextBoxLib` | `handle:AddInput()` | `:GetValue()` `:SetValue()` |
| `Watermark` | `window:Watermark()` | `:AddBlock()` `:SetRender()` |
| `InnerBlock` | `watermark:AddBlock()` | `:SetText()` `:Input()` |
| `Indicator` | `NeverLose:CreateIndicator()` | `.new()` |
| `Indicator instance` | `Indicator.new()` | `:SetRender()` `:SetColor()` `:SetText()` |
| `Logging` | `NeverLose:CreateLogger()` | `.new(icon, text, duration)` |
| `Notification` | `NeverLose:CreateNotification()` | `.new({ Title, Content, Duration })` |
| `MenuIcon` | `NeverLose:CreateMenuIcon()` | `:SetIcon()` `:SetSize()` `:SetIconColor()` `:SetBGColor()` `:SetStrokeColor()` `:SetDraggable()` `:SetVisible()` |
| `NeverLose.Flags["X"]` | any element with `Flag =` | `:GetValue()` `:SetValue()` |

---

*NeverLose UI Library — Author: 4lpaca — License: MIT*
*Moded by limianium*
