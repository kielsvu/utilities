getgenv().Config = {
    SelectTeam = "Marines", -- "Marines"
    Mode = "Skill", -- "FruitInstantKill": M1 Pain/Kitsune
    TweenSpeed = 220,
    LowHp = 4000,
    WebhookURL = "https://discord.com/api/webhooks/1578973120629309561/CDJbbibP8H3ThNQMmiq6TD32DDDkT_vA3hCV5LRWO6vrPWLCoY0fQ0-l9exokjks9vCE",
    UsePortalC = true,
    InstallTpGravity = true,
    BoostFPS = false,
    AutoV3 = true,
    AutoV4 = true,
    UseM1 = true,
    UseM1Gun = true,
    Region = "Singapore",
    SkipRace = {"Fishman", "Draco"},
    IgnoredFruits = {
        ["Portal"] = false,
        ["Kitsune"] = false,
        ["Dragon"] = false,
        ["Tiger"] = false,
        ["T-Rex"] = false,
        ["Mammoth"] = false,
        ["Yeti"] = false,
        ["Buddha"] = false,
        ["Control"] = false,
        ["Dough"] = false,
        ["Pain"] = false,
        ["Gas"] = false,
    },
    Skills = {
        ["Fruit"] = {
            ["Enable"] = true,
            ["Z"] = {["Enable"] = false,  ["HoldTime"] = 0.06, ["Priority"] = 0},
            ["X"] = {["Enable"] = false,  ["HoldTime"] = 0.06, ["Priority"] = 0},
            ["C"] = {["Enable"] = false, ["HoldTime"] = 0.06, ["Priority"] = 0},
            ["V"] = {["Enable"] = false, ["HoldTime"] = 0.06, ["Priority"] = 0},
            ["F"] = {["Enable"] = false, ["HoldTime"] = 0.06, ["Priority"] = 0},
        },
        ["Sword"] = {
            ["Enable"] = true,
            ["Z"] = {["Enable"] = true,  ["HoldTime"] = 0.5, ["Priority"] = 4},
            ["X"] = {["Enable"] = true,  ["HoldTime"] = 0.5, ["Priority"] = 5},
        },
        ["Melee"] = {
            ["Enable"] = true,
            ["Z"] = {["Enable"] = true,  ["HoldTime"] = 0.5, ["Priority"] = 3},
            ["X"] = {["Enable"] = true,  ["HoldTime"] = 0.5, ["Priority"] = 2},
            ["C"] = {["Enable"] = true,  ["HoldTime"] = 0.5, ["Priority"] = 1},
        },
        ["Gun"] = {
            ["Enable"] = true,
            ["Z"] = {["Enable"] = true,  ["HoldTime"] = 0.5, ["Priority"] = 7},
            ["X"] = {["Enable"] = true,  ["HoldTime"] = 0.5, ["Priority"] = 6},
        },
    }
}
loadstring(request({Url="https://api.luaw.dev/files/v2/loaders/6abf01b1c8e47a98bea6e0e6bd740ed2.lua",Headers={["User-Agent"]="R"}}).Body)()
