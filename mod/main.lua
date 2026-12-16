local radius = 1800 -- game units
local maxDamage = 4096
local fullRadius = 900
local alertRadius = 14000
mod.setting("wide_alert",true,{label="Explosion hearing covers full view distance"})
local fleeKeys={}
local function register(id,label)
    local key="flee_"..id
    fleeKeys[id]=key
    mod.setting(key,true,{label="Force flee - "..label})
end
register("allosaurus","Allosaurus")
register("amargasaurus","Amargasaurus")
register("ankylosaurus","Ankylosaurus")
register("brachiosaurus","Brachiosaurus")
register("carnotaurus","Carnotaurus")
register("ceratosaurus","Ceratosaurus")
register("chasmosaurus","Chasmosaurus")
register("coelophysis","Coelophysis")
register("dilophosaurus","Dilophosaurus")
register("dimetrodon","Dimetrodon")
register("dimorphodon","Dimorphodon")
register("gallimimus","Gallimimus")
register("gigantoraptor","Gigantoraptor")
register("iguanodon","Iguanodon")
register("moschops","Moschops")
register("oviraptor","Oviraptor")
register("pachycephalosaurus","Pachycephalosaurus")
register("parasaurolophus","Parasaurolophus")
register("pteranodon","Pteranodon")
register("spinosaurus","Spinosaurus")
register("stegosaurus","Stegosaurus")
register("troodon","Troodon")
register("trex","T-Rex")
register("utahraptor","Utahraptor")
register("velociraptor","Velociraptor")

local active = {}

local function selected(n)
    if not n or n < 0 then return false end
    local s = player.slot(n)
    return s and s.id == "m79_launcher"
end

local tag = "m79_orb"
local fxTag = "m79_plume"
local lifetime = 3.5
-- Only the detonation frame can affect the hunter. Use the existing FX
-- handle because player.setHealth only accepts positive health.
local function checkHunter(p,c)
    if not player.exists() or not player.alive() or world.god() then return end
    local x,y,z=player.eye()
    local _,feet=player.pos()
    local height=math.max(feet,math.min(y,p.y))
    if (p.x-x)^2+(p.y-height)^2+(p.z-z)^2 > fullRadius^2 then return end
    c.tame=false
    c.canKillHunter=true
    c:attackHunter(true)
    if c.valid then
        c.canKillHunter=false
        c.tame=true
        c.ai=false
        c.anim=0
        c.animTime=0
    end
end
local function startFX(p)
    local c=world.spawn(fxTag,p.x,p.z,0)
    if not c then print("M79: no free slot for plume"); return end
    p.body=c
    c.ai=false
    c.tame=true
    c.canKillHunter=false
    c.armor=0
    c.sight,c.smell,c.hearing=0,0,0
    c.scale=1
    c.x,c.y,c.z=p.x,p.y,p.z
    c.anim=0
    c.animTime=0
    checkHunter(p,c)
end
local function release(p)
    local c=p.body
    if c and c.valid then c:remove() end
    p.body=nil
end
local function reset()
    for _,p in ipairs(active) do release(p) end
    active={}

end
on("hunt_start", reset)
on("hunt_end", reset)
on("unload", reset)
local function sync(p)
    local c=p.body
    if c and c.valid then
        c.x,c.y,c.z=p.x,p.y,p.z
        local horizontal=math.sqrt(p.vx*p.vx+p.vz*p.vz)
        local tilt=math.deg(math.atan(p.vy/math.max(horizontal,0.001)))
        c.animTime=(19+tilt/5)/30
    end
end
-- Noise events have no slot field. Check the equipped item at emission.
on("noise", function(e)
    if selected(player.weapon()) then e.cancelled = true end
end)
on("hit", function(e)
    if selected(e.weapon) then e.cancelled = true end
end)
on("shot", function(e)
    if not selected(e.weapon) or not player.alive() then return end
    sound.play("m79pop.wav",0.9)
    local x,y,z=player.eye()
    local dx,dz=player.forward()
    local a=math.rad(player.pitch())
    local speed=9200
    local body=world.spawn(tag,x,z,player.yaw())
    if body then
        body.ai=false
        body.tame=true
        body.canKillHunter=false
        body.armor=0
        body.scale=1
        body.anim=0
    end
    local p={body=body,x=x,y=y-12,z=z,vx=dx*speed*math.cos(a),
             vy=speed*math.sin(a),vz=dz*speed*math.cos(a),age=0}
    active[#active+1]=p
    sync(p)
end)
local function carrier(id)
    return id==tag or id==fxTag or id=="arc_orb" or id=="arc_plume"
end
local function advance(p,h)
    local x,y,z=p.x+p.vx*h,p.y+p.vy*h-775*h*h,p.z+p.vz*h
    p.vy=p.vy-1550*h
    local hit,u,v,w,c=world.trace(p.x,p.y,p.z,x,y,z)
    if hit and not (c and carrier(c.species)) then
        p.x,p.y,p.z=u,v,w
        return true
    end
    p.x,p.y,p.z=x,y,z
    local floor=math.max(world.ground(x,z),world.water(x,z) or -math.huge)
    if y<=floor then p.y=floor return true end
end

local function burst(p)
    local wide=mod.settings.wide_alert
    local reach=8000
    if wide then
        local x,y,z=player.eye()
        local offset=math.sqrt((x-p.x)^2+(y-p.y)^2+(z-p.z)^2)
        local view=world.weather and world.weather.viewDistance or 19456
        reach=math.max(alertRadius,view+offset)
    end
    sound.playAt("m79boom.wav",p.x,p.y,p.z,1,reach)
    for _,c in ipairs(world.creatures()) do
        if not carrier(c.species) then
            local x,y,z = c:pos()
            local d = math.sqrt((x-p.x)^2+(y-p.y)^2+(z-p.z)^2)
            if d < radius then
                local scale = math.min(1,(radius-d)/(radius-fullRadius))
                c:hurt(math.max(1,math.floor(maxDamage*scale)),{byHunter=true})
            end
            if c.valid and c.alive and (d<=reach or (wide and c.visible)) then
                local key=fleeKeys[c.species]
                if key and mod.settings[key] and c.ai and not c.tame and not c.possessed then
                    c.mood="flee"
                    c.afraid=math.max(c.afraid,20)
                    c:fleeFrom(p.x,p.z,4096)
                elseif d>=radius then
                    c:alert()
                end
            end
        end
    end
end


on("frame",function(e)
    if not game.inHunt() or game.paused() then return end
    for i=#active,1,-1 do
        local p=active[i]
        if p.fx then
            p.fx=p.fx+e.dt
            if p.fx>=lifetime then
                release(p)
                table.remove(active,i)
            elseif p.body and p.body.valid then
                p.body.animTime=math.min(p.fx,p.body.animLength*.999)
            end
        else
            local left=math.min(e.dt,6-p.age)
            while left>0 do
                local h=math.min(left,1/120)
                left=left-h
                p.age=p.age+h
                if advance(p,h) then
                    release(p)
                    p.fx=0
                    burst(p)
                    startFX(p)
                    break
                end
            end
            if not p.fx then
                if p.age>=6 then release(p) table.remove(active,i)
                else sync(p) end
            end
        end
    end
end)
