Config = Config or {}

-- Active preset enforced for all connected players ('off' | 'clean' | 'subtle' | 'default').
--   'off'     -> Completely removes light dots (0.0) while boosting LEDs & sirens for crisp visuals
--   'clean'   -> Shrinks light dots to a tiny pinpoint (0.12) while keeping faint glow on traffic lights & boats
--   'subtle'  -> Softens stock light dots (~40% size) for a semi-vanilla feel
--   'default' -> Leaves / restores each player's original GTA V or graphic pack settings
Config.DefaultPreset = 'off'

-- Optional forced periodic re-apply interval in milliseconds.
-- Keep at 0 for maximum efficiency (relies on events + StateCheckIntervalMs below).
Config.ReapplyIntervalMs = 0

-- Lightweight transition & drift check interval in milliseconds (stays at 0.00 ms in resmon).
-- Automatically re-applies the active preset only if the player enters/exits an interior,
-- finishes a cutscene, or another script/engine resets visualsettings. Set to 0 to disable.
Config.StateCheckIntervalMs = 2000

-- When true, preset emissive brightness will never lower higher values already set by
-- a player's client graphic pack (such as NVE, VisualV, or RadianceV).
Config.PreserveHigherEmissive = true
