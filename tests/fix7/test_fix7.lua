local root=arg[1] or "."
local function source(path) local f=assert(io.open(root.."/"..path));local s=f:read("*a");f:close();return s end
local function factory(path,name,following)
  local s=source(path)
  local a=assert(s:find("local function "..name,1,true));local b=assert(s:find(following,a,true))
  return assert(load(s:sub(a,b-1).."\nreturn "..name:gsub("%(.*","")))()
end
local count=0
local function eq(a,b,msg) count=count+1;assert(a==b,(msg or "check").." #" ..count.." expected "..tostring(b).." got "..tostring(a)) end
local newNuz=factory("modules/battle/main.lua","cpNuzlocke(mod)","return function(mod)")
local bucket,opts,registered,ev,hook={},{},{},{},{}
local mod={save={get=function(_,k,d)return bucket[k]==nil and d or bucket[k]end,set=function(_,k,v)bucket[k]=v end},
options={get=function(_,k)return opts[k]end},content={sprites={get=function(_,k)return registered[k]end,register=function(_,k,v)registered[k]=v end}},
hooks={wrap=function(_,k,v)hook[k]=v end},events={on=function(_,k,v)ev[k]=v end}}
local g={save={party={{species="A",nickname="ALPHA",hp=10,level=5,uid="a"}},money=12345,coins=90,player={name="OLD"},flags={}},
data={pokemon={A={evolutions={{species="B"}}},B={evolutions={}},C={evolutions={}},D={evolutions={}}},sprites=registered,field={playerSprites={walk="MALE_WALK",bike="MALE_BIKE",surf="MALE_SURF"}}},overworld={map={id="AREA1"}}}
local n=newNuz(mod);n.attach(g)
local function battle(id,mon)
 g.overworld.map.id=id
 return {game=g,kind="wild",player={mon=g.save.party[1]},enemy={mon=mon or {species="C",level=3}}}
end
local b=battle("AREA1");n.begin(b);eq(n.get("mode"),"off");eq(bucket.cpNuzlockeV1,nil);eq(n.item(b,"POKE_BALL"),true)
eq(n.set("mode","classic"),true);eq(n.get("first"),"on");eq(n.get("fallen"),"on");eq(n.get("dupes"),"on")
b=battle("AREA1",{species="B"});n.begin(b);eq(n.item(b,"POKE_BALL"),false);eq(n.get("area"),"OPEN");n.finish({battle=b,result="run"})
b=battle("AREA1",{species="C"});n.begin(b);eq(n.item(b,"POKE_BALL"),true);eq(n.get("area"),"USED")
n.caught({battle=b,mon={species="C",nickname="CHARLIE"}});eq(n.get("area"),"CAUGHT");n.finish({battle=b,result="caught"})
b=battle("AREA1",{species="D"});n.begin(b);eq(n.item(b,"POKE_BALL"),false)
eq(n.set("shiny","on"),true);b=battle("AREA1",{species="D",shiny=true});n.begin(b);eq(n.item(b,"POKE_BALL"),true)
eq(n.set("legendary","on"),true);b=battle("AREA2",{species="MEW"});n.begin(b);eq(n.item(b,"MASTER_BALL"),false);eq(n.get("area"),"OPEN")
n.set("items","on");eq(n.item(b,"POTION"),false);eq(n.item(nil,"POTION"),true)
n.set("level","on");n.set("cap","5");g.save.party[1].level=7;b=battle("AREA3");n.begin(b);eq(tonumber(n.get("violations"))>0,true)
n.fainted({battle=b,battler=b.enemy});eq(n.get("memorial"),"0")
n.fainted({battle=b,battler=b.player});n.fainted({battle=b,battler=b.player});eq(n.get("memorial"),"1")
eq(n.item(nil,"REVIVE",g.save.party[1]),false);n.resetRuntime();n.attach(g);b=battle("AREA4");n.begin(b);eq(n.get("status"),"FAILED")
n.set("lock","on");eq(n.set("mode","off"),false);eq(n.get("mode"),"custom");eq(n.status(g).locked,true)
local prev=bucket;bucket={};n.resetRuntime();n.attach(g);eq(n.get("mode"),"off");eq(n.get("memorial"),"0");eq(prev.cpNuzlockeV1.memorial[1].species,"A")
n.set("mode","hardcore");b=battle("NEW");n.begin(b);n.finish({battle=b,result="loss"});eq(n.get("status"),"FAILED");eq(g.save.party[1].hp,10)
-- A demo/Safari must not consume a regular encounter; native save unchanged.
bucket={};n.set("mode","classic");b=battle("SAFARI");b.safari=true;n.begin(b);eq(n.get("area"),"OPEN");eq(n.item(b,"SAFARI_BALL"),true)
print("PASS Nuzlocke controller: "..count.." assertions")
local before=count
local newAvatar=factory("modules/exploration/main.lua","cpPlayerProfile(mod)","-- Optional native New Game")
bucket={};local p=newAvatar(mod);p.attach(g)
eq(p.get("style"),"male");eq(p.get("art"),"NATIVE");eq(g.data.field.playerSprites.walk,"MALE_WALK")
eq(p.set("name","OHGRIMM"),true);eq(g.save.player.name,"OLD");eq(p.apply(),true);eq(g.save.player.name,"OHGRIMM")
eq(p.set("style","female"),true);eq(p.get("name"),"keep");eq(p.get("art"),"FULL")
eq(g.data.field.playerSprites.walk,"CP_VIOLA_WALK");eq(g.data.field.playerSprites.bike,"CP_VIOLA_BIKE");eq(g.data.field.playerSprites.surf,"CP_VIOLA_SURF")
eq(p.set("name","VIOLA"),true);eq(g.save.player.name,"OHGRIMM");eq(p.apply(),true);eq(g.save.player.name,"VIOLA")
eq(p.set("style","male"),true);eq(g.data.field.playerSprites.walk,"MALE_WALK")
p.reset();bucket={};opts.new_player_style="female";opts.new_player_name="VIOLA";eq(p.seed(),true);p.attach(g);eq(p.get("name"),"VIOLA")
eq(p.get("style"),"female");eq(p.get("art"),"FULL");eq(registered.CP_VIOLA_WALK.frames,6)
p.reset();eq(g.data.field.playerSprites.walk,"MALE_WALK")
print("PASS player profile and registry: "..(count-before).." assertions")
before=count
local newNG=factory("modules/exploration/main.lua","cpNGPlus(mod)","return function(mod)")
bucket={navigationSettings={hud=true},cpPlayerProfileV1={style="female",name="VIOLA"}}
local ng=newNG(mod);ng.attach(g,false);eq(ng.available(),false);eq(ng.arm(true),false)
ng.attach(g,true);eq(ng.available(),true);eq(ng.get("mode"),"DEVELOPER");eq(ng.arm(false),false)
ng.set("money","on");ng.set("coins","on");eq(ng.arm(true),true);eq(ng.get("arm"),"ARMED");eq(ng.set("money","off"),false)
local old=g.save;local fresh={money=3000,coins=0,flags={},party={},player={name="NEW"}}
local result=hook["save.new_game"](function(s)return s end,fresh);eq(result,fresh);eq(fresh.money,12345);eq(fresh.coins,90);eq(old.money,12345);eq(#fresh.party,0);eq(next(fresh.flags),nil);eq(fresh.player.name,"NEW")
bucket={};ev["save.created"]({save=fresh});eq(bucket.navigationSettings.hud,true);eq(bucket.cpPlayerProfileV1.name,"VIOLA")
local second={money=3000,coins=0};hook["save.new_game"](function(s)return s end,second);eq(second.money,3000);eq(ng.get("arm"),"READY")
g.save.flags.EVENT_BEAT_CHAMPION_RIVAL=true;ng.attach(g,false);eq(ng.available(),true);eq(ng.get("mode"),"STANDARD")
print("PASS NG+ manual backup gate and one-shot native transfer: "..(count-before).." assertions")
print("PASS TOTAL "..count.." checks (synthetic; no game rendering or Android)")
