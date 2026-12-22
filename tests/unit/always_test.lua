-- lcc_always: mutant part option and the "gun on corpse" record.
local T = require("harness")

local ACTOR = 0

local function world(opts)
	local w = { se = {}, cb = {}, objs = {}, spawned = {} }
	local saved = function(id) w.se[id] = w.se[id] or {} return w.se[id] end
	local wrapped = {}
	w.loot = { loot_mutant = opts.loot_mutant }
	local actor = { id = function() return ACTOR end }
	w.stubs = {
		AC_ID = ACTOR, printf = function() end, db = { actor = actor, storage = {} },
		ui_mcm = { get = function(k) return opts[k:match("([%w_]+)$")] or false end },
		ini_sys = { section_exist = function() return true end,
			r_string_ex = function(_, sec) return sec:find("^wpn_") and "ammo_x" or nil end },
		str_explode = function(s)
			local t = {}
			for x in s:gmatch("[^,]+") do t[#t + 1] = x:match("^%s*(.-)%s*$") end
			return t
		end,
		utils_item = { get_defined_uses = function(s) return s end },
		utils_data = { collect_section = function() return { "head, 1, 0.31", "meat, 1, 0.44" } end },
		ui_mutant_loot = w.loot, death_manager = {},
		lcc_curve = { dlog = function() end, roll = function() return 0.5 end, GUN_FLOOR = 5 },
		lcc_hook = { npc_key = function() return "novice" end, wrap_field = function(o, _, n, make)
			if not o[n] or wrapped[o[n]] then return end
			o[n] = make(o[n])
			wrapped[o[n]] = true
			return true
		end },
		RegisterScriptCallback = function(n, f) w.cb[n] = f end,
		se_save_var = function(id, _, k, v) saved(id)[k] = v end,
		se_load_var = function(id, _, k) return saved(id)[k] end,
		IsWeapon = function(o) return o.gun end,
		IsStalker = function(o) return o and o.stalker or false end,
		level = { object_by_id = function(id) return w.objs[id] end },
		alife_object = function() return nil end,
		alife_create_item = function(sec) w.spawned[#w.spawned + 1] = sec end,
	}
	w.actor = actor
	w.env = T.load_script("lcc_always", w.stubs)
	w.env.on_game_start()
	return w
end

local function loot(result, on)
	local w
	w = world({ mutant_part = on, loot_mutant = function(_, _, lt)
		w.stubs.utils_data.collect_section()
		for k, v in pairs(result) do lt[k] = { count = v } end
	end })
	local lt = {}
	w.loot.loot_mutant("tushkano", 1, lt, nil, true, nil)
	return lt
end

local function parts(lt)
	local n, entries = 0, 0
	for _, t in pairs(lt) do n, entries = n + t.count, entries + 1 end
	return n, entries
end

T.test("no roll succeeded: one part", function() T.eq((parts(loot({}, true))), 1) end)
T.test("the only part was taken away (count 0): one part, no empty entry", function()
	for _ = 1, 50 do
		local n, entries = parts(loot({ head = 0 }, true))
		T.eq(n, 1); T.eq(entries, 1)
	end
end)
T.test("a part is left: loot unchanged", function()
	local lt = loot({ head = 0, meat = 1 }, true)
	T.eq(lt.head.count, 0); T.eq(lt.meat.count, 1)
end)
T.test("option off: loot unchanged", function()
	T.eq(next(loot({}, false)), nil)
	T.eq(loot({ head = 0 }, false).head.count, 0)
end)

local function gun_world()
	local w = world({ gun = true })
	local gun = { gun = true, id = function() return 20 end, section = function() return "wpn_ak" end }
	local bag = { gun }
	w.corpse = { stalker = true, id = function() return 10 end, alive = function() return false end,
		spawn_ini = function() return nil end, active_item = function() return bag[1] end,
		character_name = function() return "x" end,
		iterate_inventory = function(_, f) for _, i in ipairs(bag) do f(nil, i) end end }
	w.gun, w.objs[10] = gun, w.corpse
	w.env.record_gun(w.corpse)
	bag[1] = nil   -- the gun fell out and does not exist any more unless a test puts it in w.objs
	w.use = function() w.cb.npc_on_use(w.corpse, w.actor) end
	return w
end

T.test("gun despawned: the same model is spawned once", function()
	local w = gun_world()
	w.use(); w.use()
	T.eq(#w.spawned, 1); T.eq(w.spawned[1], "wpn_ak")
end)
T.test("player took the gun, then got rid of it: no second gun", function()
	local w = gun_world()
	w.cb.actor_on_item_take(w.gun)
	w.use()
	T.eq(#w.spawned, 0)
end)
T.test("player took another item: the record stays", function()
	local w = gun_world()
	w.cb.actor_on_item_take({ id = function() return 21 end })
	w.use()
	T.eq(#w.spawned, 1)
end)
T.test("gun looted and recorded again by a second NPC: only that corpse is closed", function()
	local w = gun_world()
	w.stubs.se_save_var(20, nil, "lcc_gun_of_v1", 11)
	w.stubs.se_save_var(11, nil, "lcc_gun_v1", { id = 20, sec = "wpn_ak" })
	w.cb.actor_on_item_take(w.gun)
	T.eq(w.stubs.se_load_var(11, nil, "lcc_gun_v1"), 0)
	T.eq(type(w.stubs.se_load_var(10, nil, "lcc_gun_v1")), "table")
end)

return T.run()
