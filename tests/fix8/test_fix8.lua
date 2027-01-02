local function read(p)local f=assert(io.open(p));local s=f:read("*a");f:close();return s end
local I=read("cpbag8/Items/main.lua")
local E=read("cpbag8/Exploration/main.lua")
local function grab(s,a,b)
 local i=assert(s:find(a,1,true));local j=assert(s:find(b,i+#a,true));return s:sub(i,j-1)
end
local n=0;local function eq(a,b,m)n=n+1;assert(a==b,(m or "check").." "..n..": "..tostring(a).." ~= "..tostring(b))end
local prefix=[[
local POCKETS={"misc","medicine","balls","machines","keys"}
local POCKET_CAP={misc=10,medicine=20,balls=5,machines=55,keys=15}
local BAG_SLOTS=6
local HEAL={POTION=50,SUPER_POTION=100}
local BALL_BOOST={POKE_BALL=.1,ULTRA_BALL=.3}
local REPEL_STEPS={REPEL=85}
local ROD_BOOST={OLD_ROD=.33}
local PRICES={POTION=100,SUPER_POTION=200}
local MEDICINE={POTION=true,SUPER_POTION=true}
local STONES={}
local function caveMap(id,def)return def.tileset=="CAVE"end
local function dungeonMap(id,def)return id=="SILPH_CO"end
local function pocketTitle(g,p)return p end
local function bagRows(g)return g.rows end
]]
local ctor=assert(load(prefix..grab(I,"local function normalizedPockets(raw)","local function cpBagProfiles(mod")..grab(I,"local function cpBagProfiles(mod","local function swapPhysical").."\nreturn cpBagProfiles"))()
local store={}
local mod={save={get=function(_,k,d)local v=store[k];if v==nil then return d else return v end end,set=function(_,k,v)store[k]=v end}}
local rows={{id="POTION",pocket="medicine",slot=1,index=1,count=8},{id="SUPER_POTION",pocket="medicine",slot=1,index=2,count=1},{id="POKE_BALL",pocket="balls",slot=1,index=3,count=10},{id="ULTRA_BALL",pocket="balls",slot=1,index=4,count=2}}
for i=5,12 do rows[i]={id="MED"..i,pocket="medicine",slot=1,index=i,count=i}end
local g={save={inventory={POTION=8},bagOrder={"POTION"},bagStacks={}},data={items={POTION={name="POTION",price=100},SUPER_POTION={name="SUPER POTION",price=200},POKE_BALL={name="POKE BALL"},ULTRA_BALL={name="ULTRA BALL"}}},overworld={player={},map={id="ROUTE_1",def={tileset="OVERWORLD"}}},rows=rows}
local legacy={"misc","medicine","balls","machines","keys"}
local C=ctor(mod,function()return legacy end,function(v)legacy=v end);C.attach(g)
eq(C.enabled(g),false);eq(C.rowsFor(g,rows,false),rows);eq(C.context(g),"overworld")
C.set("auto",true);C.set("pocket_1","balls");eq(C.getOrder(g)[1],"balls");eq(C.getOrder(g)[3],"misc");eq(C.rowsFor(g,rows,false)[1].id,"POKE_BALL")
C.set("sort_pocket","medicine");C.set("criterion","quantity");C.set("protect",false);C.apply()
local a=C.rowsFor(g,rows,false);eq(a[3].id,"MED12");eq(a[4].id,"MED11")
eq(C.rowsFor(g,rows,true),rows);C.set("passives",true);eq(C.rowsFor(g,rows,true)[3].id,"MED12")
C.set("profile_passives",false);eq(C.rowsFor(g,rows,true),rows);C.set("profile_passives",true)
C.set("edit","cave");eq(C.get("inherit"),true);C.set("inherit",false);C.set("pocket_1","medicine")
g.overworld.map.def.tileset="CAVE";eq(C.context(g),"cave");eq(C.getOrder(g)[1],"medicine")
C.set("slot_1","POTION#1");eq(C.rowsFor(g,rows,true)[1].id,"POTION")
local wild={kind="wild"};C.battleStart(g,wild);eq(C.context(g),"wild");eq(C.getOrder(g)[1],"balls")
C.battleEnd(g,wild);eq(C.context(g),"wild");C.tick(g);eq(C.context(g),"cave")
g.overworld.player.surfing=true;eq(C.context(g),"water");g.overworld.player.surfing=false
g.overworld.map.id="VIRIDIAN_FOREST";g.overworld.map.def.tileset="FOREST";eq(C.context(g),"forest")
g.overworld.map.id="SILPH_CO";g.overworld.map.def.tileset="FACILITY";eq(C.context(g),"dungeon")
local trainer={kind="trainer"};C.battleStart(g,trainer);eq(C.context(g),"trainer");C.battleEnd(g,trainer);C.tick(g)
C.set("edit","overworld");C.set("sort_pocket","medicine");C.set("criterion","frequency");C.set("protect",true);C.used(g,"MED5");C.apply()
local b=C.rowsFor(g,rows,false);eq(b[3].id,"MED12");eq(b[4].id,"MED11") -- protected
eq(g.save.inventory.POTION,8);eq(g.save.bagOrder[1],"POTION");eq(next(g.save.bagStacks),nil)
C.set("edit","cave");C.set("inherit",true);g.overworld.map.id="CAVE";g.overworld.map.def.tileset="CAVE";eq(C.getOrder(g)[1],"balls")
C.reset();C.attach(g);eq(C.enabled(g),true);eq(C.getOrder(g)[1],"balls")
print("PASS contextual Bag: "..n.." assertions")
local oldn=n
local A=assert(load(grab(E,"local function cpPlayerProfile(mod)","-- Optional native New Game").."\nreturn cpPlayerProfile"))()
local box={};local avmod={save={get=function(_,k,d)return box[k] or d end,set=function(_,k,v)box[k]=v end},options={get=function()return nil end}}
local native={};local game={save={player={name="RED"}},data={sprites={},field={boot={namePresets={player={"RED","JACK"},rival={"BLUE"}}},playerSprites={walk="ORIGINAL"}}},stack={states={native}},cpEditionBridgeV1={language="pt"}}
function game.stack:top()return self.states[#self.states]end
function game.stack:push(v)self.states[#self.states+1]=v end
function game.stack:pop()return table.remove(self.states)end
package.preload["src.ui.Menu"]=function()return {new=function(_,items)return {items=items}end}end
package.preload["src.core.Strings"]=function()return function(v)return v end end
local avatar=A(avmod)
local started=0
local items=avatar.newGameMenu(function(_,v)return v end,game,{{label="NEW GAME",onSelect=function()started=started+1;avatar.seed()end}})
eq(items[1].keepOpen,true);items[1].onSelect();eq(started,0);eq(game.stack:top().items[2].label,"MENINA")
game.stack:pop();eq(started,0);eq(game.stack:top(),native)
items[1].onSelect();local menu=game.stack:pop();menu.items[2].onSelect();eq(started,1);eq(box.cpPlayerProfileV1.style,"female");eq(game.data.field.boot.namePresets.player[1],"GREEN");eq(game.data.field.boot.namePresets.player[2],"VIOLA");eq(game.data.field.boot.namePresets.player[3],"LUNA");eq(game.data.field.boot.namePresets.rival[1],"BLUE")
avatar.cancelNew();eq(game.data.field.boot.namePresets.player[2],"JACK")
avatar.chooseNew(game,"male");avatar.seed();eq(game.data.field.boot.namePresets.player[2],"OHGRIMM");eq(game.data.field.boot.namePresets.player[3],"ASH")
print("PASS native New Game avatar: "..(n-oldn).." assertions")
oldn=n
local NG=assert(load(grab(E,"local function cpNGPlus(mod)","return function(mod)").."\nreturn cpNGPlus"))()
local hooks,events={},{};local saved={}
local ng=NG({save={get=function(_,k,d)if saved[k]==nil then return d else return saved[k]end end,set=function(_,k,v)saved[k]=v end},hooks={wrap=function(_,k,v)hooks[k]=v end},events={on=function(_,k,v)events[k]=v end}})
local old={version="red",party={{species="OLD",level=100}},box={{species="OLD",level=20}},inventory={POTION=10,KEY=1,BOULDERBADGE=1},pcItems={POTION=10},money=10,coins=1,player={id=199},flags={OLD_FLAG=true},pokedex={seen={OLD=true},owned={OLD=true}}}
game.save=old;game.data={pokemon={OLD={},STARTER={}},items={POTION={},KEY={keyItem=true},BOULDERBADGE={badge=true}}};game.overworld={map={id="OAKS_LAB"}};game.stack.states={game.overworld}
ng.attach(game,true)
for _,k in ipairs({"money","coins"}) do eq(ng.set(k,"max"),true)end
for _,k in ipairs({"party","box","bag","keys","pc","badges","dex","trainerid"}) do eq(ng.set(k,"on"),true)end
eq(ng.arm(true),true)
local fresh={version="red",party={},box={},inventory={},pcItems={},money=3000,player={id=100},flags={},pokedex={seen={},owned={}}}
game.save=hooks["save.new_game"](function(s)return s end,fresh);events["save.created"]({save=fresh})
eq(fresh.money,999999);eq(fresh.coins,9999);eq(fresh.player.id,199);eq(#fresh.party,0);eq(next(fresh.flags),nil)
fresh.flags.EVENT_GOT_STARTER=true;fresh.party={{species="STARTER",level=5}}
ng.deliver(game);eq(#fresh.party,1) -- lab protected
game.overworld.map.id="PALLET_TOWN"
package.preload["src.inventory.Bag"]=function()return {add=function(s,id,n)s.inventory[id]=(s.inventory[id] or 0)+n;return true end}end
ng.deliver(game);eq(#fresh.party,2);eq(fresh.party[1].species,"OLD");eq(fresh.party[2].species,"STARTER");eq(#fresh.box,1);eq(fresh.inventory.POTION,10);eq(fresh.inventory.KEY,1);eq(fresh.inventory.BOULDERBADGE,1);eq(fresh.pokedex.owned.OLD,true);eq(fresh.flags.OLD_FLAG,nil);eq(saved.cpNGPlusDeferredV2,false);ng.deliver(game);eq(#fresh.party,2);eq(old.party[1].level,100)
-- Native 12-box storage rather than legacy flat box.
package.preload["src.pokemon.Boxes"]=function()return {deposit=function(st,m)
 st.boxes=st.boxes or {{}};st.box=nil;st.boxes[1][#st.boxes[1]+1]=m;st.currentBox=1;return 1
end}end
game.save=old;old.box=nil;old.boxes={{{species="OLD",level=7}},{{species="OLD",level=8}}}
ng.attach(game,true);eq(ng.arm(true),true)
local second={version="red",party={},boxes={{}},inventory={},pcItems={},money=3000,player={id=4},flags={}}
game.save=hooks["save.new_game"](function(s)return s end,second);events["save.created"]({save=second})
second.flags.EVENT_GOT_STARTER=true;second.party={{species="STARTER",level=5}}
ng.deliver(game);eq(#second.boxes[1],2);eq(second.boxes[1][1].level,7);eq(second.boxes[1][2].level,8);eq(second.box,nil)
print("PASS configurable NG+: "..(n-oldn).." assertions")
print("PASS TOTAL "..n.." Fix 8 assertions")
