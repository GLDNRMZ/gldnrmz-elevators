local Config = {}

-- Prompt style: "bridge" (community_bridge HelpText), "ox_lib" (lib.showTextUI) or "gldnrmz-ui"
Config.TextUI = "bridge"

Config.WaitTime = 2000       -- Minimum time (ms) the screen stays black during a trip
Config.FloorTime = 500       -- Extra ms per floor travelled (lobby to floor 20 = 10 seconds)
Config.MaxTravelTime = 15000 -- Longest a trip can take (ms)
Config.TravelDisplay = true  -- Show the floor display while the screen is black (lifts only, not long-distance teleports)
Config.DefaultRadius = 1.0   -- Interaction radius for floors that don't set their own
Config.ShowLockedFloors = true -- true: locked floors show greyed out with a lock; false: hide them
Config.VersionCheck = true
Config.Debug = false         -- Prints config warnings and every trip to the server console

Config.Text = {
    prompt      = "Use Elevator",
    menuTitle   = "Elevator",
    denied      = "You don't have access to that floor.",
    unavailable = "You can't use the elevator right now.",
}

--[[
Each elevator is a list of floors. Floor fields:
    coords      vector3   (required) where the button is / where you arrive
    heading     number    facing direction on arrival (default 0.0)
    level       string    floor name shown in the menu
    label       string    extra text shown in the menu
    menuFormat  string    "floorTop" (default: level as title) or "labelTop" (label as title)
    prompt      string    help text shown when standing here (default Config.Text.prompt)
    radius      number    interaction radius (default Config.DefaultRadius)
    number      number    floor number used for trip time and the display (default: read from level)
    event       string    client event fired on arrival while the screen is still black,
                          before the teleport (e.g. a map that loads one floor's IPLs at a time)
    eventData   any       passed to that event

Access rules (all optional; a floor with none is open to everyone).
They apply both to using the elevator from a floor and to travelling to it:
    jobs        { [jobName] = minGrade }
    items       { "item_a", "item_b" }   any one of these is enough
    jobAndItem  boolean   when both jobs and items are set:
                          false (default) = a valid job OR an item, true = both
    citizenIDs  { "ABC12345" }           if set, the player's citizen ID must also be listed
    export      { resource = "res", name = "exportName", args = { ... } }
                          asks another resource: exports[res]:exportName(src, ...args) must return true.
                          Only limits travelling TO the floor; anyone already there can still leave.

Example:
    ExampleBuilding = {
        { coords = vector3(100.0, 200.0, 30.0), heading = 90.0, level = "Floor 1", label = "Lobby" },
        {
            coords = vector3(110.0, 210.0, 40.0), heading = 180.0, level = "Floor 2", label = "Offices",
            jobs = { police = 2 },
            items = { "office_key" },
            jobAndItem = true,
        },
    },
]]

Config.Elevators = {
    LosSantosMedical = {
        {
            coords = vector3(90.68, -399.31, 84.4),
            heading = 160.0,
            level = "Floor 7",
            label = "Helipad",
            prompt = "Use Elevator",
            jobs = {
                ["police"] = 0,
                ["ambulance"] = 0,
            },
        },
        {
            coords = vector3(96.86, -419.29, 39.38),
            heading = 340.0,
            level = "Floor 0",
            label = "Ground Floor",
            prompt = "Use Elevator",
            jobs = {
                ["police"] = 0,
                ["ambulance"] = 0,
            },
        },
    },

    SandyShoresMedical1 = {
        {
            coords = vec3(610.28, 2811.37, 52.27),
            heading = 90.0,
            level = "Floor 2",
            label = "Garage Second Floor",
            prompt = "Use Elevator",
            jobs = {
                ["police"] = 0,
                ["ambulance"] = 0,
            },
        },
        {
            coords = vec3(610.4, 2811.55, 41.94),
            heading = 90.0,
            level = "Floor 0",
            label = "Garage Ground Floor",
            prompt = "Use Elevator",
            jobs = {
                ["police"] = 0,
                ["ambulance"] = 0,
            },
        },
    },
    SandyShoresMedical2 = {
        {
            coords = vec3(610.48, 2808.47, 52.27),
            heading = 90.0,
            level = "Floor 2",
            label = "Garage Second Floor",
            prompt = "Use Elevator",
            jobs = {
                ["police"] = 0,
                ["ambulance"] = 0,
            },
        },
        {
            coords = vec3(610.59, 2808.6, 41.94),
            heading = 90.0,
            level = "Floor 0",
            label = "Garage Ground Floor",
            prompt = "Use Elevator",
            jobs = {
                ["police"] = 0,
                ["ambulance"] = 0,
            },
        },
    },

    PaletoBayMedical = {
        {
            coords = vector3(90.68, -399.31, 84.4),
            heading = 160.0,
            level = "Floor 7",
            label = "Helipad",
            prompt = "Use Elevator",
            jobs = {
                ["police"] = 0,
                ["ambulance"] = 0,
            },
        },
        {
            coords = vector3(96.86, -419.29, 39.38),
            heading = 340.0,
            level = "Floor 0",
            label = "Ground Floor",
            prompt = "Use Elevator",
            jobs = {
                ["police"] = 0,
                ["ambulance"] = 0,
            },
        },
    },

    FIB = {
        {
            coords = vector3(136.06, -761.71, 242.15),
            heading = 160.44,
            level = "FIB Offices",
            label = "",
            prompt = "Use Elevator",
            jobs = {
                ["police"] = 0,
                ["fib"] = 0,
                ["doj"] = 0,
            },
        },
        {
            coords = vector3(136.35, -769.74, 45.75),
            heading = 345.78,
            level = "FIB Lobby",
            label = "",
            prompt = "Use Elevator",
            jobs = {
                ["police"] = 0,
                ["fib"] = 0,
                ["doj"] = 0,
            },
        },
    },

    lppd = {
        {
            coords = vec3(-467.21, -1075.27, 25.17 ),
            heading = 1.37,
            level = "LPPD 1st Floor",
            label = "",
            prompt = "Use Elevator",
            jobs = {
                ["police"] = 0,
                ["fib"] = 0,
                ["doj"] = 0,
            },
        },
        {
            coords = vec3(-467.31, -1075.44, 30.05),
            heading = 356.42,
            level = "LPPD 2nd Floor",
            label = "",
            prompt = "Use Elevator",
            jobs = {
                ["police"] = 0,
                ["fib"] = 0,
                ["doj"] = 0,
            },
        },
        {
            coords = vec3(-457.48, -1021.63, 64.61 ),
            heading = 96.98,
            level = "LPPD Roof Access",
            label = "",
            prompt = "Use Elevator",
            jobs = {
                ["police"] = 0,
                ["fib"] = 0,
                ["doj"] = 0,
            },
        },
    },

    PDTRAINING0 = {
        {
            coords = vec3(-458.06, -1067.19, 25.33 ),
            heading = 60.74,
            level = "LSPD Training Office",
            label = "",
            prompt = "Go to Training Center",
            radius = 2.5,
            jobs = {
                ["police"] = 0,
                ["sheriff"] = 0,
                ["ambulance"] = 0,
            },
        },
        {
            coords = vec3(-2041.32, 3176.56, 32.81),
            heading = 237.2,
            level = "Training Center",
            label = "",
            prompt = "Return To MRPD",
            radius = 2.5,
            jobs = {
                ["police"] = 0,
                ["sheriff"] = 0,
                ["ambulance"] = 0,
            },
        },
    },

    Tequilala = {
        {
            coords = vec3(-565.29, 284.61, 85.38),
            heading = 0.0,
            level = "Upper Bar",
            label = "Floor 1",
            prompt = "Use Elevator",
            jobs = {
                ["tequilala"] = 0,
            },
        },
        {
            coords = vec3(-561.65, 289.81, 82.18),
            heading = 180.0,
            level = "Lower Bar",
            label = "Floor 0",
            prompt = "Use Elevator",
            jobs = {
                ["tequilala"] = 0,
            },
        },
    },

    ABC = {
        {
            coords = vec3(-141.46, -620.94, 168.82),
            heading = 275.0,
            level = "ABC Office",
            label = "Floor 21",
            prompt = "Use Elevator",
        },
        {
            coords = vec3(-117.22, -604.59, 36.28),
            heading = 250.0,
            level = "Lobby Entrance",
            label = "Floor 0",
            prompt = "Use Elevator",
        },
    },

    LSGolf = {
        {
            coords = vec3(2505.24, -304.75, 112.39),
            heading = 90.0,
            level = "Rooftop",
            label = "Floor 5",
            prompt = "Use Elevator",
        },
        {
            coords = vec3(2505.24, -304.74, 107.54),
            heading = 90.0,
            level = "Forth Floor",
            label = "Floor 4",
            prompt = "Use Elevator",
        },
        {
            coords = vec3(2505.26, -304.73, 102.69),
            heading = 90.0,
            level = "Third Floor",
            label = "Floor 3",
            prompt = "Use Elevator",
        },
        {
            coords = vec3(2505.25, -304.74, 97.84),
            heading = 90.0,
            level = "Second Floor",
            label = "Floor 2",
            prompt = "Use Elevator",
        },
        {
            coords = vec3(2505.28, -304.72, 92.99),
            heading = 9.0,
            level = "Lobby",
            label = "Floor 1",
            prompt = "Use Elevator",
        },
    },

    Heroin = {
        {
            coords = vector3(509.02, 3099.72, 41.31),
            heading = 51.25,
            level = "Exit Trailer",
            label = "",
            prompt = "Enter",
        },
        {
            coords = vector3(482.4, -2623.8, -49.06),
            heading = 176.97,
            level = "Enter Trailer",
            label = "",
            prompt = "Exit",
        },
    },

    PDtraininghouse = {
        {
            coords = vec3(-2016.53, 3214.17, 33.34),
            heading = 239.34,
            level = "Exit House",
            label = "",
            prompt = "Enter",
            jobs = {
                ["police"] = 0,
                ["sheriff"] = 0,
                ["ambulance"] = 0,
            },
        },
        {
            coords = vec3(346.48, -1013.24, -99.2),
            heading = 3.66,
            level = "Enter House",
            label = "",
            prompt = "Exit",
            jobs = {
                ["police"] = 0,
                ["sheriff"] = 0,
                ["ambulance"] = 0,
            },
        },
    },

}

-- Von Crastenburg hotel (cfx_gn_von_hotel_rockford): 4 elevator shafts, lobby + 7 floors.
-- The map only keeps one floor's interior loaded, so every stop fires its loadFloor event
-- (0 = lobby, 1-7 = floor) before you're moved there.
-- Floors 1-7 only open for people who rent or hold a key to a room on that floor
-- (gldnrmz-apartments building 1; on-duty jobs in its Config.FloorAccess get in anywhere).
-- The lobby is open to everyone.
do
    local HOTEL_EVENT = 'cfx_gn_von_hotel:loadFloor'
    local FIRST_FLOOR_Z, FLOOR_HEIGHT = 47.79, 4.0
    -- Headings face out of the lift. Upper floors measured in game (lifts 1-2 face 308, 3-4 face 129);
    -- lobby worked out the same way (each pair faces the pair across the hall).
    local shafts = {
        { lobby = vec3(-1196.69, -173.20, 39.3), lobbyHeading = 241.7, floor = vec2(-1203.107, -190.874), heading = 308.12 },
        { lobby = vec3(-1195.37, -170.59, 39.3), lobbyHeading = 241.7, floor = vec2(-1204.836, -188.378), heading = 308.12 },
        { lobby = vec3(-1189.12, -173.94, 39.3), lobbyHeading = 61.7,  floor = vec2(-1199.180, -184.081), heading = 128.75 },
        { lobby = vec3(-1190.58, -176.50, 39.3), lobbyHeading = 61.7,  floor = vec2(-1197.489, -186.582), heading = 128.75 },
    }

    for i, shaft in ipairs(shafts) do
        local floors = {
            {
                coords = shaft.lobby, heading = shaft.lobbyHeading, radius = 1.5,
                level = "Lobby", label = "Ground floor",
                event = HOTEL_EVENT, eventData = 0,
            },
        }
        for n = 1, 7 do
            floors[#floors + 1] = {
                coords = vec3(shaft.floor.x, shaft.floor.y, FIRST_FLOOR_Z + (n - 1) * FLOOR_HEIGHT),
                heading = shaft.heading, radius = 1.5,
                level = ("Floor %d"):format(n), label = "",
                event = HOTEL_EVENT, eventData = n,
                export = { resource = "gldnrmz-apartments", name = "canEnterFloor", args = { 1, n } },
            }
        end
        Config.Elevators["VonCrastenburg" .. i] = floors
    end
end

-- Wiwang hotel (map_wiwang_hotel): one lift, lobby + 20 floors, 3.80 m apart.
-- The map loads each floor's interior by itself when you arrive, so no event is needed.
-- Its own elevators.lua is turned off in its fxmanifest so there's only one prompt.
-- Floors 1-20 only open for people who rent or hold a key to a room on that floor
-- (gldnrmz-apartments building 2; on-duty jobs in its Config.FloorAccess get in anywhere).
do
    local floors = {
        { coords = vec3(-819.82, -699.8, 28.07), heading = 90.22, radius = 1.5, level = "Lobby", label = "Ground floor" },
    }
    local stops = {
        { -824.11, -717.47, 41.57, 223.66 }, { -824.11, -717.47, 45.36, 221.24 }, { -824.10, -717.47, 49.16, 221.29 },
        { -824.09, -717.47, 52.96, 221.34 }, { -824.08, -717.47, 56.76, 221.75 }, { -824.07, -717.48, 60.56, 220.95 },
        { -824.06, -717.48, 64.36, 221.71 }, { -824.06, -717.48, 68.16, 221.38 }, { -824.32, -717.23, 71.97, 223.36 },
        { -824.27, -717.32, 75.77, 221.08 }, { -824.20, -717.39, 79.57, 220.42 }, { -824.12, -717.46, 83.37, 223.31 },
        { -824.05, -717.53, 87.17, 219.96 }, { -824.05, -717.54, 90.96, 219.93 }, { -824.04, -717.54, 94.76, 220.04 },
        { -823.97, -717.61, 98.57, 219.73 }, { -823.96, -717.62, 102.36, 219.90 }, { -823.95, -717.62, 106.16, 220.07 },
        { -823.88, -717.69, 109.97, 219.83 }, { -823.81, -717.77, 113.77, 218.50 },
    }
    for n, stop in ipairs(stops) do
        floors[#floors + 1] = {
            coords = vec3(stop[1], stop[2], stop[3]), heading = stop[4], radius = 1.5,
            level = ("Floor %d"):format(n), label = "",
            export = { resource = "gldnrmz-apartments", name = "canEnterFloor", args = { 2, n } },
        }
    end
    Config.Elevators.Wiwang = floors
end

return Config
