--[[
    Map Sweepers - Co-op NPC Shooter Gamemode for Garry's Mod by "Octantis Addons" (consisting of MerekiDor & JonahSoldier)
    Copyright (C) 2025 MerekiDor
    This program is free software: you can redistribute it and/or modify
    it under the terms of the GNU General Public License as published by
    the Free Software Foundation, either version 3 of the License, or
    (at your option) any later version.
    This program is distributed in the hope that it will be useful,
    but WITHOUT ANY WARRANTY; without even the implied warranty of
    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
    GNU General Public License for more details.
    You should have received a copy of the GNU General Public License
    along with this program. If not, see https://www.gnu.org/licenses/.
    See the full GNU GPL v3 in the LICENSE file.
    Contact E-Mail: merekidorian@gmail.com
--]]
local class = {}
class.orderIndex = 999999991  -- Changed to a new index to avoid conflict
jcms.class_Add("drone_engineer", class, true)

-- Pathfinder Armor (copied from engineer)
class.mdl = "models/konnie/asapgaming/destiny2/wovenfiresmith.mdl"
class.footstepSfx = "NPC_MetroPolice.RunFootstep"

class.health = 65
class.shield = 60
class.shieldRegen = 4
class.shieldDelay = 6

class.damage = 1
class.hurtMul = 1
class.hurtReduce = 1
class.speedMul = 1

function class.OnSpawn(ply)
    ply:Give("weapon_physcannon", false)
    ply:Give("weapon_drr_repairtool", false)
    ply:Give("weapon_drr_fuelcan", false)
    ply:Give("weapon_drr_menu", false)
    ply:Give("weapon_drr_radar", false)
    ply:Give("weapon_drr_remote", false)
end

-- Cost offset behaviours (based on engineer, with added discounts)
class.drone_discounts = {
    [jcms.SPAWNCAT_TURRETS] = 0.6,
    [jcms.SPAWNCAT_SUPPLIES] = 0.6,
    [jcms.SPAWNCAT_UTILITY] = 0.6
}

class.drone_cooldowns = {
    [jcms.SPAWNCAT_TURRETS] = 0.6,
    [jcms.SPAWNCAT_SUPPLIES] = 0.6,
    [jcms.SPAWNCAT_UTILITY] = 0.6
}

function class.getCostMult(orderData)
    return class.drone_discounts[orderData.category] or 1
end

function class.getCoolDownMult(orderData)
    return class.drone_cooldowns[orderData.category] or 1
end

if CLIENT then
    class.stats = {
        offensive = "1",
        resistance = "-1",
        mobility = "0"
    }
end