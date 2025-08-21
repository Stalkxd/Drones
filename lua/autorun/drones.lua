hook.Add("MapSweepersReady", "dorneman_sweep", function()
    if SERVER then
        util.AddNetworkString("DroneOrderDenied")
        RunConsoleCommand("dronesrewrite_ai_noattackplayers", "1")
        RunConsoleCommand("dronesrewrite_ai_noattackdrones", "1")
        RunConsoleCommand("dronesrewrite_admin_ignore", "1")
       

        -- Дроны в jcms.SPAWNCAT_TURRETS
        jcms.orders.Artillery = {
            category = jcms.SPAWNCAT_TURRETS,
            cost = 1500,
            cooldown = 300,
            slotPos = 1,
            argparser = "turret",
            func = function(ply, pos, angle)
                local playerClass = ply:GetNWString("jcms_class")
                if playerClass ~= "drone_engineer" then
                    net.Start("DroneOrderDenied")
                    net.Send(ply)
                    return
                end
                local artillery = ents.Create("dronesrewrite_artillery")
                artillery:SetPos(pos)
                artillery:Spawn()
                artillery:SetAngles(angle)
                local mins = artillery:OBBMins()
                mins.x = 0
                mins.y = 0
                mins.z = -mins.z
                artillery:SetPos(pos + mins)
                artillery.jcms_owner = ply
                local ed = EffectData()
                ed:SetColor(jcms.util_colorIntegerJCorp)
                ed:SetFlags(0)
                ed:SetEntity(artillery)
                util.Effect("jcms_spawneffect", ed)
                if CPPI then
                    artillery:CPPISetOwner( game.GetWorld() )
                end
            end
        }
        jcms.orders.Stormtrooper = {
            category = jcms.SPAWNCAT_TURRETS,
            cost = 1000,
            cooldown = 300,
            slotPos = 2,
            argparser = "turret",
            func = function(ply, pos, angle)
                local playerClass = ply:GetNWString("jcms_class")
                if playerClass ~= "drone_engineer" then
                    net.Start("DroneOrderDenied")
                    net.Send(ply)
                    return
                end
                local stormtrooper = ents.Create("dronesrewrite_stormtrooper")
                stormtrooper:SetPos(pos)
                stormtrooper:Spawn()
                stormtrooper:SetAngles(angle)
                local mins = stormtrooper:OBBMins()
                mins.x = 0
                mins.y = 0
                mins.z = -mins.z
                stormtrooper:SetPos(pos + mins)
                stormtrooper.jcms_owner = ply
                local ed = EffectData()
                ed:SetColor(jcms.util_colorIntegerJCorp)
                ed:SetFlags(0)
                ed:SetEntity(stormtrooper)
                util.Effect("jcms_spawneffect", ed)
                if CPPI then
                    stormtrooper:CPPISetOwner( game.GetWorld() )
                end
            end
        }
        jcms.orders.Walkart = {
            category = jcms.SPAWNCAT_TURRETS,
            cost = 4500,
            cooldown = 300,
            slotPos = 3,
            argparser = "turret",
            func = function(ply, pos, angle)
                local playerClass = ply:GetNWString("jcms_class")
                if playerClass ~= "drone_engineer" then
                    net.Start("DroneOrderDenied")
                    net.Send(ply)
                    return
                end
                local walkart = ents.Create("dronesrewrite_walkart")
                walkart:SetPos(pos)
                walkart:Spawn()
                walkart:SetAngles(angle)
                local mins = walkart:OBBMins()
                mins.x = 0
                mins.y = 0
                mins.z = -mins.z
                walkart:SetPos(pos + mins)
                walkart.jcms_owner = ply
                local ed = EffectData()
                ed:SetColor(jcms.util_colorIntegerJCorp)
                ed:SetFlags(0)
                ed:SetEntity(walkart)
                util.Effect("jcms_spawneffect", ed)
                if CPPI then
                    walkart:CPPISetOwner( game.GetWorld() )
                end
            end
        }
        jcms.orders.Drrwalker = {
            category = jcms.SPAWNCAT_TURRETS,
            cost = 2000,
            cooldown = 300,
            slotPos = 4,
            argparser = "turret",
            func = function(ply, pos, angle)
                local playerClass = ply:GetNWString("jcms_class")
                if playerClass ~= "drone_engineer" then
                    net.Start("DroneOrderDenied")
                    net.Send(ply)
                    return
                end
                local drrwalker = ents.Create("dronesrewrite_drrwalker")
                drrwalker:SetPos(pos)
                drrwalker:Spawn()
                drrwalker:SetAngles(angle)
                local mins = drrwalker:OBBMins()
                mins.x = 0
                mins.y = 0
                mins.z = -mins.z
                drrwalker:SetPos(pos + mins)
                drrwalker.jcms_owner = ply
                local ed = EffectData()
                ed:SetColor(jcms.util_colorIntegerJCorp)
                ed:SetFlags(0)
                ed:SetEntity(drrwalker)
                util.Effect("jcms_spawneffect", ed)
                if CPPI then
                    drrwalker:CPPISetOwner( game.GetWorld() )
                end
            end
        }
        jcms.orders.Rgundr = {
            category = jcms.SPAWNCAT_TURRETS,
            cost = 600,
            cooldown = 300,
            slotPos = 5,
            argparser = "turret",
            func = function(ply, pos, angle)
                local playerClass = ply:GetNWString("jcms_class")
                if playerClass ~= "drone_engineer" then
                    net.Start("DroneOrderDenied")
                    net.Send(ply)
                    return
                end
                local rgundr = ents.Create("dronesrewrite_rgundr")
                rgundr:SetPos(pos)
                rgundr:Spawn()
                rgundr:SetAngles(angle)
                local mins = rgundr:OBBMins()
                mins.x = 0
                mins.y = 0
                mins.z = -mins.z
                rgundr:SetPos(pos + mins)
                rgundr.jcms_owner = ply
                local ed = EffectData()
                ed:SetColor(jcms.util_colorIntegerJCorp)
                ed:SetFlags(0)
                ed:SetEntity(rgundr)
                util.Effect("jcms_spawneffect", ed)
                if CPPI then
                    rgundr:CPPISetOwner( game.GetWorld() )
                end
            end
        }
        jcms.orders.Dxl = {
            category = jcms.SPAWNCAT_TURRETS,
            cost = 800,
            cooldown = 300,
            slotPos = 6,
            argparser = "turret",
            func = function(ply, pos, angle)
                local playerClass = ply:GetNWString("jcms_class")
                if playerClass ~= "drone_engineer" then
                    net.Start("DroneOrderDenied")
                    net.Send(ply)
                    return
                end
                local dxl = ents.Create("dronesrewrite_dxl")
                dxl:SetPos(pos)
                dxl:Spawn()
                dxl:SetAngles(angle)
                local mins = dxl:OBBMins()
                mins.x = 0
                mins.y = 0
                mins.z = -mins.z
                dxl:SetPos(pos + mins)
                dxl.jcms_owner = ply
                local ed = EffectData()
                ed:SetColor(jcms.util_colorIntegerJCorp)
                ed:SetFlags(0)
                ed:SetEntity(dxl)
                util.Effect("jcms_spawneffect", ed)
                if CPPI then
                    dxl:CPPISetOwner( game.GetWorld() )
                end
            end
        }
        jcms.orders.Warriordr = {
            category = jcms.SPAWNCAT_TURRETS,
            cost = 1300,
            cooldown = 300,
            slotPos = 7,
            argparser = "turret",
            func = function(ply, pos, angle)
                local playerClass = ply:GetNWString("jcms_class")
                if playerClass ~= "drone_engineer" then
                    net.Start("DroneOrderDenied")
                    net.Send(ply)
                    return
                end
                local warriordr = ents.Create("dronesrewrite_warriordr")
                warriordr:SetPos(pos)
                warriordr:Spawn()
                warriordr:SetAngles(angle)
                local mins = warriordr:OBBMins()
                mins.x = 0
                mins.y = 0
                mins.z = -mins.z
                warriordr:SetPos(pos + mins)
                warriordr.jcms_owner = ply
                local ed = EffectData()
                ed:SetColor(jcms.util_colorIntegerJCorp)
                ed:SetFlags(0)
                ed:SetEntity(warriordr)
                util.Effect("jcms_spawneffect", ed)
                if CPPI then
                    warriordr:CPPISetOwner( game.GetWorld() )
                end
            end
        }
        -- Припасы в jcms.SPAWNCAT_SUPPLIES
        jcms.orders.Fuelstation = {
            category = jcms.SPAWNCAT_UTILITY,
            cost = 500,
            cooldown = 300,
            slotPos = 6,
            argparser = "vehicle",
            func = function(ply, pos, angle)
                local playerClass = ply:GetNWString("jcms_class")
                if playerClass ~= "drone_engineer" then
                    net.Start("DroneOrderDenied")
                    net.Send(ply)
                    return
                end
                local station = ents.Create("prop_physics")
                station:SetPos(pos)
                station:SetAngles(Angle(0, 0, 0))
                station:SetModel("models/props_wasteland/gaspump001a.mdl")
                station:Spawn()
                station:Activate()
                local fuelstation = ents.Create("dronesrewrite_fuelstation")
                fuelstation.Station = station
                fuelstation:SetPos(pos)
                fuelstation:Spawn()
                fuelstation:Activate()
                fuelstation:SetAngles(angle)
                local mins = fuelstation:OBBMins()
                mins.x = 0
                mins.y = 0
                mins.z = -mins.z + 30
                fuelstation:SetPos(pos + mins)
                fuelstation.jcms_owner = ply
                constraint.Rope(station, fuelstation, 0, 0, Vector(0, -18, 57), Vector(0, 0, 0), 0, 150, 0, 1, "cable/cable2", false)
                local ed = EffectData()
                ed:SetColor(jcms.util_colorIntegerJCorp)
                ed:SetFlags(0)
                ed:SetEntity(fuelstation)
                util.Effect("jcms_spawneffect", ed)
                if CPPI then
                    fuelstation:CPPISetOwner( game.GetWorld() )
                    station:CPPISetOwner( game.GetWorld() )
                end
            end
        }
        -- Необходимые инструменты в jcms.SPAWNCAT_UTILITY
        jcms.orders.Repairtool = {
            category = jcms.SPAWNCAT_UTILITY,
            cost = 750,
            cooldown = 300,
            slotPos = 1,
            argparser = "vehicle",
            func = function(ply, pos, angle)
                local playerClass = ply:GetNWString("jcms_class")
                if playerClass ~= "drone_engineer" then
                    net.Start("DroneOrderDenied")
                    net.Send(ply)
                    return
                end
                local repairtool = ents.Create("weapon_drr_repairtool")
                repairtool:SetPos(pos)
                repairtool:Spawn()
                repairtool:SetAngles(angle)
                local mins = repairtool:OBBMins()
                mins.x = 0
                mins.y = 0
                mins.z = -mins.z + 30
                repairtool:SetPos(pos + mins)
                repairtool.jcms_owner = ply
                local ed = EffectData()
                ed:SetColor(jcms.util_colorIntegerJCorp)
                ed:SetFlags(0)
                ed:SetEntity(repairtool)
                util.Effect("jcms_spawneffect", ed)
                if CPPI then
                    repairtool:CPPISetOwner( game.GetWorld() )
                end
            end
        }
        jcms.orders.Fuelcan = {
            category = jcms.SPAWNCAT_UTILITY,
            cost = 750,
            cooldown = 300,
            slotPos = 2,
            argparser = "vehicle",
            func = function(ply, pos, angle)
                local playerClass = ply:GetNWString("jcms_class")
                if playerClass ~= "drone_engineer" then
                    net.Start("DroneOrderDenied")
                    net.Send(ply)
                    return
                end
                local fuelcan = ents.Create("weapon_drr_fuelcan")
                fuelcan:SetPos(pos)
                fuelcan:Spawn()
                fuelcan:SetAngles(angle)
                local mins = fuelcan:OBBMins()
                mins.x = 0
                mins.y = 0
                mins.z = -mins.z + 30
                fuelcan:SetPos(pos + mins)
                fuelcan.jcms_owner = ply
                local ed = EffectData()
                ed:SetColor(jcms.util_colorIntegerJCorp)
                ed:SetFlags(0)
                ed:SetEntity(fuelcan)
                util.Effect("jcms_spawneffect", ed)
                if CPPI then
                    fuelcan:CPPISetOwner( game.GetWorld() )
                end
            end
        }
        jcms.orders.Menu = {
            category = jcms.SPAWNCAT_UTILITY,
            cost = 750,
            cooldown = 300,
            slotPos = 3,
            argparser = "vehicle",
            func = function(ply, pos, angle)
                local playerClass = ply:GetNWString("jcms_class")
                if playerClass ~= "drone_engineer" then
                    net.Start("DroneOrderDenied")
                    net.Send(ply)
                    return
                end
                local menu = ents.Create("weapon_drr_menu")
                menu:SetPos(pos)
                menu:Spawn()
                menu:SetAngles(angle)
                local mins = menu:OBBMins()
                mins.x = 0
                mins.y = 0
                mins.z = -mins.z + 30
                menu:SetPos(pos + mins)
                menu.jcms_owner = ply
                local ed = EffectData()
                ed:SetColor(jcms.util_colorIntegerJCorp)
                ed:SetFlags(0)
                ed:SetEntity(menu)
                util.Effect("jcms_spawneffect", ed)
                if CPPI then
                    menu:CPPISetOwner( game.GetWorld() )
                end
            end
        }
        jcms.orders.Radar = {
            category = jcms.SPAWNCAT_UTILITY,
            cost = 750,
            cooldown = 300,
            slotPos = 4,
            argparser = "vehicle",
            func = function(ply, pos, angle)
                local playerClass = ply:GetNWString("jcms_class")
                if playerClass ~= "drone_engineer" then
                    net.Start("DroneOrderDenied")
                    net.Send(ply)
                    return
                end
                local radar = ents.Create("weapon_drr_radar")
                radar:SetPos(pos)
                radar:Spawn()
                radar:SetAngles(angle)
                local mins = radar:OBBMins()
                mins.x = 0
                mins.y = 0
                mins.z = -mins.z + 30
                radar:SetPos(pos + mins)
                radar.jcms_owner = ply
                local ed = EffectData()
                ed:SetColor(jcms.util_colorIntegerJCorp)
                ed:SetFlags(0)
                ed:SetEntity(radar)
                util.Effect("jcms_spawneffect", ed)
                if CPPI then
                    radar:CPPISetOwner( game.GetWorld() )
                end
            end
        }
        jcms.orders.Console = {
            category = jcms.SPAWNCAT_UTILITY,
            cost = 750,
            cooldown = 300,
            slotPos = 5,
            argparser = "vehicle",
            func = function(ply, pos, angle)
                local playerClass = ply:GetNWString("jcms_class")
                if playerClass ~= "drone_engineer" then
                    net.Start("DroneOrderDenied")
                    net.Send(ply)
                    return
                end
                local console = ents.Create("dronesrewrite_console")
                console:SetPos(pos)
                console:Spawn()
                console:SetAngles(angle)
                local mins = console:OBBMins()
                mins.x = 0
                mins.y = 0
                mins.z = -mins.z + 30
                console:SetPos(pos + mins)
                console.jcms_owner = ply
                local ed = EffectData()
                ed:SetColor(jcms.util_colorIntegerJCorp)
                ed:SetFlags(0)
                ed:SetEntity(console)
                util.Effect("jcms_spawneffect", ed)
                if CPPI then
                    console:CPPISetOwner( game.GetWorld() )
                end
            end
        }
    end
end)
if CLIENT then
    RunConsoleCommand("dronesrewrite_cl_nomessage", "1")

    net.Receive("DroneOrderDenied", function()
        chat.AddText(Color(255, 0, 0), "[ DRONE ORDER ] ", Color(255, 255, 255), language.GetPhrase("jcms.ordersa"))
    end)
end