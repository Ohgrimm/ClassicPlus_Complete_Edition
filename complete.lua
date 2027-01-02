-- Modular coordinator. build.py inserts the original module factories and master schema.
-- Preserve CP item IDs before the game validates a loaded save. This is
-- intentionally independent of gameplay modules and never creates quantities.
local function cpReserveCustomItems(raw)
 local c=raw and raw.content;local items=c and c.items;local effects=c and c.item_effects
 if not (items and effects and type(items.get)=="function" and type(items.register)=="function" and type(effects.register)=="function") then return end
 local missing={}
 for _,r in ipairs({{"LINK_CORD","LINK CORD"},{"BOTTLE_CAP","BOTTLE CAP"},{"GOLD_BOTTLE_CAP","GOLD B.CAP"}}) do
  if not items:get(r[1]) then missing[#missing+1]=r end
 end
 if #missing==0 then return end
 local effect="CP_ORIGINAL_RESERVED"
 if not (type(effects.get)=="function" and effects:get(effect)) then
  effects:register(effect,{field=true,battle=false,needsTarget=false,use=function()return "failed",{"CP item: enable Items and select an active CP profile to use."}end})
 end
 for _,r in ipairs(missing) do
  items:register(r[1],{id=r[1],name=r[2],price=0,effect=effect,needsTarget=false,tossable=false})
 end
end

return function(mod)
  local modules={
    {key="items",id="classic_plus_items_edition",version="0.2.0-alpha.7-fix.11.2",factory=ItemsFactory},
    {key="exploration",id="classic_plus_cp03",version="1.1.0-alpha.10-preview-fix.2-r42-fix.12-preview.1",factory=ExplorationFactory},
    {key="battle",id="classic_plus_battle",version="0.1.0-alpha.13-fix.7-preview.1",factory=BattleFactory},
  }
  local master=MasterSchema()
  mod.options:define(master)
  local byId, enabled, proxies, schemas={},{},{},{}
  local function copy(v, seen)
    if type(v)~="table" then return v end
    seen=seen or {}
    if seen[v] then return seen[v] end
    local out={};seen[v]=out
    for k,x in pairs(v) do out[copy(k,seen)]=copy(x,seen) end
    return out
  end
  local function define()
    local rows=copy(master);local seen={}
    for _,r in ipairs(rows) do seen[r.key]=true end
    for _,m in ipairs(modules) do
      for _,r in ipairs(schemas[m.key] or {}) do if not seen[r.key] then rows[#rows+1]=r;seen[r.key]=true end end
    end
    mod.options:define(rows)
  end
  -- Older loaders or fixture hosts may not enforce the manifest conflicts.
  if type(mod.find)=="function" then
    for _,m in ipairs(modules) do
      if mod.find(m.id) then
        mod.log:warn("Disable the standalone editions before loading Complete.")
        mod.exports.status=function()return {blocked=true,reason="standalone active"} end
        return
      end
    end
  end
  for _,m in ipairs(modules) do
    byId[m.id]=m
    local v=mod.options:get("complete_"..m.key)
    enabled[m.key]=(v~=false and v~="off")
  end
  -- Keep known item IDs registered without activating gameplay when Items is disabled.
  if not enabled.items then cpReserveCustomItems(mod) end
  -- Copy a campaign's existing standalone modData once, without deleting it,
  -- overwriting Complete settings or sharing mutable tables.
  local function migrate(save)
    if type(save)~="table" or type(save.modData)~="table" then return end
    for _,m in ipairs(modules) do
      if enabled[m.key] and not mod.save:get(m.key..".__migrated_v1",false) then
        local old=save.modData[m.id]
        if type(old)=="table" then
          for key,value in pairs(old) do
            if type(key)=="string" and key~="__migrated_v1" then
              local k=m.key.."."..key
              if mod.save:get(k)==nil then mod.save:set(k,copy(value)) end
            end
          end
        end
        mod.save:set(m.key..".__migrated_v1",true)
      end
    end
  end
  mod.events:on("save.loaded",function(e) if e then migrate(e.save) end end,1000)
  mod.events:on("save.created",function(e) if e then migrate(e.save) end end,1000)
  mod.events:on("game.ready",function(e) if e and e.game then migrate(e.game.save) end end,1000)
  local function find(first,second)
    local id=second or first
    local m=byId[id]
    if m then
      if not enabled[m.key] then return nil end
      local e=proxies[m.key] and proxies[m.key].exports
      if e and type(e.editionProfile)=="function" and e.editionProfile()=="original" then return nil end
      return {id=m.id,version=m.version,exports=proxies[m.key].exports}
    end
    if type(mod.find)=="function" then return mod.find(id) end
  end
  for _,m in ipairs(modules) do if enabled[m.key] then
    local prefix=m.key.."_"
    local savePrefix=m.key.."."
    local opt={
      define=function(_,rows)
        local out={}
        for _,row in ipairs(rows) do
          local r=copy(row)
          r.key=prefix..r.key
          if r.visible_if and r.visible_if.key then r.visible_if.key=prefix..r.visible_if.key end
          out[#out+1]=r
        end
        schemas[m.key]=out
        define()
        return rows
      end,
      get=function(_,k) return mod.options:get(prefix..k) end,
    }
    if type(mod.options.set)=="function" then opt.set=function(_,k,v)return mod.options:set(prefix..k,v) end end
    proxies[m.key]=setmetatable({
      id=m.id,version=m.version,exports={},find=find,options=opt,
      save={
        get=function(_,k,d)return mod.save:get(savePrefix..k,d) end,
        set=function(_,k,v)return mod.save:set(savePrefix..k,v) end,
      },
    },{__index=mod})
  end end
  for _,m in ipairs(modules) do
    if enabled[m.key] then m.factory()(proxies[m.key]) end
  end
  define()
  mod.exports.modules={}
  for _,m in ipairs(modules) do
    if enabled[m.key] then mod.exports.modules[m.key]=proxies[m.key].exports end
  end
  mod.exports.status=function()return {version="1.0.0-beta.15-fix.12-preview.1",enabled=copy(enabled),restartRequired=true} end
  if enabled.battle then
    local b=proxies.battle.exports
    for _,k in ipairs({"leagueWins","rematchAvailable","rematchMarkerAvailable","rematchCooldownRemaining","specialRematchStatus","postgameEligible"}) do
      mod.exports[k]=b[k]
    end
  end
  mod.log:info("Complete modules: exploration=%s items=%s battle=%s",tostring(enabled.exploration),tostring(enabled.items),tostring(enabled.battle))
end
