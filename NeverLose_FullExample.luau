--[[
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  NeverLose UI Library — Complete Reference Example
  Author  : NeverLose Team
  Version : Modified (Theme + MenuIcon + CaseInsensitive + FireKeybind)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  LOAD ORDER (must follow this order every time):
    1. Load the library
    2. AddTheme (optional but call BEFORE CreateWindow)
    3. CreateMenuIcon (optional, call BEFORE CreateWindow)
    4. CreateWindow
    5. AttachMenuIcon (if you made one in step 3)
    6. CreateNotification / CreateLogger / CreateIndicator
    7. Watermark
    8. AddTab → AddSection → elements
    9. UserSettings elements
   10. Main loop / callbacks

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
]]

-- ══════════════════════════════════════════════════════════════════
--  STEP 1 — Load the library
-- ══════════════════════════════════════════════════════════════════
-- Replace the URL with your hosted source.luau raw link.

local NeverLose = loadstring(game:HttpGet'https://pastefy.app/DyUjjYWd/raw')()

-- ══════════════════════════════════════════════════════════════════
--  STEP 2 — Theme (OPTIONAL)
--
--  Call this BEFORE CreateWindow so the window inherits the colours.
--  You can call AddTheme multiple times to swap themes live.
--
--  Every field is optional — omit any you don't want to change.
-- ══════════════════════════════════════════════════════════════════

NeverLose:AddTheme({
    Name        = "Default Blue",           -- just a label, no effect on UI

    Accent      = Color3.fromRGB(78, 127, 252),  -- toggle ON, slider fill,
                                                  -- tab icon active, stroke glow
    Background  = Color3.fromRGB(8, 8, 13),      -- main window background
    Surface     = Color3.fromRGB(20, 22, 27),    -- section background
    Outline     = Color3.fromRGB(45, 48, 58),    -- divider lines, UIStroke colour
    Text        = Color3.fromRGB(255, 255, 255), -- label text colour
    Placeholder = Color3.fromRGB(140, 140, 155), -- textbox placeholder colour
    Button      = Color3.fromRGB(78, 127, 252),  -- button background colour
    Icon        = Color3.fromRGB(255, 255, 255), -- watermark / indicator icons
})

-- Example pink theme — uncomment to use instead:
--[[
NeverLose:AddTheme({
    Name        = "Lumi Sakura",
    Accent      = Color3.fromRGB(255, 120, 180),
    Background  = Color3.fromRGB(35, 20, 30),
    Surface     = Color3.fromRGB(60, 30, 50),
    Outline     = Color3.fromRGB(255, 160, 200),
    Text        = Color3.fromRGB(255, 220, 235),
    Placeholder = Color3.fromRGB(200, 140, 170),
    Button      = Color3.fromRGB(255, 140, 190),
    Icon        = Color3.fromRGB(255, 180, 210),
})
]]

-- ══════════════════════════════════════════════════════════════════
--  STEP 3 — Menu Icon (OPTIONAL)
--
--  A floating icon fixed to the centre-left of the screen.
--  Clicking it toggles the UI (same as pressing the keybind).
--  Dragging it moves it — it can NEVER leave the screen edges.
--
--  Call BEFORE CreateWindow.
-- ══════════════════════════════════════════════════════════════════

local MenuIcon = NeverLose:CreateMenuIcon({
    -- ── Icon image ────────────────────────────────────────────────
    -- Option A: built-in icon name (uses Roblox BuilderIcons font)
    Image       = "crosshairs",

    -- Option B: Roblox asset ID (number or string)
    -- Image    = "rbxassetid://120358385035996",
    -- Image    = 120358385035996,

    -- Option C: HTTPS image link
    -- Image    = "https://example.com/icon.png",

    -- ── Size ─────────────────────────────────────────────────────
    -- Pixel size of the square icon. Default = 48.
    -- This can also be changed later via window UserSettings.
    Size        = 48,

    -- ── Colours ───────────────────────────────────────────────────
    IconColor   = Color3.fromRGB(255, 255, 255), -- icon image/text tint
    BGColor     = Color3.fromRGB(20, 22, 27),    -- background square colour
    StrokeColor = Color3.fromRGB(78, 127, 252),  -- border glow colour
    StrokeThick = 1.5,                            -- border thickness (px)

    -- ── Drag ──────────────────────────────────────────────────────
    -- true  = user can drag the icon (clamped to screen, can't go off-edge)
    -- false = icon is completely locked in place
    -- This can also be toggled later via window UserSettings.
    Draggable   = true,
})

-- You can change the icon at any time after creation:
-- MenuIcon:SetIcon("flame")                         -- swap to different icon
-- MenuIcon:SetIconColor(Color3.fromRGB(255,100,100))
-- MenuIcon:SetBGColor(Color3.fromRGB(30,10,10))
-- MenuIcon:SetStrokeColor(Color3.fromRGB(255,80,80))
-- MenuIcon:SetStrokeThick(2)
-- MenuIcon:SetSize(64)
-- MenuIcon:SetDraggable(false)
-- MenuIcon:SetVisible(false)  -- hide it entirely

-- ══════════════════════════════════════════════════════════════════
--  STEP 4 — Notifications, Logger, Indicator
--
--  Create these BEFORE the window. They work independently.
-- ══════════════════════════════════════════════════════════════════

-- Notification: popup in the top-right corner
local Notification = NeverLose:CreateNotification()

-- Logger: log strip on the left side of the screen
local Logging = NeverLose:CreateLogger()

-- Indicator: small pill badge on the centre-left (above/below MenuIcon)
local Indicator = NeverLose:CreateIndicator()

-- ══════════════════════════════════════════════════════════════════
--  STEP 5 — Window
--
--  One window per script. All tabs/sections go inside this.
-- ══════════════════════════════════════════════════════════════════

local window = NeverLose:CreateWindow({
    Logo         = NeverLose.GlobalLogo,    -- image shown in header (rbxassetid)
    Name         = "Neverlose",             -- big title text
    Content      = "Counter-Strike 2",      -- small subtitle below title
    Size         = NeverLose.Scales.Default,-- window size (see Scales table below)
    ConfigFolder = "NeverLoseConfigs",      -- folder name for saved configs
    Enable3DRenderer = false,               -- render window on a 3D surface part
    Keybind      = "RightControl",          -- key to show/hide (any KeyCode name)
})

--[[ Available Scales:
    NeverLose.Scales.Small   = 540×380
    NeverLose.Scales.Mobile  = 640×385
    NeverLose.Scales.Default = 640×480   ← recommended
    NeverLose.Scales.Large   = 800×600
]]

-- ── Attach the Menu Icon to this window ──────────────────────────
-- Do this right after CreateWindow.
-- This automatically:
--   • Adds "Icon Size" slider to UserSettings
--   • Adds "Icon Draggable" toggle to UserSettings
--   • Makes the icon pulse when the window opens/closes
window:AttachMenuIcon(MenuIcon)

-- ══════════════════════════════════════════════════════════════════
--  STEP 6 — Watermark
--
--  Small pill in the top-right showing live info blocks.
--  Call window:Watermark() once. Returns a Watermark object.
-- ══════════════════════════════════════════════════════════════════

local Watermark = window:Watermark()

-- AddBlock(iconName, text) — adds one info cell to the watermark
local pingBlock = Watermark:AddBlock("chart-four-vertical-bars", "0MS")
local uiBlock   = Watermark:AddBlock("cube-vertexes", "Neverlose")

-- uiBlock with NO argument → fires real-time keybind on click
-- (tracks whatever keybind the user has set, even if they change it)
uiBlock:Input()

-- uiBlock with a function → runs your custom code on click
-- uiBlock:Input(function()
--     print("clicked!")
--     window:ToggleInterface()
-- end)

-- Update a block's text at any time:
task.spawn(function()
    while true do task.wait(1)
        pingBlock:SetText(tostring(math.random(30, 90)) .. "MS")
    end
end)

-- Show/hide the entire watermark bar:
-- Watermark:SetRender(true)   -- show
-- Watermark:SetRender(false)  -- hide

-- ══════════════════════════════════════════════════════════════════
--  STEP 7 — Indicator usage
--
--  Colour options: "Red", "Green", "White"
-- ══════════════════════════════════════════════════════════════════

local HC = Indicator.new({
    Name  = "HC",          -- text shown in the badge
    Icon  = "crosshairs",  -- built-in icon name
    Color = "Red",         -- "Red" | "Green" | "White"
})

-- HC:SetRender(true)     -- show the badge
-- HC:SetRender(false)    -- hide the badge
-- HC:SetColor("Green")   -- change colour
-- HC:SetText("AUTO")     -- change text

-- ══════════════════════════════════════════════════════════════════
--  STEP 8 — Tab Labels (category headers in the left sidebar)
--
--  These are plain text separators. Not clickable.
--  Call them before the tab they describe.
-- ══════════════════════════════════════════════════════════════════

window:AddTabLabel("AIMBOT")

-- ══════════════════════════════════════════════════════════════════
--  STEP 9 — Tabs
--
--  Each tab = one icon + name entry in the left sidebar.
--  Clicking it shows its sections in the right content area.
-- ══════════════════════════════════════════════════════════════════

local Rage = window:AddTab({
    Icon = "crosshairs",    -- built-in icon name
    Name = "Rage",          -- tab label
    -- Type = "Double"      -- "Double" (default) = left+right columns
    -- Type = "Single"      -- single full-width column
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

-- ══════════════════════════════════════════════════════════════════
--  STEP 10 — Sections
--
--  Sections are panels inside a tab.
--  Position: "left" (default) or "right"
--  Both sides are scrollable independently.
-- ══════════════════════════════════════════════════════════════════

local MainSection      = Rage:AddSection({ Name = "MAIN" })
                                                        -- no Position = left
local SelectionSection = Rage:AddSection({ Name = "SELECTION", Position = "left" })
local OtherSection     = Rage:AddSection({ Name = "OTHER",     Position = "right" })
local AntiAimSection   = Rage:AddSection({ Name = "ANTI-AIM",  Position = "right" })

-- ══════════════════════════════════════════════════════════════════
--  STEP 11 — Elements
--
--  All elements go on a Section (or UserSettings, same API).
--
--  CASE-INSENSITIVE: :AddToggle(), :ADDTOGGLE(), :addtoggle()
--  all work exactly the same. Same for every method.
--
--  ── LABEL (static text row) ──────────────────────────────────────
--    section:AddLabel("Text")
--    section:AddLabel("Line one\nLine two", true)  -- true = word-wrap
--
--  ── TOGGLE ───────────────────────────────────────────────────────
--    label:AddToggle({ Default, Flag, Callback })
--
--  ── SLIDER ───────────────────────────────────────────────────────
--    label:AddSlider({ Min, Max, Default, Rounding, Type, Size,
--                      Flag, Callback, Nums })
--    Nums = { [0]="Auto" }  -- replaces value 0 with "Auto" text
--
--  ── DROPDOWN ─────────────────────────────────────────────────────
--    label:AddDropdown({ Default, Values, Multi, Flag, Callback })
--    Multi = true  → multi-select, Default must be a table
--
--  ── KEYBIND ──────────────────────────────────────────────────────
--    label:AddKeybind({ Default, Blacklist, Flag, Callback })
--
--  ── COLOR PICKER ─────────────────────────────────────────────────
--    label:AddColorPicker({ Default, Flag, Callback })
--    Default = Color3 or hex string "#RRGGBB"
--
--  ── TEXT INPUT ───────────────────────────────────────────────────
--    label:AddInput({ Default, Placeholder, Numeric, Size,
--                     Flag, Callback })
--    Also callable as :AddTextInput() — both names work.
--
--  ── BUTTON ───────────────────────────────────────────────────────
--    section:AddButton({ Icon, Name, Callback, ToolTip })
--    AddButton is on the SECTION directly — NOT on a label.
--    Do NOT chain AddButton after AddLabel. It's a standalone row.
--
--  ── OPTION (sub-row, shown when parent toggle is ON) ─────────────
--    local opt = label:AddOption()
--    opt:AddLabel("Sub item"):AddToggle({...})
--    opt:AddLabel("Sub item"):AddSlider({...})
-- ══════════════════════════════════════════════════════════════════

-- ── Plain label (no elements) ─────────────────────────────────────
MainSection:AddLabel("Ts so skbidi\nfr noi cap", true) -- true = word wrap

-- ── Toggle ────────────────────────────────────────────────────────
local rageLabel = MainSection:AddLabel("Ragebot")

rageLabel:AddToggle({
    Default  = false,          -- starting value
    Flag     = "Ragebot",      -- NeverLose.Flags["Ragebot"] to read it later
    Callback = function(value)
        print("Ragebot:", value)
    end,
})

-- Tooltip on the label row (appears after hovering ~1 second)
rageLabel:ToolTip("Enables the rage aimbot system")

-- ── Toggle with a sub-option ──────────────────────────────────────
local silentAimLabel = MainSection:AddLabel("Silent Aim")

silentAimLabel:AddToggle({
    Default  = false,
    Flag     = "SilentAim",
    Callback = print,
})

-- AddOption() creates a collapsible sub-row (gear icon by default)
-- Only visible when the parent toggle is enabled
local saOption = silentAimLabel:AddOption()
saOption:AddLabel("Perfect Silent Aim"):AddToggle({
    Default  = false,
    Flag     = "PerfectSA",
    Callback = print,
})
saOption:AddLabel("Hide Shot"):AddToggle({
    Default  = false,
    Flag     = "HideShot",
    Callback = print,
})

-- ── Slider ────────────────────────────────────────────────────────
MainSection:AddLabel("Field of View"):AddSlider({
    Min      = 0,
    Max      = 360,
    Default  = 90,
    Rounding = 0,       -- decimal places (0 = integer)
    Type     = "°",     -- unit suffix shown after the number
    Size     = 100,     -- width of the slider bar in pixels
    Flag     = "FOV",
    Callback = function(value)
        print("FOV:", value)
    end,
})

-- Slider with a named value at a specific number:
MainSection:AddLabel("Hit Chance"):AddSlider({
    Min      = 0,
    Max      = 100,
    Default  = 50,
    Type     = "%",
    Size     = 95,
    Flag     = "HitChance",
    Nums     = { [0] = "Auto" },  -- value 0 shows "Auto" instead of "0%"
    Callback = print,
})

-- ── Dropdown (single select) ──────────────────────────────────────
SelectionSection:AddLabel("Target Priority"):AddDropdown({
    Default  = "Highest Damage",
    Values   = { "Highest Damage", "Automatic", "Lowest Damage", "Nearest" },
    Flag     = "TargetPriority",
    Callback = print,
})

-- ── Dropdown (multi select) ───────────────────────────────────────
-- Default must be a TABLE when Multi = true
SelectionSection:AddLabel("Hitboxes"):AddDropdown({
    Default  = { "Head" },
    Multi    = true,
    Values   = { "Head", "Body", "Arms", "Legs", "Feet" },
    Flag     = "Hitboxes",
    Callback = print,
})

-- ── Keybind ───────────────────────────────────────────────────────
OtherSection:AddLabel("Trigger Key"):AddKeybind({
    Default  = "E",
    Blacklist = { "W", "A", "S", "D" },  -- keys the user cannot bind
    Flag     = "TriggerKey",
    Callback = function(key)
        print("New trigger key:", key)
    end,
})

-- ── Color Picker ──────────────────────────────────────────────────
OtherSection:AddLabel("ESP Colour"):AddColorPicker({
    Default  = Color3.fromRGB(255, 0, 0),  -- or hex: "#FF0000"
    Flag     = "ESPColor",
    Callback = function(color)
        print("ESP colour:", color)
    end,
})

-- ── Text Input ────────────────────────────────────────────────────
-- :AddInput() and :AddTextInput() are identical — use either.
OtherSection:AddLabel("Custom Tag"):AddInput({
    Default     = "",
    Placeholder = "Enter tag...",
    Numeric     = false,   -- true = only numbers allowed
    Size        = 100,     -- width in pixels
    Flag        = "CustomTag",
    Callback    = function(text)
        print("Tag changed:", text)
    end,
})

-- ── Button ────────────────────────────────────────────────────────
-- IMPORTANT: AddButton is called on the SECTION, not on a label.
-- Do NOT do:  section:AddLabel("X"):AddButton(...)  ← WRONG
-- Do:         section:AddButton({...})              ← CORRECT

AntiAimSection:AddButton({
    Icon     = "arrow-rotate-right",   -- built-in icon name
    Name     = "Reset Anti-Aim",
    Callback = function()
        print("Anti-aim reset!")
    end,
    ToolTip  = "Resets all anti-aim settings to default",  -- optional
})

AntiAimSection:AddButton({
    Icon     = "discord",
    Name     = "Discord",
    Callback = function()
        print("Opening discord...")
    end,
})

-- ── Anti-Aim section elements ──────────────────────────────────────
local aaLabel = AntiAimSection:AddLabel("Enabled")
aaLabel:AddToggle({ Default = false, Flag = "AA", Callback = print })
aaLabel:AddOption():AddLabel("Resolver"):AddToggle({
    Default = false, Callback = print,
})

AntiAimSection:AddLabel("Pitch"):AddDropdown({
    Default = "Down",
    Values  = { "Down", "Center", "Up", "Fake Up", "Fake Down" },
    Flag    = "Pitch",
})

AntiAimSection:AddLabel("Yaw"):AddDropdown({
    Default = "Backwards",
    Values  = { "Backwards", "Left", "Right", "Forwards" },
    Flag    = "Yaw",
})

-- ══════════════════════════════════════════════════════════════════
--  STEP 12 — UserSettings
--
--  window.UserSettings is a special section that opens when you
--  click the account area at the bottom-left of the window.
--  Use it exactly like a normal section — same API.
--
--  "Icon Size" and "Icon Draggable" are added automatically when
--  you call window:AttachMenuIcon(). Don't add them manually.
-- ══════════════════════════════════════════════════════════════════

window.UserSettings:AddLabel("Menu Keybind"):AddKeybind({
    Default  = "RightControl",
    Callback = function(key)
        -- IMPORTANT: update window.Keybind so FireKeybind tracks it
        window.Keybind = key
        Logging.new("ps4-touchpad", "Keybind changed to " .. tostring(key), 5)
    end,
})

window.UserSettings:AddLabel("Menu Scale"):AddDropdown({
    Default  = "Default",
    Values   = { "Default", "Large", "Mobile", "Small" },
    Callback = function(v)
        window:SetSize(NeverLose.Scales[v])
        Logging.new("crop", "Scale changed to " .. v, 5)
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
        Logging.new("discord", "Copied discord invite link", 5)
    end,
})

-- ══════════════════════════════════════════════════════════════════
--  STEP 13 — Reading flags
--
--  Any element with a Flag = "..." can be read back at any time:
--    NeverLose.Flags["FlagName"]:GetValue()
--    NeverLose.Flags["FlagName"]:SetValue(newValue)
-- ══════════════════════════════════════════════════════════════════

-- Example: read ragebot flag in a loop
task.spawn(function()
    while true do task.wait(0.1)
        if NeverLose.Flags["Ragebot"] and NeverLose.Flags["Ragebot"]:GetValue() then
            -- ragebot is on, do something
        end
    end
end)

-- ══════════════════════════════════════════════════════════════════
--  STEP 14 — Notifications and Logs
-- ══════════════════════════════════════════════════════════════════

-- Popup notification (top-right)
Notification.new({
    Title    = "NeverLose",
    Content  = "Script loaded successfully.",
    Duration = 5,           -- seconds before it disappears
})

-- Logger entry (left-side strip)
-- Logging.new(iconName, message, duration)
Logging.new("crosshairs", "Hit target for 97 damage", 10)
Logging.new("crosshairs-slash", "Missed shot — prediction error", 10)

-- ══════════════════════════════════════════════════════════════════
--  STEP 15 — Window account info (optional)
--
--  Fills the bottom-left user card in the window.
-- ══════════════════════════════════════════════════════════════════

window:SetAccount({
    Profile  = NeverLose.UserProfile,       -- auto-fetched player headshot
    Username = game.Players.LocalPlayer.DisplayName,
    Expires  = "Lifetime",                  -- any string, e.g. "30 days"
})

-- ══════════════════════════════════════════════════════════════════
--  STEP 16 — Indicator + Watermark loop demo
-- ══════════════════════════════════════════════════════════════════

HC:SetRender(true)

while true do
    task.wait(3)
    Watermark:SetRender(true)
    HC:SetColor("Red");   HC:SetText("FL")

    task.wait(3)
    Watermark:SetRender(false)
    HC:SetColor("Green"); HC:SetText("AUTO")

    task.wait(3)
    Watermark:SetRender(true)
    HC:SetColor("White"); HC:SetText("HC")

    task.wait(1)
    Watermark:SetRender(false)
    HC:SetRender(false)

    task.wait(1)
    HC:SetRender(true)
end

--[[
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  QUICK REFERENCE — WHAT GOES WHERE

  window                     ← CreateWindow result
  window:AddTab()            ← returns Tab
  window:Watermark()         ← returns Watermark
  window.UserSettings        ← built-in section (same API as Section)
  window:AttachMenuIcon()    ← links MenuIcon to window
  window:SetAccount()        ← fills user card
  window:SetSize()           ← resize window
  window:Set3DRender()       ← toggle 3D surface mode
  window:ToggleInterface()   ← show/hide programmatically
  window.Keybind             ← current keybind string, update this
                               when user changes it

  Tab:AddSection()           ← returns Section
  Tab.Signal                 ← fires when tab is selected/deselected

  Section:AddLabel()         ← returns handle (chainable)
  Section:AddButton()        ← standalone button row (NOT on label)

  handle (from AddLabel):
    :AddToggle()             ← returns ToggleLib
    :AddSlider()             ← returns SliderLib
    :AddDropdown()           ← returns DropdownLib
    :AddKeybind()            ← returns KeybindLib
    :AddColorPicker()        ← returns ColorPickerLib
    :AddInput()              ← returns TextBoxLib  (also :AddTextInput())
    :AddOption()             ← returns sub-section handle
    :ToolTip("text")         ← adds hover tooltip, returns same handle

  All of the above can be called with ANY casing:
    :AddToggle() = :ADDTOGGLE() = :addtoggle() = :AdDtOgGlE()

  NeverLose.Flags["Flag"]
    :GetValue()              ← read current value
    :SetValue(v)             ← set value and fire callback

  NeverLose:FireKeybind()    ← programmatically fire the UI toggle
  NeverLose:AddTheme({})     ← swap theme live at any time

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  COMMON MISTAKES

  ✗  section:AddLabel("X"):AddButton({})
     AddButton is on the section, not a label.
     ✓  section:AddButton({})

  ✗  UITogg:Input(window:ToggleInterface())
     This calls ToggleInterface immediately, passes nil to Input.
     ✓  UITogg:Input()            -- auto fires keybind
     ✓  UITogg:Input(function() window:ToggleInterface() end)

  ✗  window.UserSettings:AddLabel("Icon Size"):AddSlider(...)
     This is added automatically by AttachMenuIcon. Don't duplicate it.

  ✗  Calling AddTab / AddSection AFTER a while loop
     Everything after a blocking while true loop never runs.
     Put all setup BEFORE your main loop.

  ✗  Not updating window.Keybind when user changes it in keybind picker
     FireKeybind reads window.Keybind at call time.
     Always set window.Keybind = key inside the keybind Callback.
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
]]
