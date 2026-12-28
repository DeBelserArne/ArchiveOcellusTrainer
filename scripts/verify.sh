#!/usr/bin/env bash
set -uo pipefail

cd "$(dirname "$0")/.."
ROOT="$PWD"
. scripts/verify/parity-harness.sh

set -a
OSRS_CACHE_DIR="${OSRS_CACHE_DIR:-$HOME/osrs-sims/cache/openrs2}"
OSRS_CACHE_READER="${OSRS_CACHE_READER:-$HOME/osrs-sims/osrscachereader}"
VERIFY_PORT="${VERIFY_PORT:-8002}"
VERIFY_DIR="${VERIFY_DIR:-$ROOT/.verify/$(date -u +%Y%m%dT%H%M%SZ)}"
STATE_FILE="$ROOT/.verify/current-server"
MANIFEST="$ROOT/public/osrs-assets/manifest.json"
PARITY_EXPECTED="scripts/verify-parity-expected.json"
URL="http://127.0.0.1:${VERIFY_PORT}/"
DRILL_QUERY="?seed=1&practice=1&weapon=blowpipe"
BOSS_NPC=16677
SPAWN_TILE='{"x":5,"y":1}'
WALK_TARGET_TILE='{"x":8,"y":3}'
EDGE_ORDER_TILE='{"x":8,"y":0}'
EDGE_STOP_TILE='{"x":8,"y":1}'
EDGE_HOLD_TICKS=3
CYCLE_LAST_HIDDEN_TICK=3
BOSS_BAR_AT_ENTRY="1313 / 5250 (25.0%)"
CYCLE_RING_TICK=39
CYCLE_LAST_TICK=70
CYCLE_STAGE_ENTRIES='[[8,"inner-void"],[30,"after-inner"],[39,"outer-void"],[59,"after-outer"],[68,"inner-void"]]'
CYCLE_OVERHEAD_SWITCHES='[[8,"deflect-melee"],[33,"soul-split"],[38,null],[39,"deflect-range"],[61,"soul-split"],[67,null],[68,"deflect-melee"]]'
CYCLE_SPECIAL_HITS='[[37,"black-disk"],[65,"black-disk"]]'
LOADOUT_QUERY="?seed=6&weapon=blowpipe&practice=1"
LOADOUT_RANGED_WORN='{"weapon":12926,"offhand":null,"helmet":27235,"chest":27238,"legs":27241,"gloves":26235,"cape":28951,"necklace":33639,"feet":31097,"ring":28310,"ammo":11212}'
LOADOUT_MELEE_WORN='{"weapon":22325,"offhand":null,"helmet":24419,"chest":24420,"legs":24421,"gloves":22981,"cape":21295,"necklace":29801,"feet":31097,"ring":25485,"ammo":11212}'
LOADOUT_MELEE_SWITCHED='{"weapon":22325,"offhand":null,"helmet":24419,"chest":24420,"legs":24421,"gloves":22981,"cape":21295,"necklace":29801,"feet":31097,"ring":28310,"ammo":11212}'
LOADOUT_INVENTORY_TAB_X=1164
LOADOUT_INVENTORY_TAB_Y=745
LOADOUT_SLOT_X=1125
LOADOUT_SLOT_Y=508
LOADOUT_SLOT_DX=39
LOADOUT_SLOT_DY=32
LOADOUT_SPECIAL_SLOT=3
LOADOUT_SWITCH_SLOTS='0 1 4 5 8 9 12'
LOADOUT_SPECIAL_ORB_X=1140
LOADOUT_SPECIAL_ORB_Y=157
LOADOUT_DIVISION_DRAIN=37
LOADOUT_EQUIPMENT_TAB_X=1197
LOADOUT_EQUIPMENT_TAB_Y=745
START_OPTIONS_QUERY="?seed=6&practice=1&drained=1"
START_DEFAULT_WEAPON=20997
START_DRAINED_DEFENCE=150
TIER_QUERY="?seed=6&practice=1&tier=low&weapon=twistedBow"
EDITOR_QUERY="?seed=6&practice=1&tier=max&weapon=ralos"
EDITOR_SHOP_ITEM="Saradomin Brew"
EDITOR_SHOP_ITEM_ID=6685
LOADOUT_TRAINER_ICONS='{"24419":"27x30","24420":"32x24","24421":"16x31","26235":"30x22","27235":"19x27","27238":"30x23","27241":"13x26","28922":"31x28"}'
DEFENCE_FLOOR_QUERY="?seed=20&weapon=blowpipe"
DEFENCE_FLOOR_STEPS="[250,176,150]"
DEFENCE_FLOOR_CLICK_TICK=12
# Each seed's roll hits. Ranged specials fire in the lead-in on tick 12 and land by 14. Melee specials wait for tick 38, after
# the boss lands, Soul Split ends and no overhead blocks melee, then swing on 39 or 40.
TIER_SPECS='zaryte_evoke|seed=4&tier=max&weapon=twistedBow|26374|-|12|75|1995,754|hit|14
dragon_annihilate|seed=6&tier=high&weapon=blowpipe|21902|-|12|60|27|hit|14
scorching_shackles|seed=4&tier=high&weapon=blowpipe|29591|-|12|25|2806,2807,2908|hit|14
blowpipe_siphon|seed=4&tier=max&weapon=blowpipe|12926|-|12|50|1043|hit|14
ralos_division|seed=6&tier=max&weapon=ralos|28922|-|12|50|2725,2727,2728,2731,2733|defence|14
soulreaper_behead|seed=4&tier=high&weapon=blowpipe|33335|-|38|0|4008|hit|39
warhammer_smash|seed=4&tier=high&weapon=blowpipe|13576|-|38|50|1292|defence|39
emberlight_weaken|seed=4&tier=mid&weapon=blowpipe|29589|-|38|50|2810|defence|40
ascension_crossbows|seed=4&tier=max&weapon=twistedBow|34681|34696|12|-|4439|hit|14'
SUPPLY_QUERY="?seed=1&weapon=blowpipe"
SUPPLY_INVENTORY='[28922,22325,24419,24420,24421,22981,21295,29801,25485,12695,2444,6685,3024,12695,2444,6685,3024,6685,6685,6685,3024,6685,6685,6685,3024,6685,20997,3024]'
SUPPLY_NAMED_SLOT=0
SUPPLY_NAMED_MENU='["Equip Tonalztics of Ralos","Drop Tonalztics of Ralos","Examine Tonalztics of Ralos"]'
SUPPLY_BREW_SLOT=14
SUPPLY_HP_AFTER_BREW=115
SUPPLY_HOVER_NAME_PIXEL="#ff911f"
KEYBIND_INVENTORY_BUTTON_X=1130
KEYBIND_INVENTORY_BUTTON_Y=650
KEYBIND_DEFAULT_KEY=F4
KEYBIND_NEW_KEY=F6
WALKWAY_QUERY="?seed=1&practice=1"
WALKWAY_ORDER_TILE='{"x":13,"y":2}'
WALKWAY_STOP_TILE='{"x":11,"y":2}'
WALKWAY_RUN_END_TILE='{"x":11,"y":3}'
WALKWAY_RUN_TILES='[{"x":7,"y":1},{"x":9,"y":1},{"x":11,"y":2}]'
CONTROL_MODIFIER=2
CORRECTION_FIRST_TILE='{"x":8,"y":3}'
CORRECTION_LAST_TILE='{"x":3,"y":2}'
CORRECTION_FIRST_MS=150
CORRECTION_LATE_MS=500
CORRECTION_ATTEMPTS=3
CORRECTION_EXPECTED='{"orders":[{"x":8,"y":3},{"x":3,"y":2}],"tiles":[{"x":3,"y":2},{"x":3,"y":2},{"x":3,"y":2}]}'
CONTROL_WALK_TILES='[{"x":6,"y":1},{"x":7,"y":1},{"x":8,"y":1},{"x":9,"y":1},{"x":10,"y":1},{"x":11,"y":2}]'
BACK_WALL_START_TILE='{"x":10,"y":3}'
BACK_WALL_END_TILE='{"x":7,"y":6}'
BACK_WALL_TOWARD_TILES='[{"x":9,"y":4},{"x":8,"y":5},{"x":7,"y":6}]'
BACK_WALL_BACK_TILES='[{"x":8,"y":5},{"x":9,"y":4},{"x":10,"y":3}]'
BACK_WALL_TOP_DOWN_DRAG_PX=720
CAMERA_SETTLE_MS=1200
CORNER_QUERY="?seed=2&practice=1"
CORNER_HOLE_TILE='{"x":3,"y":8}'
CORNER_NUB_TILE='{"x":4,"y":9}'
CORNER_VIEW_TILE='{"x":2,"y":2}'
CORNER_VIEW_DRAG_LEFT_PX=95
PATHING_QUERY="?seed=1&practice=1"
PATHING_WEST_TILE='{"x":3,"y":5}'
PATHING_EAST_TILE='{"x":7,"y":5}'
PATHING_BACK_TILE='{"x":4,"y":3}'
PATHING_UNDER_TICK=30
PATHING_AROUND_TICK=40
PATHING_LAST_TICK=46
PATHING_EXPECTED='[["after-inner",[{"x":5,"y":5},{"x":7,"y":5}]],["outer-void",[{"x":7,"y":3},{"x":5,"y":3},{"x":4,"y":3}]]]'
PATHING_EDGE_TILE='{"x":5,"y":4}'
PATHING_REROUTE_TICK=38
PATHING_REROUTE_EXPECTED='[[{"x":5,"y":4}],[39],[["outer-void",[{"x":5,"y":3}]]]]'
PATHING_CONTROL_EXPECTED='[[{"x":5,"y":4}],["walk"],[39],[["outer-void",[{"x":5,"y":2},{"x":5,"y":3}]]]]'
PATHING_UNDER_TILE='{"x":5,"y":5}'
PATHING_OUT_TILE='{"x":5,"y":3}'
PATHING_OUT_TICK=40
PATHING_OUT_EXPECTED='[[{"x":5,"y":5},{"x":5,"y":3}],[41],[["lead-in",[{"x":5,"y":3},{"x":5,"y":5}]],["outer-void",[{"x":5,"y":3}]]]]'
HOLES_QUERY="?seed=1&practice=1"
HOLE_LAYOUT='{"key":"corner-stack","tiles":[{"x":11,"y":1},{"x":11,"y":2},{"x":11,"y":3}]}'
HOLE_FREE_TILES='[{"x":10,"y":2},{"x":10,"y":1}]'
HOLE_BOX_HALF_PX=8
HOLE_MIN_DARK_SHARE=30
HOLE_MAX_DARK_SHARE=5
HOLE_FLOOD_SHOT_TICK=45
HOLE_TILE='{"x":11,"y":2}'
HOLE_HITS=3
HOLE_DAMAGE='{"min":9,"max":11}'
PROJECTED_TILE_CLICKS=18
FLOOD_DAMAGE_TICK=44
VOID_SHOT_QUERY="?seed=4&practice=1&weapon=blowpipe"
FLOOD_LAST_TICK=58
FLOOD_RING_SCREENSHOT_TICK=52
NEAR_SQUARE='{"minX":3,"maxX":7,"minY":3,"maxY":7}'
VOID_RETURN_TICK=30
VOID_INNER_SHOT_TICK=12
VOID_FLOOD_SHOT_TICK=44
VOID_FLOOR_HITS='[[44,10],[45,9]]'
VOID_RUN_END='[[45,"death"]]'
VOID_PIXEL="#1e2529"
ORB_SEED=75
ORB_QUERY="?seed=${ORB_SEED}&practice=1"
VOID_FLOOR_QUERY="?seed=${ORB_SEED}"
ORB_DORMANT_TICK=20
ORB_GLOW_TICK=24
ORB_LAST_TICK=30
ORB_CLAIM_DODGE_MARKS="17 19 21 23"
ORB_FRAMES=6
ORB_BOX='{"minX":-60,"maxX":50,"minY":-75,"maxY":5}'
ORB_SKIP_LAST_TICK=63
ORB_INNER_CLEAR_TICK=30
ORB_INNER_EXPIRY_TICK=36
ORB_LATE_SHOT_TICK=31
ORB_LATE_LAST_TICK=36
ORB_ENTRY_CLICK_TICK=34
ORB_ENTRY_TILE='{"x":3,"y":3}'
ORB_ENTRY_LAST_TICK=44
ORB_OPPOSITE_EXPECTED='[[43,{"x":7,"y":7}]]'
EXPLOSION_INNER_MARKS="17 19 21 23 25 27"
EXPLOSION_DAMAGE_REDUCTION_PERCENT=60
EXPLOSION_OUTER_MARKS="48 50 52 54 56 58"
EXPLOSION_LAST_TICK=59
EXPLOSION_UNDER_LAST_TICK=29
DODGE_STEP_TILES=2
DODGE_BOSS_CLICK_TICK=12
DODGE_SPEEDUP_LAST_TICK=34
DODGE_SPEEDUP_ATTACKS='[13,15,18,20,22,24,26,28,30,32,34]'
EXPLOSION_PIXEL="#5e317b"
EXPLOSION_GLOW_BOX='{"minX":-128,"maxX":127,"minY":-16,"maxY":79}'
EXPLOSION_GLOW_MIN_SHARE=1.5
EXPLOSION_GLOW_MAX_SHARE=0.1
# The player's own purple weapon draws about 0.15% of the glow box. On a slow software renderer the kill's tick can leave
# one early frame of the mark, its shards over the player at about 0.9% before the floor glow grows.
EXPLOSION_RUN_END_MIN_SHARE=0.6
EXPLOSION_RUN_END_MAX_SHARE=0.2
EXPLOSION_OVERHEAD_BOX='{"minX":-100,"maxX":99,"minY":-150,"maxY":-41}'
EXPLOSION_OVERHEAD_MIN_SHARE=0.2
EXPLOSION_OVERHEAD_SHOT_FRACTION=0.25
EXPLOSION_OUTSIDE_TICKS="15 29"
EXPLOSION_GLOW_SHOT_FRACTION=0.85
EXPLOSION_MARKED_SHOT_FRACTIONS="0.75 0.85"
EXPLOSION_RUN_END_QUERY="?seed=38&practice=1&weapon=blowpipe"
# Three.js compiles a dart's WebGL programs on its first draw, the tick after it is fired, which can stall a software
# renderer for the rest of that tick, and reuses them for every later dart. The boss's HP takes two darts, so the
# compile lands on 15 and the killing dart draws on mark 17's tick with nothing to compile.
EXPLOSION_KILL_CLICK_TICK=13
EXPLOSION_RUN_END_BOSS_HP=10
EXPLOSION_RUN_END_EXPECTED='{"marked":[[17,{"x":5,"y":1}]],"ended":[[18,"kill"]],"resolved":[]}'
EXPLOSION_RUN_END_FRAMES=2
SOUND_SETTINGS_KEY="osrs-sdk:settings"
SOUND_SAMPLES='{"12638":14332,"12537":8820}'
EXPLOSION_SOUNDS='[[14,12638],[17,12537],[19,12537],[21,12537],[23,12537],[25,12537],[27,12537],[45,12638],[48,12537],[50,12537],[52,12537],[54,12537],[56,12537],[58,12537]]'
EXPLOSION_EXPECTED='{"lateHit":{"requested":14,"applied":14,"beforeHp":62,"afterHp":48,"prayer":null},"under":[[18,{"x":5,"y":5},true,"hit",61],[20,{"x":5,"y":5},true,"hit",26],[22,{"x":5,"y":5},true,"hit",0],[24,{"x":5,"y":5},true,"hit",75],[26,{"x":5,"y":5},true,"hit",42],[28,{"x":5,"y":5},true,"hit",6]]}'
SPECIAL_QUERY="?seed=14&practice=1"
PROTECT_MAGIC_RIGHT_PX=514
PROTECT_DOWN_PX=218
SPECIAL_PRAY_TICK=33
SPECIAL_HIT_TICK=37
SPECIAL_BEFORE_SHOT_TICK=31
SPECIAL_VORTEX_SHOT_TICK=35
SPECIAL_SPIKE_SHOT_TICK=63
SPECIAL_SEMICIRCLE_SHOT_TICK=93
SPECIAL_BLACK_SHOT_TICK=95
TELL_BOX='{"minX":-200,"maxX":200,"minY":-220,"maxY":-40}'
TELL_CENTRE_BOX='{"minX":-50,"maxX":0,"minY":-110,"maxY":-75}'
TRANSITION_SOUND_SAMPLES='{"12584":19845,"12587":33075,"12586":22050,"12585":22050,"12572":66150,"12567":33075,"12555":33075,"12556":44100,"12554":35280}'
LANDING_SOUNDS='[[29.1,12584],[29.83,12587],[31.03,12586],[31.47,12585],[89.1,12584],[89.83,12587],[91.03,12586],[91.47,12585]]'
LANDING_WINDOWS='[[29,32],[89,92]]'
STYLE_SOUNDS='[[34.2,12554],[64.4,12555],[65.1,12556],[92.1,12572],[97.1,12567]]'
STYLE_WINDOWS='[[32,37.5],[60,65.5],[92,97.5]]'
SOUND_TOLERANCE_TICKS=0.2
SPECIAL_EXPECTED='{"protected":[37,"magic",{"requested":5,"applied":5,"beforeHp":67,"afterHp":62,"prayer":"magic"}],"late":[37,"magic",{"requested":43,"applied":43,"beforeHp":67,"afterHp":24,"prayer":null}],"told":[[32,"vortex","magic"],[60,"spike-disk","ranged"],[92,"black-disk","melee"]]}'
ORB_EXPECTED='{"told":[[11,"inner-void"]],"drained":[[12,49,50]],"spawned":[[12,{"x":9,"y":4},49]],"matured":[[24,{"x":9,"y":4}]],"returned":{"requested":49,"applied":49,"beforeHp":50,"afterHp":99},"skipExpired":[[36,"inner-void"],[61,"outer-void"]],"skipHeal":[[62,{"kind":"unclaimed-orb"},{"requested":11,"applied":11,"beforeHp":1359,"afterHp":1370}]]}'
RIFT_QUERY="?seed=1&practice=1&weapon=blowpipe"
RIFT_MELEE_QUERY="?seed=1&practice=1&weapon=melee"
OVERHEAD_SHOT_TICKS="5 31 35 45"
OVERHEAD_GAP_DRAWS='{"37":["440-11"],"38":[],"39":["440-16"],"66":["440-11"],"67":[],"68":["440-15"]}'
ICON_BOX='{"minX":-40,"maxX":40,"minY":-290,"maxY":-190}'
RIFT_CLICK_TICK=68
RIFT_SHOT="rift-67-1"
RIFT_TIMED="rift-67-0"
RIFT_BURST_TICK=97
RIFT_CHARGED_SHOT_TICK=96
RIFT_TIMER_BOX='{"minX":-10,"maxX":18,"minY":-66,"maxY":-62}'
RIFT_TIMER_MAX_EARLY_SHARE=10
RIFT_TIMER_MIN_FULL_SHARE=85
RIFT_RANGED_HITS='[[71,"rift-67-1","ranged",24],[73,"rift-67-1","ranged",20]]'
RIFT_RALOS_HITS='[[72,"rift-67-1","ranged",18],[72,"rift-67-1","ranged",18]]'
RIFT_RALOS_LAST_TICK=74
RIFT_MELEE_HITS='[[70,"rift-67-1","melee",35],[75,"rift-67-1","melee",9]]'
RIFT_MELEE_SPLAT_TICK=70
RIFT_MELEE_LAST_TICK=77
CHAT_POLL_WAIT_MS=600
MENU_QUERY="?seed=1"
MENU_SMALL_VIEWPORT="800 600"
WHATS_NEW_PHONE_VIEWPORT="390 844"
KILL_RESULT_QUERY="?seed=4&weapon=blowpipe"
KILL_RESULT_BOSS_HP=1
KILL_RESULT_CLICK_TICK=12
UNDER_BOSS_TILE='{"x":5,"y":5}'
BOSS_POINT_STEP_PX=6
BOSS_POINT_MAX_RISE_PX=200
TELEMETRY_FIELDS='["version","view","gpu","browser","stage","end","sampleRate","frames","frameMedianMs","frameP95Ms","frameP99Ms","framesOver50Ms","runTicks","tickMedianMs","tickP95Ms","tickMaxMs","lateTicks","devicePixelRatio","canvasWidth","canvasHeight","cores"]'
TELEMETRY_BEACON_WAIT_MS=1800
TELEMETRY_PAUSE_MS=2500
# The full fight's toxic blowpipe lands the kill clicked on P4 tick 12 later than the drill's bow did, so its sampled run is 20 ticks.
TELEMETRY_KILL_RUN_TICKS=20
SETUP_QUERY="?seed=1&practice=1"
SETUP_WATCH_MS=3000
PAUSE_AT_TICK=10
PAUSE_HOLD_MS=3000
PAUSE_REBIND_KEY=F7
PRAYER_KEY=F3
REPLACEMENT_HOLD_MS=1200
LOAD_RETRY_QUERY="?seed=1"
GET_READY_QUERY="?seed=1"
STORED_VIEW_QUERY="?seed=1"
GET_READY_TICKS=6
GET_READY_CLICK_TICK=1
DEFLECT_QUERY="?seed=1&weapon=melee&practice=1"
DEFLECT_CLICK_TICK=12
DEFLECT_HOVER_SHOT_TICK=20
DEFLECT_HOVER_TILE='{"x":5,"y":3}'
DEFLECT_HOVER_TICKS='[14,29]'
DEFLECT_FIRST_MELEE_TICK=31
DEFLECT_BLOCKED_SHOT_TICK=31
DEFLECT_LAST_TICK=46
REFLECT_QUERY="?seed=4&practice=1&weapon=blowpipe"
REFLECT_CLICK_TICK=38
REFLECT_NONE_SHOT_TICK=42
REFLECT_HIT_SHOT_TICK=47
REFLECT_LAST_TICK=53
REFLECT_EXPECTED='{"judged":[[41,"ranged","blocked",0],[43,"ranged","blocked",1],[45,"ranged","blocked",0],[47,"ranged","blocked",24],[49,"ranged","blocked",0],[51,"ranged","blocked",0],[53,"ranged","blocked",0]],"reflected":[[47,"ranged",2]]}'
REFLECT_SPLAT_BOX='{"minX":-14,"maxX":14,"minY":-52,"maxY":-24}'
REFLECT_MIN_SPLAT_SHARE=5
REFLECT_MAX_CLEAR_SHARE=1
SOUL_SPLIT_HEAL_TICK=39
RIFT_EXPECTED='{"spawned":[[67,"rift-67-0",{"x":4,"y":2}],[67,"rift-67-1",{"x":2,"y":1}]],"destroyed":"rift-67-1","bursts":[[97,["rift-67-0"],36]]}'
SOUL_SPLIT_EXPECTED='[[39,{"kind":"soul-split","ordinal":0},{"requested":43,"applied":43,"beforeHp":1313,"afterHp":1356}],[67,{"kind":"soul-split","ordinal":1},{"requested":5,"applied":5,"beforeHp":1368,"afterHp":1373}]]'
KILL_CHAT="Destroying the void rift empowers you!"
RIFT_SOUND_SAMPLES='{"12640":11025,"12641":14332,"12642":26460,"12643":7717}'
RIFT_SPAWN_SOUNDS='[[67.2,12643],[67.2,12643]]'
RIFT_KILL_SOUND='[0.27,12640]'
RIFT_BURST_SOUNDS='[[97.13,12641],[97.93,12642]]'
RIFT_SOUND_WINDOW='[66,99]'
CUE_QUERY="?seed=${ORB_SEED}&practice=1"
CUE_TOGGLE_TICK=6
CUE_CHAT_BEFORE_TICK=10
CUE_CHAT_TICK=11
CUE_LAST_TICK=50
CUE_SOUND_SAMPLES='{"12490":7717,"12497":66150,"12572":66150,"12621":12127,"12622":12127,"12623":12127,"12624":9922}'
CUE_SOUNDS='[[5,12490],[12.4,12624],[15.87,12621],[19.8,12622],[22.8,12623],[32.1,12572],[39,12497],[43.1,12624],[44.7,12621],[46.8,12622],[48.3,12623]]'
CUE_SOUND_WINDOW='[4,50]'
CUE_SPAWN_HEARD_UNTIL=40
CUE_CHAT="Ocellus manipulates your lifeforce!"
AUTOPLAY_POLICY_JS='(() => { const Native = window.AudioContext; if (!Native) return; const made = []; window.__audioContexts = made; window.AudioContext = class extends Native { constructor(...args) { super(...args); made.push(this); void this.suspend(); } }; })();'
VIEWPORT_RENDERS_JS='(() => { const renders = (window.__viewportRenders = { count: 0 }); window.__THREE_DEVTOOLS__ = new EventTarget(); window.__THREE_DEVTOOLS__.addEventListener("observe", ({ detail }) => { if (detail?.isWebGLRenderer !== true) return; const render = detail.render; detail.render = function (...args) { if (this.domElement.width * this.domElement.height > 1) renders.count++; return Reflect.apply(render, this, args); }; }); })();'
PRODUCTION_PORT="${VERIFY_PRODUCTION_PORT:-8003}"
PERF_GATE="src/perf/perfGate.json"
PRODUCTION_QUERY="?seed=1&practice=1"
PRODUCTION_P3_QUERY="?phase=p3&seed=1"
PRODUCTION_WATCH_SECONDS=20
PRODUCTION_ORBS='["99","99","100","100"]'
PRODUCTION_ORBS_JS='(() => { const orbs = { framesSinceFirst: 0, blankSinceFirst: 0, first: null, last: null }; window.__orbs = orbs; let frame = []; const fillText = CanvasRenderingContext2D.prototype.fillText; CanvasRenderingContext2D.prototype.fillText = function (text, ...rest) { if (this.textAlign === "center" && this.font.endsWith("px Stats_11") && this.fillStyle !== "#000000" && /^\d+$/.test(String(text))) frame.push(String(text)); return fillText.call(this, text, ...rest); }; const close = () => { if (frame.length > 0) { orbs.first ??= frame; orbs.last = frame; } if (orbs.first) { orbs.framesSinceFirst++; if (frame.length === 0) orbs.blankSinceFirst++; } frame = []; requestAnimationFrame(close); }; requestAnimationFrame(close); })();'
PRESENT_QUERY="?seed=1&practice=1"
PRESENT_RESIZED_VIEWPORT="1000 700"
PRESENT_DEVICE_SCALE=2
PRESENT_RESIZED_TILE='{"x":8,"y":3}'
PRESENT_SCALED_TILE='{"x":10,"y":1}'
PRESENT_CENTRE_TILE='{"x":5,"y":5}'
PRESENT_CENTRE_HALF_PX=30
PRESENT_LIT_LEVEL_SUM=30
PRESENT_DRAWN_MIN_SHARE=10
PRESENT_LOST_MAX_SHARE=5
PRESENT_LEVEL_TOLERANCE=2
PRESENT_MAX_OFF_SHARE=1
PRESENT_HOLD_MS=2000
PRESENT_LOST_MS=1500
PRESENT_CONTEXT_LOST_LOG="[osrs-sdk] WebGL context lost while rendering the 3D viewport"
PRESENT_FRAME_WAIT_LIMIT=120
PRESENT_WEBGL_HOOKS_JS='(() => { const contexts = []; window.__webglContexts = contexts; window.__webglClears = 0; for (const Canvas of [HTMLCanvasElement, OffscreenCanvas]) { const getContext = Canvas.prototype.getContext; Canvas.prototype.getContext = function (type, ...rest) { const context = getContext.call(this, type, ...rest); if (type === "webgl2" && context && !contexts.includes(context)) contexts.push(context); return context; }; } const clear = WebGL2RenderingContext.prototype.clear; WebGL2RenderingContext.prototype.clear = function (...args) { window.__webglClears++; return clear.apply(this, args); }; })();'
# Phase 4 as RuneLite fight logs recorded on 2026-10-23 show it: the lead-in, an orb taken by a player waiting on it, and a rift kill's reset.
RECORDED_LEAD_IN_QUERY="?seed=100&weapon=blowpipe"
RECORDED_RING_TILE='{"x":5,"y":3}'
RECORDED_BOSS_TILE='{"x":5,"y":5}'
RECORDED_LEAD_IN_SHOT_TICK=4
RECORDED_LEAD_IN_LAST_TICK=9
RECORDED_LEAD_IN_EXPECTED='{"states":[[4,"present-damageable"],[8,"present-out-of-melee-reach"]],"judged":[[7,"passed",21],[9,"passed",0]],"bossHp":[7,{"atBossStep":1313,"atPostTick":1292}]}'
RECORDED_ORB_QUERY="?seed=75&practice=1&weapon=blowpipe"
RECORDED_ORB_TILE='{"x":9,"y":4}'
RECORDED_ORB_CLICK_TICK=12
RECORDED_ORB_DODGE_MARK=17
RECORDED_ORB_LAST_TICK=25
RECORDED_ORB_EXPECTED='{"matured":[[24,{"x":9,"y":4}]],"returned":[[24,{"requested":49,"applied":49,"beforeHp":7,"afterHp":56}]]}'
RECORDED_RIFT_QUERY="?seed=1&practice=1&weapon=blowpipe"
RECORDED_FIRST_RIFT="rift-67-1"
RECORDED_SECOND_RIFT="rift-67-0"
RECORDED_RIFT_FIRST_TICK=68
RECORDED_RIFT_SECOND_TICK=72
RECORDED_RIFT_LAST_TICK=79
RECORDED_RIFT_EXPECTED='{"hits":[[71,"rift-67-1","ranged",24],[73,"rift-67-1","ranged",20],[75,"rift-67-0","ranged",24],[76,"rift-67-0","ranged",24]],"destroyed":[[74,"rift-67-1",{"before":2,"after":0}],[77,"rift-67-0",{"before":0,"after":0}]]}'
CREDIT_LINE="Created using intellectual property belonging to Jagex Limited under the terms of Jagex's Fan Content Policy. This content is not endorsed by or affiliated with Jagex."

set +a

log() {
  echo "verify: $*"
  [[ -z "${UNIT_LOG:-}" ]] || echo "verify: $*" >>"$UNIT_LOG"
}

json() {
  node -e 'let s="";process.stdin.on("data",d=>s+=d).on("end",()=>{let v=JSON.parse(s);for(const k of process.argv[1].split(".").filter(Boolean))v=v?.[k];process.stdout.write(typeof v==="string"?v:JSON.stringify(v))})' "$1"
}

ensure_deps() {
  scripts/install-beta-sdk.sh --check && return 0
  log "installing dependencies and the beta SDK"
  npm ci --no-audit --no-fund && scripts/install-beta-sdk.sh
}

manifest_ready() {
  node_modules/.bin/tsx src/assetBundle/check.ts
}

stage_build() {
  npm run build >"$VERIFY_DIR/build.log" 2>&1
}

stage_types() {
  npm run typecheck >"$VERIFY_DIR/types.log" 2>&1 && npm run check-types >>"$VERIFY_DIR/types.log" 2>&1
}

run_vitest() {
  npm test -- --reporter=default --reporter=json --outputFile.json="$VERIFY_DIR/vitest.json" >"$VERIFY_DIR/test.log" 2>&1
}

count_vitest() {
  local passed
  passed="$(json numPassedTests <"$VERIFY_DIR/vitest.json")"
  log "vitest passed ${passed} tests"
  [[ "$passed" -gt 0 ]]
}

stage_test() {
  if [[ "$TEST_SCOPE" == affected ]]; then
    stage_test_affected
    return
  fi
  run_vitest || return 1
  count_vitest
}

stage_test_affected() {
  local base scope reason passed failed decision changed=()
  base="$(git rev-parse --verify "${VERIFY_PLAN_BASE:-$(git merge-base origin/main HEAD)}^{commit}")" || { log "test: no base revision; set VERIFY_PLAN_BASE"; return 1; }
  mapfile -t changed < <(changed_paths "$base")
  decision="$(node scripts/verify/affected-tests.mjs "${changed[@]}")" || return 1
  scope="$(printf '%s\n' "$decision" | sed -n '1p')"
  reason="$(printf '%s\n' "$decision" | sed -n '2p')"
  log "test: ${reason}"
  case "$scope" in
    none) return 0 ;;
    all)
      run_vitest || return 1
      count_vitest
      ;;
    related)
      node_modules/.bin/vitest run --changed "$base" --reporter=default --reporter=json --outputFile.json="$VERIFY_DIR/vitest.json" >"$VERIFY_DIR/test.log" 2>&1 || return 1
      passed="$(json numPassedTests <"$VERIFY_DIR/vitest.json")"
      failed="$(json numFailedTests <"$VERIFY_DIR/vitest.json")"
      if [[ "$passed" == 0 && "$failed" == 0 ]]; then
        log "test: the related selection ran no test, so the suite runs"
        run_vitest || return 1
        count_vitest
        return
      fi
      log "vitest passed ${passed} tests"
      [[ "$passed" -gt 0 ]]
      ;;
    *) log "test: unknown scope ${scope}"; return 1 ;;
  esac
}

stage_assets() {
  local flags=(--cache-dir "$OSRS_CACHE_DIR" --reader-path "$OSRS_CACHE_READER")
  if manifest_ready >"$VERIFY_DIR/assets.log" 2>&1; then
    log "assets: public/osrs-assets already has every configured asset and sprite, skipping the model rebuild" | tee -a "$VERIFY_DIR/assets.log"
    npm run item-icons -- "${flags[@]}" >>"$VERIFY_DIR/assets.log" 2>&1
    return
  fi
  npm run assets -- "${flags[@]}" >>"$VERIFY_DIR/assets.log" 2>&1 && manifest_ready
}

stage_bundle() {
  manifest_ready >"$VERIFY_DIR/bundle.log" 2>&1 || { log "bundle: public/osrs-assets is stale or incomplete; scripts/verify.sh assets rebuilds it"; return 1; }
}

parity_fights() {
  PARITY_OUT="$1" node node_modules/.bin/vitest run --config test/parity/vitest.config.mts
}

stage_parity() {
  local base cache head="$VERIFY_DIR/parity/head.json" src="$VERIFY_DIR/parity/base-src"
  base="$(git rev-parse --verify "${VERIFY_PARITY_BASE:-$(git merge-base origin/main HEAD)}^{commit}")" || { log "parity: no base revision; set VERIFY_PARITY_BASE"; return 1; }
  cache="$ROOT/.verify/parity/${base}-$(cat test/parity/* | shasum -a 256 | cut -c1-12).json"
  mkdir -p "$VERIFY_DIR/parity" "$ROOT/.verify/parity"
  if [[ -f "$cache" ]]; then
    log "parity: base ${base} recorded in ${cache}"
  else
    log "parity: recording the seeded fights at base ${base}"
    mkdir -p "$src" && git archive "$base" | tar -x -C "$src" && install_parity_harness "$src" || { log "parity: the base tree could not be exported"; return 1; }
    if git diff --quiet "$base" -- package.json package-lock.json scripts/install-beta-sdk.sh; then
      ln -s "$ROOT/node_modules" "$src/node_modules"
    else
      log "parity: the base pins other dependencies; installing them"
      (cd "$src" && npm ci --no-audit --no-fund && scripts/install-beta-sdk.sh) >"$VERIFY_DIR/parity/base-install.log" 2>&1 || { log "parity: the base install failed"; return 1; }
    fi
    (cd "$src" && parity_fights "$cache.tmp") >"$VERIFY_DIR/parity/base.log" 2>&1 && mv "$cache.tmp" "$cache" || { log "parity: the base fights did not run; see ${VERIFY_DIR}/parity/base.log"; return 1; }
    rm -rf "$src"
  fi
  parity_fights "$head" >"$VERIFY_DIR/parity/head.log" 2>&1 || { log "parity: the head fights did not run; see ${VERIFY_DIR}/parity/head.log"; return 1; }
  node scripts/verify/parity.mjs "$cache" "$head" "$PARITY_EXPECTED" 2>&1 | tee "$VERIFY_DIR/parity/verdict.txt"
  return "${PIPESTATUS[0]}"
}

port_listener() {
  lsof -nP -iTCP:"$VERIFY_PORT" -sTCP:LISTEN -t 2>/dev/null
}

process_start() {
  ps -p "$1" -o lstart= 2>/dev/null
}

serve() {
  case "$VERIFY_PORT" in 8000 | 8001)
    log "port ${VERIFY_PORT} belongs to another trainer; refusing to use it"
    return 1
    ;;
  esac
  if [[ -f "$STATE_FILE" ]]; then
    log "an instance is already recorded in ${STATE_FILE}; run scripts/verify.sh stop first"
    return 1
  fi
  if [[ -n "$(port_listener)" ]]; then
    log "port ${VERIFY_PORT} is already in use by PID $(port_listener); not starting a second instance"
    return 1
  fi
  manifest_ready || { log "assets missing: run scripts/verify.sh assets"; return 1; }

  node node_modules/.bin/webpack serve --mode development --no-color --host 127.0.0.1 --port "$VERIFY_PORT" \
    >"$VERIFY_DIR/server.log" 2>&1 &
  local pid=$!
  LAUNCHED_PID=$pid
  printf 'pid=%s\nstarted=%s\nport=%s\nevidence=%s\nrevision=%s\n' \
    "$pid" "$(process_start "$pid")" "$VERIFY_PORT" "$VERIFY_DIR" "$(git rev-parse HEAD)" >"$STATE_FILE"
  cp "$STATE_FILE" "$VERIFY_DIR/server.pid"
  log "started dev server PID ${pid} on ${URL}"

  for _ in $(seq 1 120); do
    if curl -sf -o /dev/null "$URL" && grep -q "compiled successfully" "$VERIFY_DIR/server.log"; then
      return 0
    fi
    kill -0 "$pid" 2>/dev/null || { log "dev server exited; see ${VERIFY_DIR}/server.log"; return 1; }
    sleep 1
  done
  log "dev server did not become ready within 120s"
  return 1
}

state() {
  sed -n "s/^$1=//p" "$STATE_FILE"
}

doctor() {
  [[ -f "$STATE_FILE" ]] || { log "doctor: no recorded instance"; return 1; }
  local pid page manifest problems=0
  pid="$(state pid)"
  if [[ "$(process_start "$pid")" != "$(state started)" ]]; then
    log "doctor: recorded PID ${pid} is not running (or the PID was reused)"
    problems=1
  fi
  if [[ "$(port_listener)" != "$pid" ]]; then
    log "doctor: port $(state port) is held by '$(port_listener)', not the recorded PID ${pid}"
    problems=1
  fi
  if ! page="$(curl -sf "http://127.0.0.1:$(state port)/")"; then
    log "doctor: page request failed"
    problems=1
  elif ! grep -q "<title>Archive Ocellus Trainer</title>" <<<"$page"; then
    log "doctor: page title is not Archive Ocellus Trainer"
    problems=1
  fi
  if ! manifest="$(curl -sf "http://127.0.0.1:$(state port)/osrs-assets/manifest.json")"; then
    log "doctor: manifest request failed"
    problems=1
  elif ! grep -q "\"npc-${BOSS_NPC}\"" <<<"$manifest"; then
    log "doctor: served manifest has no npc-${BOSS_NPC}"
    problems=1
  fi
  if [[ "$(state revision)" != "$(git rev-parse HEAD)" ]] || [[ -n "$(git status --porcelain --untracked-files=no)" ]]; then
    log "doctor: served tree differs from HEAD $(git rev-parse --short HEAD) (started at $(state revision), or tracked files are modified)"
  fi
  [[ $problems -eq 0 ]] && log "doctor: instance PID ${pid} on port $(state port) is healthy"
  return $problems
}

stop() {
  [[ -f "$STATE_FILE" ]] || { log "stop: no recorded instance"; return 0; }
  local pid evidence port
  pid="$(state pid)"
  evidence="$(state evidence)"
  port="$(state port)"
  if [[ "$(process_start "$pid")" == "$(state started)" ]]; then
    kill "$pid"
    for _ in $(seq 1 20); do
      kill -0 "$pid" 2>/dev/null || break
      sleep 0.5
    done
  fi
  if kill -0 "$pid" 2>/dev/null && [[ "$(process_start "$pid")" == "$(state started)" ]]; then
    log "stop: PID ${pid} is still running"
    return 1
  fi
  rm "$STATE_FILE"
  log "stop: PID ${pid} is gone; evidence kept in ${evidence}" | tee -a "$evidence/cleanup.log"
  [[ -z "$(VERIFY_PORT=$port port_listener)" ]] || { log "stop: port ${port} is still held by $(VERIFY_PORT=$port port_listener)"; return 1; }
}

START_ON_LOAD=1

BROWSER_SESSIONS_BEGUN=

session_listed() {
  local list status=0
  list="$(agent-browser session list 2>&1)" || status=$?
  [[ $status -eq 0 ]] || { printf '%s\n' "$list" >&2; return 2; }
  grep -qxF "  $1" <<<"$list"
}

begin_browser_session() {
  local begun waited listed
  [[ -n "${BROWSER_SESSION:-}" ]] || return 1
  while IFS= read -r begun; do
    [[ "$begun" == "$BROWSER_SESSION" ]] && return 0
  done <<<"${BROWSER_SESSIONS_BEGUN}"
  # A daemon already bound to this name ignores a later --init-script and keeps the previous page errors.
  session_listed "$BROWSER_SESSION"
  listed=$?
  [[ $listed -ne 2 ]] || return 1
  if [[ $listed -eq 0 ]]; then
    agent-browser --session "$BROWSER_SESSION" close || return 1
    waited=0
    while true; do
      session_listed "$BROWSER_SESSION"
      listed=$?
      [[ $listed -ne 2 ]] || return 1
      [[ $listed -ne 0 ]] && break
      (( waited >= 100 )) && { log "browser session ${BROWSER_SESSION} stayed listed after close"; return 1; }
      sleep 0.1
      waited=$((waited + 1))
    done
  fi
  BROWSER_SESSIONS_BEGUN="${BROWSER_SESSIONS_BEGUN}"$'\n'"${BROWSER_SESSION}"
}

ab() {
  begin_browser_session || return
  agent-browser --session "$BROWSER_SESSION" "$@" || return
  [[ "$START_ON_LOAD" == 1 && ( "$1" == open || "$1" == reload ) && "${2:-}" != about:blank ]] || return 0
  start_run
}

wait_for_start() {
  ab wait --fn "document.getElementById('start')?.checkVisibility() === true && document.getElementById('trainer-loading') === null" --timeout 120000 >/dev/null
}

start_run() {
  wait_for_start && ab click "#start" >/dev/null || { log "Start never showed or was not clicked" >&2; return 1; }
}

reloaded_from() {
  ab wait --fn "performance.timeOrigin !== $1 && document.getElementById('start')?.checkVisibility() === true && document.getElementById('trainer-loading') === null" --timeout 120000 >/dev/null || return 1
  [[ "$START_ON_LOAD" == 1 ]] || return 0
  start_run && fight_tick_at_least 0 120000
}

probe() {
  ab --json eval "window.__archiveOcellusProbe.$1" | json data.result
}

fight_tick_at_least() {
  ab wait --fn "(window.__archiveOcellusProbe?.snapshot().fight?.run.tick ?? -1) >= $1" --timeout "$2" >/dev/null
}

canvas_centre() {
  local box
  box="$(ab --json get box "#world")" || return 1
  CL=$(json data.x <<<"$box") CT=$(json data.y <<<"$box") CW=$(json data.width <<<"$box") CH=$(json data.height <<<"$box")
  CX=$(( CL + CW / 2 ))
  CY=$(( CT + CH / 2 ))
}

# Panel coordinates were measured on a 1280x800 canvas at the page's top left. The SDK anchors its tabs, prayers and
# inventory to the canvas's bottom right and its minimap orbs to the top right, so a point keeps its distance from those edges.
panel_point() {
  canvas_centre || return 1
  PX=$(( CL + CW - (1280 - $1) ))
  if (( $2 < 400 )); then PY=$(( CT + $2 )); else PY=$(( CT + CH - (800 - $2) )); fi
}

click_panel() {
  panel_point "$1" "$2" && click_at "$PX" "$PY"
}

# Offsets from the canvas centre to a panel point that sat at (640 + $1, 400 + $2) on the measured canvas.
panel_offset() {
  panel_point $(( 640 + $1 )) $(( 400 + $2 )) || return 1
  PDX=$(( PX - CX )) PDY=$(( PY - CY ))
}

click_after_tick() {
  local tick=$1 x=$((CX + $2)) y=$((CY + $3)) hit
  # Arm on the previous tick. The click then runs in the page on the first frame of this tick, before another CDP turn can land it a tick late.
  if (( tick > 0 )); then fight_tick_at_least $((tick - 1)) 90000 || return 1; fi
  hit="$(ab eval "new Promise((done) => {
    const tick = ${tick}, x = ${x}, y = ${y};
    const fire = () => {
      const world = document.querySelector('#world');
      if (document.elementFromPoint(x, y) !== world) return done(false);
      for (const type of ['mousedown', 'mouseup']) world.dispatchEvent(new MouseEvent(type, { bubbles: true, cancelable: true, view: window, button: 0, buttons: type === 'mousedown' ? 1 : 0, clientX: x, clientY: y }));
      done(true);
    };
    const wait = () => ((window.__archiveOcellusProbe?.snapshot().fight?.run.tick ?? -1) >= tick ? fire() : requestAnimationFrame(wait));
    wait();
  })")" || return 1
  [[ "$hit" == true ]] || { [[ "$hit" == false ]] && log "click after tick ${tick} covered"; return 1; }
}

shot_after_tick() {
  printf '[["wait","--fn","(window.__archiveOcellusProbe?.snapshot().fight?.run.tick ?? -1) >= %d","--timeout","30000"],["wait","%d"],["screenshot","%s"]]' \
    "$1" "$2" "$VERIFY_DIR/$3" | ab batch --bail >/dev/null
}

start_frame_clock() {
  ab eval "$(<scripts/verify/frame-clock.js)" >/dev/null
}

arm_shot() {
  ab eval "window.__frameClock.at({ kind: '$1', tick: $2, fraction: $3 }, { kind: 'shot', name: '$4' })" >/dev/null
}

take_shot() {
  local name=$1 tick=$2 taken
  ab wait --fn "window.__frameClock.done['${name}'] != null" --timeout 30000 >/dev/null || return 1
  taken="$(ab --json eval "window.__frameClock.done['${name}']" | node -e 'let s="";process.stdin.on("data",(d)=>s+=d).on("end",()=>{const record=JSON.parse(s).data.result; if (record.dropped==="no-drawn-frame") { process.stdout.write("dropped"); return; } const { png, ...at } = record; require("fs").writeFileSync(process.argv[1],Buffer.from(png.replace(/^data:image\/png;base64,/,""),"base64")); process.stdout.write(JSON.stringify(at)); })' "$VERIFY_DIR/$name")" || return 1
  [[ "$taken" != dropped ]] || { log "${name} dropped: no-drawn-frame"; return 1; }
  log "${name} copied at ${taken}"
  [[ "$(json tick <<<"$taken")" == "$tick" ]] || { log "${name} missed tick ${tick}"; return 1; }
}

save_settings() {
  ab eval "(() => { const key = '${SOUND_SETTINGS_KEY}', saved = JSON.parse(localStorage.getItem(key) ?? '{\"version\":1,\"values\":{}}'); saved.values = { ...saved.values, ...$1 }; localStorage.setItem(key, JSON.stringify(saved)); })()" >/dev/null
}

save_sound_settings() {
  save_settings "{ playsAudio: $1, playsAreaAudio: $1 }"
}

record_audio_starts() {
  start_frame_clock && ab eval "window.__frameClock.recordAudio()" >/dev/null
}

record_overhead_draws() {
  ab eval '(() => {
    const draws = {};
    window.__overheadDraws = draws;
    const tick = () => {
      const run = window.__archiveOcellusProbe?.snapshot().fight?.run;
      return run?.kind === "running" ? run.tick : null;
    };
    const at = (t) => (draws[t] ??= { frames: 0, sprites: [] });
    for (const context of [CanvasRenderingContext2D, OffscreenCanvasRenderingContext2D]) {
      const drawImage = context.prototype.drawImage;
      context.prototype.drawImage = function (image, ...rest) {
        const sprite = /\/sprites\/(\d+-\d+)\.png$/.exec(image?.src ?? "")?.[1];
        const t = sprite === undefined ? null : tick();
        if (t !== null && !at(t).sprites.includes(sprite)) at(t).sprites.push(sprite);
        return drawImage.call(this, image, ...rest);
      };
    }
    const frame = () => {
      const t = tick();
      if (t !== null) at(t).frames++;
      requestAnimationFrame(frame);
    };
    frame();
  })()' >/dev/null
}

step_entry() {
  echo "$(($2 - 1))|{ x: probe.snapshot().player.x + ($1), y: probe.snapshot().player.y }|click|0"
}

# Steps $1 tiles along the player's row on the tick before each mark, turning back each time.
step_on_marks() {
  local dx="$1" mark plan=()
  shift
  for mark in "$@"; do
    plan+=("$(step_entry "$dx" "$mark")")
    dx=$((-dx))
  done
  click_plan "steps before marks $*" "${plan[@]}"
}

drive_walk() {
  local before after credit
  before="$(probe "snapshot()")"
  echo "$before" >"$VERIFY_DIR/before.json"
  ab screenshot "$VERIFY_DIR/before.png" >/dev/null || { log "before screenshot failed"; return 1; }
  tile_pixel before-centre "$PRESENT_CENTRE_TILE" now || return 1
  echo "{\"x\":${CLICK_X},\"y\":${CLICK_Y}}" >"$VERIFY_DIR/before-centre.json"

  credit="$(ab --json get text "#credit_line" | json data.text)"
  [[ "$credit" == "$CREDIT_LINE" ]] || { log "credit line text differs: ${credit}"; return 1; }
  [[ "$(ab --json is visible "#credit_line" | json data.visible)" == "true" ]] || { log "credit line is not visible"; return 1; }

  click_tile walk "$WALK_TARGET_TILE" now || return 1
  echo "{\"x\":${CLICK_X},\"y\":${CLICK_Y}}" >"$VERIFY_DIR/click.json"

  ab wait --fn "(() => { const s = window.__archiveOcellusProbe.snapshot(), spawn = ${SPAWN_TILE}; return (s.player.x !== spawn.x || s.player.y !== spawn.y) && s.player.x === s.destination.x && s.player.y === s.destination.y; })()" \
    --timeout 15000 >/dev/null || log "player did not settle on a new tile after the click"
  after="$(probe "snapshot()")"
  echo "$after" >"$VERIFY_DIR/after.json"
  ab wait 1200 >/dev/null
  ab screenshot "$VERIFY_DIR/after.png" >/dev/null || { log "after screenshot failed"; return 1; }
}

click_past_the_edge() {
  click_tile edge "$EDGE_ORDER_TILE" now || return 1
  ab wait --fn "(() => { const s = window.__archiveOcellusProbe.snapshot(), stop = ${EDGE_STOP_TILE}; return s.player.x === stop.x && s.player.y === stop.y; })()" \
    --timeout 15000 >/dev/null || log "player never stopped on the edge tile"
}

drive_edge() {
  local arrived
  click_past_the_edge || return 1
  echo "{\"x\":${CLICK_X},\"y\":${CLICK_Y}}" >"$VERIFY_DIR/edge-click.json"
  arrived="$(probe "snapshot()")"
  echo "$arrived" >"$VERIFY_DIR/edge-arrived.json"
  ab wait --fn "window.__archiveOcellusProbe.snapshot().tick >= $(json tick <<<"$arrived") + ${EDGE_HOLD_TICKS}" --timeout 15000 >/dev/null
  probe "snapshot()" >"$VERIFY_DIR/edge.json"
  ab screenshot "$VERIFY_DIR/edge.png" >/dev/null || { log "edge screenshot failed"; return 1; }
}

record_boss_bar() {
  ab eval '(() => {
    const bar = {};
    window.__bossBar = bar;
    const fillText = CanvasRenderingContext2D.prototype.fillText;
    CanvasRenderingContext2D.prototype.fillText = function (text, ...rest) {
      const t = /^\d+ \/ \d+ \(\d+\.\d%\)$/.test(String(text)) ? window.__archiveOcellusProbe?.snapshot().fight?.run.tick : undefined;
      if (t !== undefined && !(bar[t] ??= []).includes(String(text))) bar[t].push(String(text));
      return fillText.call(this, text, ...rest);
    };
  })()' >/dev/null
}

drive_lead_in() {
  record_boss_bar || { log "the boss bar probe was not installed"; return 1; }
  fight_tick_at_least 0 90000 || { log "the boss never took its first P4 step"; return 1; }
  ab screenshot "$VERIFY_DIR/hidden.png" >/dev/null || { log "lead-in screenshot failed"; return 1; }
  probe "snapshot()" >"$VERIFY_DIR/hidden.json"
}

drive_flood_shot() {
  click_boss void-shot "$FLOOD_DAMAGE_TICK" || { log "the boss was not clicked across the flood"; return 1; }
  echo "{\"x\":${CLICK_X},\"y\":${CLICK_Y}}" >"$VERIFY_DIR/attack-click.json"
  ab wait --fn "window.__archiveOcellusProbe.log().rows.some((row) => row.tick >= ${FLOOD_DAMAGE_TICK} && row.combatDraws > 0)" \
    --timeout 15000 >/dev/null || log "the bow never fired across the flood"
  tile_pixel void-shot "$RECORDED_RING_TILE" now click || return 1
  echo "{\"x\":${CLICK_X},\"y\":${CLICK_Y}}" >"$VERIFY_DIR/ring-click.json"
  fight_tick_at_least "$FLOOD_RING_SCREENSHOT_TICK" 30000 || { log "the boss never stepped to P4 tick ${FLOOD_RING_SCREENSHOT_TICK}"; return 1; }
  ab screenshot "$VERIFY_DIR/flood-ring.png" >/dev/null || { log "flood screenshot failed"; return 1; }
}

drive_cycle() {
  fight_tick_at_least 12 30000 || { log "the boss never stepped to P4 tick 12"; return 1; }
  ab screenshot "$VERIFY_DIR/boss.png" >/dev/null || { log "boss screenshot failed"; return 1; }
  ab --json eval "window.__bossBar" | json data.result >"$VERIFY_DIR/boss-bar.json" || { log "boss bar capture failed"; return 1; }
  tile_pixel cycle-ring "$RECORDED_RING_TILE" "$CYCLE_RING_TICK" click || { log "the ring was not clicked at P4 tick ${CYCLE_RING_TICK}"; return 1; }
  echo "{\"x\":${CLICK_X},\"y\":${CLICK_Y}}" >"$VERIFY_DIR/cycle-ring-click.json"
  fight_tick_at_least "$CYCLE_LAST_TICK" 90000 || { log "the boss never stepped to P4 tick ${CYCLE_LAST_TICK}"; return 1; }
  probe "snapshot()" >"$VERIFY_DIR/cycle-snapshot.json"
  probe "log()" >"$VERIFY_DIR/cycle.json"
  ab console >"$VERIFY_DIR/console.log" 2>&1 || { log "console capture failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/page-errors.json" || { log "page error capture failed"; return 1; }
}

open_settings() {
  [[ "$(ab --json eval "document.getElementById('phone_menu')?.getAttribute('aria-expanded') === 'false'" | json data.result)" != true ]] || ab click "#phone_menu" >/dev/null || { log "the phone Menu button did not respond"; return 1; }
}

drive_void_shot() {
  open_ticking "$VOID_SHOT_QUERY" || return 1
  click_tile void-shot "$WALK_TARGET_TILE" now || return 1
  ab wait --fn "(() => { const p = window.__archiveOcellusProbe.snapshot().player, t = ${WALK_TARGET_TILE}; return p.x === t.x && p.y === t.y; })()" \
    --timeout 15000 >/dev/null || log "the player did not reach the walk target"
  ab wait 1200 >/dev/null
  click_past_the_edge || return 1
  drive_flood_shot || return 1
  fight_tick_at_least "$FLOOD_LAST_TICK" 30000 || { log "the void shot page never stepped to P4 tick ${FLOOD_LAST_TICK}"; return 1; }
  probe "log()" >"$VERIFY_DIR/void-shot.json"
  ab console >"$VERIFY_DIR/void-shot-console.log" 2>&1 || { log "console capture failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/void-shot-page-errors.json" || { log "page error capture failed"; return 1; }
}

click_at() {
  ab mouse move "$1" "$2" >/dev/null && ab mouse down left >/dev/null && ab mouse up left >/dev/null
}

click_inventory_slot() {
  click_panel $((LOADOUT_SLOT_X + $1 % 4 * LOADOUT_SLOT_DX)) $((LOADOUT_SLOT_Y + $1 / 4 * LOADOUT_SLOT_DY))
}

glaives_landed() {
  ab wait --fn "window.__archiveOcellusProbe.log().rows.flatMap((row) => row.events).filter((event) => event.kind === 'player-hit-judged').length >= $1" \
    --timeout 15000 >/dev/null
}

loadout_expectations() {
  TIER_LOADOUT_EXPECTATIONS="$(node_modules/.bin/tsx scripts/verify/loadout-expectations.ts)" || return 1
  export TIER_LOADOUT_EXPECTATIONS
}

drive_loadouts() {
  loadout_expectations || return 1
  local slot box
  ab open "${URL}${LOADOUT_QUERY}" >/dev/null || return 1
  fight_tick_at_least 9 120000 || { log "the loadout drill never stepped to P4 tick 9"; return 1; }
  probe "snapshot().fight" >"$VERIFY_DIR/loadout-before.json"
  click_panel "$LOADOUT_INVENTORY_TAB_X" "$LOADOUT_INVENTORY_TAB_Y" || return 1
  ab wait 600 >/dev/null
  ab screenshot "$VERIFY_DIR/loadout-ranged.png" >/dev/null || { log "ranged setup screenshot failed"; return 1; }
  probe "snapshot().icons" >"$VERIFY_DIR/icons.json"
  click_panel "$LOADOUT_EQUIPMENT_TAB_X" "$LOADOUT_EQUIPMENT_TAB_Y" || return 1
  ab wait 600 >/dev/null
  ab screenshot "$VERIFY_DIR/equipment-ranged.png" >/dev/null || { log "ranged equipment tab screenshot failed"; return 1; }
  click_panel "$LOADOUT_INVENTORY_TAB_X" "$LOADOUT_INVENTORY_TAB_Y" || return 1
  ab wait 600 >/dev/null

  for slot in $LOADOUT_SWITCH_SLOTS; do
    click_inventory_slot "$slot" || return 1
    ab wait 150 >/dev/null
  done
  ab wait 1200 >/dev/null
  probe "snapshot().fight" >"$VERIFY_DIR/loadout-after.json"
  ab screenshot "$VERIFY_DIR/loadout-melee.png" >/dev/null || { log "switched setup screenshot failed"; return 1; }

  click_inventory_slot "$LOADOUT_SPECIAL_SLOT" || return 1
  ab wait 700 >/dev/null
  click_panel "$LOADOUT_SPECIAL_ORB_X" "$LOADOUT_SPECIAL_ORB_Y" || return 1
  click_boss loadout now || { log "the boss was not clicked for the special attack"; return 1; }
  ab wait --fn "window.__archiveOcellusProbe.snapshot().fight.player.specialEnergy < 100" --timeout 15000 >/dev/null || log "the special attack was not spent"
  glaives_landed 2 || log "the glaives never landed"
  probe "snapshot().fight" >"$VERIFY_DIR/loadout-spec.json"
  probe "log()" >"$VERIFY_DIR/loadout-spec-log.json"
  ab wait 1200 >/dev/null
  ab screenshot "$VERIFY_DIR/loadout-spec.png" >/dev/null || { log "special attack screenshot failed"; return 1; }
  click_panel "$LOADOUT_EQUIPMENT_TAB_X" "$LOADOUT_EQUIPMENT_TAB_Y" || return 1
  ab wait 600 >/dev/null
  ab screenshot "$VERIFY_DIR/equipment-melee.png" >/dev/null || { log "equipment tab screenshot failed"; return 1; }
  ab console >"$VERIFY_DIR/loadout-console.log" 2>&1 || { log "console capture failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/loadout-page-errors.json" || { log "page error capture failed"; return 1; }

  local loaded
  loaded="$(ab --json eval "performance.timeOrigin" | json data.result)" || return 1
  ab select "#start_weapon" melee >/dev/null && ab click "#restart_fight" >/dev/null || { log "Start with did not accept melee"; return 1; }
  ab wait --fn "new URLSearchParams(location.search).get('weapon') === 'melee'" --timeout 30000 >/dev/null || { log "restart did not load weapon=melee"; return 1; }
  reloaded_from "$loaded" || { log "the melee page never started"; return 1; }
  fight_tick_at_least 1 120000 || { log "the reloaded melee drill never stepped to P4 tick 1"; return 1; }
  probe "snapshot().fight" >"$VERIFY_DIR/loadout-selector.json"
  ab --json errors | json data.errors >"$VERIFY_DIR/loadout-selector-page-errors.json" || { log "page error capture failed"; return 1; }

  ab open "${URL}${START_OPTIONS_QUERY}" >/dev/null || return 1
  fight_tick_at_least 1 120000 || { log "the start options page never stepped to P4 tick 1"; return 1; }
  probe "snapshot().fight" >"$VERIFY_DIR/loadout-start-options.json"
  ab --json errors | json data.errors >"$VERIFY_DIR/loadout-start-options-page-errors.json" || { log "page error capture failed"; return 1; }

  ab open "${URL}${TIER_QUERY}" >/dev/null || return 1
  fight_tick_at_least 1 120000 || { log "the low tier page never stepped to P4 tick 1"; return 1; }
  probe "snapshot().fight" >"$VERIFY_DIR/loadout-tier.json"
  ab --json eval "({ tier: document.getElementById('start_tier')?.value ?? null, starts: [...(document.getElementById('start_weapon')?.options ?? [])].map((option) => option.value), leftOut: document.getElementById('tier_not_simulated')?.textContent ?? null })" | json data.result >"$VERIFY_DIR/loadout-tier-panel.json"
  ab --json errors | json data.errors >"$VERIFY_DIR/loadout-tier-page-errors.json" || { log "page error capture failed"; return 1; }

  ab open "${URL}${EDITOR_QUERY}" >/dev/null || return 1
  fight_tick_at_least 1 120000 || { log "the max tier page never stepped to P4 tick 1"; return 1; }
  ab click "#loadout" >/dev/null || { log "Loadout was not clicked"; return 1; }
  ab wait --fn "document.getElementById('resume')?.checkVisibility() === true && document.getElementById('loadout_editor') !== null" --timeout 10000 >/dev/null || { log "Loadout did not pause the run and open the editor"; return 1; }
  loadout_editor_fit >"$VERIFY_DIR/loadout-editor-fit.json" || { log "the editor fit was not measured"; return 1; }
  ab click "#loadout_editor [aria-label='Take ${EDITOR_SHOP_ITEM}']" >/dev/null || { log "the shop did not offer ${EDITOR_SHOP_ITEM}"; return 1; }
  ab --json eval "({ paused: document.getElementById('resume')?.checkVisibility() === true, preset: document.querySelector('#loadout_editor select')?.selectedOptions[0]?.text ?? null, shop: [...document.querySelectorAll('#loadout_editor [aria-label^=\"Take \"]')].map((entry) => entry.textContent) })" | json data.result >"$VERIFY_DIR/loadout-editor-draft.json"
  loaded="$(ab --json eval "performance.timeOrigin" | json data.result)" || return 1
  ab find role button click --name Apply >/dev/null || { log "Apply was not clicked"; return 1; }
  reloaded_from "$loaded" || { log "Apply did not restart the run"; return 1; }
  fight_tick_at_least 1 120000 || { log "the edited max tier never stepped to P4 tick 1"; return 1; }
  probe "log().header.loadout" >"$VERIFY_DIR/loadout-editor-applied.json"
  ab --json errors | json data.errors >"$VERIFY_DIR/loadout-editor-page-errors.json" || { log "page error capture failed"; return 1; }
}

loadout_editor_fit() {
  ab --json eval "(() => {
    const panel = document.getElementById('right_panel');
    const editor = document.getElementById('loadout_editor');
    const box = editor.getBoundingClientRect();
    const contentRight = box.right - editor.clientLeft - parseFloat(getComputedStyle(editor).paddingRight);
    const slot = (label) => editor.querySelector('[aria-label=\"' + label + '\"]').getBoundingClientRect();
    const bag = [...editor.querySelectorAll('[aria-label^=\"Inventory slot \"]')].map((element) => element.getBoundingClientRect());
    return {
      panel: { scrollWidth: panel.scrollWidth, clientWidth: panel.clientWidth },
      editorPastSidebar: Math.round(box.right - document.getElementById('sidebar').getBoundingClientRect().right),
      pastEditor: [...editor.querySelectorAll('*')].filter((element) => element.getBoundingClientRect().right > contentRight + 0.5).map((element) => element.getAttribute('aria-label') ?? element.tagName.toLowerCase()),
      wornRow: ['Weapon', 'Chest', 'Offhand'].map((label) => ({ left: Math.round(slot(label).left), top: Math.round(slot(label).top) })),
      inventoryColumns: new Set(bag.map(({ left }) => Math.round(left))).size,
      inventoryRows: new Set(bag.map(({ top }) => Math.round(top))).size,
    };
  })()" | json data.result
}

drive_defence_floor() {
  ab open "${URL}${DEFENCE_FLOOR_QUERY}" >/dev/null || return 1
  fight_tick_at_least 1 120000 || { log "the defence floor page never stepped to P4 tick 1"; return 1; }
  probe "snapshot().fight" >"$VERIFY_DIR/defence-floor-start.json"
  click_panel "$LOADOUT_INVENTORY_TAB_X" "$LOADOUT_INVENTORY_TAB_Y" || return 1
  ab wait 600 >/dev/null
  click_inventory_slot "$LOADOUT_SPECIAL_SLOT" || return 1
  ab wait 700 >/dev/null
  click_panel "$LOADOUT_SPECIAL_ORB_X" "$LOADOUT_SPECIAL_ORB_Y" || return 1
  # On a fixed tick, so both Divisions land on the same ticks, and the same side of the explosions' damage cut, on any machine.
  click_boss defence-floor "$DEFENCE_FLOOR_CLICK_TICK" || { log "the boss was not clicked for the special attack"; return 1; }
  ab wait --fn "window.__archiveOcellusProbe.snapshot().fight.player.specialEnergy === 50" --timeout 15000 >/dev/null || log "the first Division was not spent"
  click_panel "$LOADOUT_SPECIAL_ORB_X" "$LOADOUT_SPECIAL_ORB_Y" || return 1
  glaives_landed 2 || log "the first Division's glaives never landed"
  probe "snapshot().fight" >"$VERIFY_DIR/defence-floor-first.json"
  glaives_landed 4 || log "the second Division's glaives never landed"
  probe "snapshot().fight" >"$VERIFY_DIR/defence-floor.json"
  probe "log()" >"$VERIFY_DIR/defence-floor-log.json"
  ab screenshot "$VERIFY_DIR/defence-floor.png" >/dev/null || { log "defence floor screenshot failed"; return 1; }
  ab console >"$VERIFY_DIR/defence-floor-console.log" 2>&1 || { log "console capture failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/defence-floor-page-errors.json" || { log "page error capture failed"; return 1; }
}

record_spec_graphics() {
  ab eval "(() => {
    const seen = (window.__specGraphics = {});
    const read = () => {
      const probe = window.__archiveOcellusProbe, snapshot = probe?.snapshot(), tick = snapshot?.fight?.run.tick ?? -1;
      if (snapshot) for (const id of [...snapshot.graphics.player, ...snapshot.graphics.boss, ...snapshot.graphics.inFlight]) seen[id] ??= tick;
      requestAnimationFrame(read);
    };
    requestAnimationFrame(read);
  })()" >/dev/null
}

wield_carried() {
  local slot
  slot="$(probe "snapshot().fight.player.inventory.indexOf($1)")" || return 1
  (( slot >= 0 )) || { log "item $1 is not carried"; return 1; }
  click_inventory_slot "$slot" && ab wait 700 >/dev/null
}

drive_tier_specs() {
  local name query weapon wear tick cost graphics effect shot
  while IFS='|' read -r name query weapon wear tick cost graphics effect shot; do
    ab open "${URL}?practice=1&${query}" >/dev/null || return 1
    fight_tick_at_least 2 120000 || { log "${name}: the page never stepped to P4 tick 2"; return 1; }
    click_panel "$LOADOUT_INVENTORY_TAB_X" "$LOADOUT_INVENTORY_TAB_Y" || return 1
    ab wait 600 >/dev/null
    [[ "$wear" == - ]] || wield_carried "$wear" || return 1
    [[ "$(probe "snapshot().fight.player.equipped.weapon")" == "$weapon" ]] || wield_carried "$weapon" || return 1
    probe "snapshot().fight" >"$VERIFY_DIR/tier-specs-${name}-before.json"
    [[ "$cost" == - ]] || click_panel "$LOADOUT_SPECIAL_ORB_X" "$LOADOUT_SPECIAL_ORB_Y" || return 1
    start_frame_clock && record_spec_graphics && arm_shot fight "$shot" 0.5 "tier-specs-${name}.png" || return 1
    click_boss "tier-specs-${name}" "$tick" || { log "${name}: the boss was not clicked on P4 tick ${tick}"; return 1; }
    take_shot "tier-specs-${name}.png" "$shot" || log "${name}: the mid-attack shot was not taken"
    ab wait --fn "'${graphics}'.split(',').every((id) => window.__specGraphics[id] !== undefined)" --timeout 20000 >/dev/null || log "${name}: not every graphic was drawn"
    fight_tick_at_least $(( shot + 5 )) 30000 || return 1
    probe "snapshot().fight" >"$VERIFY_DIR/tier-specs-${name}-after.json"
    probe "log().rows.filter((row) => row.tick >= ${tick})" >"$VERIFY_DIR/tier-specs-${name}-log.json"
    ab --json eval "window.__specGraphics" | json data.result >"$VERIFY_DIR/tier-specs-${name}-graphics.json"
    ab --json errors | json data.errors >"$VERIFY_DIR/tier-specs-${name}-page-errors.json" || { log "page error capture failed"; return 1; }
  done <<<"$TIER_SPECS"
}

hover_inventory_slot() {
  panel_point $((LOADOUT_SLOT_X + $1 % 4 * LOADOUT_SLOT_DX)) $((LOADOUT_SLOT_Y + $1 / 4 * LOADOUT_SLOT_DY)) && ab mouse move "$PX" "$PY" >/dev/null
}
right_click_inventory_slot() {
  panel_point $((LOADOUT_SLOT_X + $1 % 4 * LOADOUT_SLOT_DX)) $((LOADOUT_SLOT_Y + $1 / 4 * LOADOUT_SLOT_DY)) && ab mouse move "$PX" "$PY" >/dev/null && ab mouse down right >/dev/null && ab mouse up right >/dev/null
}

drive_supplies() {
  ab open "${URL}${SUPPLY_QUERY}" >/dev/null || return 1
  fight_tick_at_least 1 120000 || { log "the supplies drill never stepped to P4 tick 1"; return 1; }
  click_panel "$LOADOUT_INVENTORY_TAB_X" "$LOADOUT_INVENTORY_TAB_Y" || return 1
  ab wait 600 >/dev/null
  probe "snapshot().fight.player.inventory" >"$VERIFY_DIR/supplies-inventory.json"
  right_click_inventory_slot "$SUPPLY_NAMED_SLOT" || return 1
  ab wait 300 >/dev/null
  probe "snapshot().menu" >"$VERIFY_DIR/item-menu.json"
  ab screenshot "$VERIFY_DIR/item-menu.png" >/dev/null || { log "item menu screenshot failed"; return 1; }
  canvas_centre || { log "canvas box unreadable"; return 1; }
  ab mouse move "$CX" "$CY" >/dev/null && ab wait 200 >/dev/null || return 1
  probe "snapshot().menu" >"$VERIFY_DIR/item-menu-closed.json"
  probe "snapshot().fight.run.tick" >"$VERIFY_DIR/brew-click.json"
  click_inventory_slot "$SUPPLY_BREW_SLOT" || return 1
  ab wait --fn "window.__archiveOcellusProbe.log().rows.some((row) => row.playerAtPostTick.hp > 99)" --timeout 15000 >/dev/null || log "the brew never raised the player's hitpoints"
  probe "log().rows.map((row) => [row.tick, row.playerAtPostTick.hp])" >"$VERIFY_DIR/brew-hp.json"
  ab wait 600 >/dev/null
  ab screenshot "$VERIFY_DIR/brew-heal.png" >/dev/null || { log "brew screenshot failed"; return 1; }
  ab console >"$VERIFY_DIR/supplies-console.log" 2>&1 || { log "console capture failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/supplies-page-errors.json" || { log "page error capture failed"; return 1; }
}

bind_inventory_key() {
  open_settings && ab scrollintoview "#keybinds" >/dev/null && ab click "#keybinds" >/dev/null && ab wait 300 >/dev/null && click_panel "$KEYBIND_INVENTORY_BUTTON_X" "$KEYBIND_INVENTORY_BUTTON_Y" && ab press "$1" >/dev/null && ab wait 300 >/dev/null
}

drive_keybinds() {
  ab open "${URL}${SUPPLY_QUERY}" >/dev/null || return 1
  fight_tick_at_least 1 120000 || { log "the keybinds drill never stepped to P4 tick 1"; return 1; }
  click_panel "$LOADOUT_INVENTORY_TAB_X" "$LOADOUT_INVENTORY_TAB_Y" && ab wait 600 >/dev/null || return 1
  hover_inventory_slot "$SUPPLY_BREW_SLOT" && ab wait 200 >/dev/null || return 1
  open_settings && ab scrollintoview "#keybinds" >/dev/null && ab click "#keybinds" >/dev/null && ab wait 300 >/dev/null || { log "the Keybinds button did not respond"; return 1; }
  probe "snapshot().panel" >"$VERIFY_DIR/keybinds-open.json"
  ab screenshot "$VERIFY_DIR/keybinds.png" >/dev/null || { log "key bindings screenshot failed"; return 1; }
  bind_inventory_key "$KEYBIND_NEW_KEY" || { log "the inventory key was not bound"; return 1; }
  probe "snapshot().panel" >"$VERIFY_DIR/keybinds-bound.json"
  ab --json eval "localStorage.getItem('${SOUND_SETTINGS_KEY}')" | json data.result >"$VERIFY_DIR/keybinds-saved.json" || { log "saved settings capture failed"; return 1; }
  ab open "${URL}${SUPPLY_QUERY}" >/dev/null || return 1
  fight_tick_at_least 1 120000 || { log "the reloaded drill never stepped to P4 tick 1"; return 1; }
  ab press "$KEYBIND_DEFAULT_KEY" >/dev/null && ab wait 300 >/dev/null || return 1
  probe "snapshot().panel" >"$VERIFY_DIR/keybinds-old-key.json"
  ab press "$KEYBIND_NEW_KEY" >/dev/null && ab wait 300 >/dev/null || return 1
  probe "snapshot().panel" >"$VERIFY_DIR/keybinds-reloaded.json"
  ab screenshot "$VERIFY_DIR/keybinds-reloaded.png" >/dev/null || { log "reloaded key screenshot failed"; return 1; }
  bind_inventory_key "$KEYBIND_DEFAULT_KEY" || { log "the default inventory key was not restored"; return 1; }
  probe "snapshot().panel" >"$VERIFY_DIR/keybinds-restored.json"
  ab console >"$VERIFY_DIR/keybinds-console.log" 2>&1 || { log "console capture failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/keybinds-page-errors.json" || { log "page error capture failed"; return 1; }
}

restart_run() {
  ab click "#restart_fight" >/dev/null || return 1
  wait_for_start || { log "Restart never held a new run at Start"; return 1; }
  [[ "$START_ON_LOAD" == 1 ]] || return 0
  start_run && fight_tick_at_least 0 120000
}

wait_until_ticking() {
  ab wait --fn "window.__archiveOcellusProbe?.snapshot().ticking === true && window.__archiveOcellusProbe.snapshot().tick >= 8" --timeout 90000 >/dev/null || { log "the drill never started ticking"; return 1; }
}

open_ticking() {
  ab open "${URL}$1" >/dev/null && wait_until_ticking
}

tile_pixel() {
  click_plan "$1" "$3|$2|${4:-}|${5:-0}"
}

# Each argument is one entry, after|tile|mode|rise, and the entries run in order in one eval, so no CLI turn separates two timed clicks.
# An entry reads, and clicks when its mode is click, none, control, walk, or control-walk, on the first frame of tick $after, $rise pixels above the tile's centre. A click whose page is already past its tick is not sent, and the plan stops there, unless $after is written N+, which clicks on the first frame at or past tick N. The eval arms the plan and returns at once, so no CLI turn sits between the wait for a tick and its click.
# When $rise is boss, the height is the lowest one where the right-click menu offers Attack first, which is what a left click there does. The SDK builds that menu inside mousedown, so the search runs in the frame that clicks, on the boss's pose and camera at that tick.
click_plan() {
  local page="$1" entry after tile mode rise first="" tiles=() plan="" read
  shift
  for entry in "$@"; do
    IFS='|' read -r after tile mode rise <<<"$entry"
    first="${first:-$after}" tiles+=("$tile")
    plan+="{ after: '${after}', tile: () => (${tile}), mode: '${mode}', rise: '${rise}' },"
  done
  read="$(ab --json eval "(() => {
    const done = (outcome) => { window.__clickPlan = outcome; };
    const probe = window.__archiveOcellusProbe, plan = [${plan}], tick = () => probe.snapshot().fight?.run.tick ?? -1;
    const bossRise = (world, box, under) => {
      const fire = (type, x, y, button) => world.dispatchEvent(new MouseEvent(type, { bubbles: true, cancelable: true, view: window, button, buttons: button === 2 ? 2 : 0, clientX: x, clientY: y }));
      for (let rise = 0; rise <= ${BOSS_POINT_MAX_RISE_PX}; rise += ${BOSS_POINT_STEP_PX}) {
        const x = Math.round(box.x + under.x), y = Math.round(box.y + under.y - rise);
        fire('mousemove', x, y, 0);
        fire('mousedown', x, y, 2);
        fire('mouseup', x, y, 2);
        const first = probe.snapshot().menu?.[0] ?? '';
        fire('mousemove', box.x + 4, box.y + 4, 0);
        if (first.startsWith('Attack')) return rise;
      }
      return null;
    };
    let index = 0;
    const read = () => {
      const { after, tile, mode, rise } = plan[index], clicks = ['click', 'none', 'control', 'walk', 'control-walk'].includes(mode);
      if (after !== 'now' && tick() < parseInt(after)) return requestAnimationFrame(read);
      if (clicks && after !== 'now' && !after.endsWith('+') && tick() > parseInt(after)) return done({ index, planned: after, late: tick() });
      const at = probe.tileCentre(tile()), world = document.querySelector('#world'), box = world.getBoundingClientRect();
      const lift = at && (rise === 'boss' ? bossRise(world, box, at) : Number(rise));
      if (at && lift === null) return done({ index, late: null, at: null, boss: false });
      const point = at && { x: Math.round(box.x + at.x), y: Math.round(box.y + at.y - lift) };
      let hit = true;
      if (point && clicks) {
        hit = document.elementFromPoint(point.x, point.y) === world;
        if (hit) for (const type of ['mousedown', 'mouseup']) world.dispatchEvent(new MouseEvent(type, { bubbles: true, cancelable: true, view: window, button: 0, buttons: type === 'mousedown' ? 1 : 0, clientX: point.x, clientY: point.y, ctrlKey: mode.startsWith('control'), shiftKey: mode.endsWith('walk') }));
      }
      const result = { index, late: null, boss: true, at: point, orders: probe.log().rows.flatMap((row) => row.inputs).filter((i) => i.kind === 'walk-ordered').length, hit };
      if (!point || !hit || ++index === plan.length) return done(result);
      read();
    };
    window.__clickPlan = null;
    read();
    return window.__clickPlan;
  })()" | json data.result)" || { log "${page}: tile ${tiles[0]} was not read"; return 1; }
  if [[ "$read" == null ]]; then
    ab wait --fn "window.__clickPlan !== null" --timeout 120000 >/dev/null || { log "${page}: the plan from P4 tick ${first%+} did not finish"; return 1; }
    read="$(ab --json eval "window.__clickPlan" | json data.result)" || { log "${page}: the plan's outcome was not read"; return 1; }
  fi
  tile="${tiles[$(json index <<<"$read")]}"
  [[ "$(json late <<<"$read")" == null ]] || { log "${page}: the click planned for P4 tick $(json planned <<<"$read") was armed on tick $(json late <<<"$read")"; return 1; }
  [[ "$(json boss <<<"$read")" != false ]] || { log "${page}: no point above ${tile} offered Attack"; return 1; }
  [[ "$(json at <<<"$read")" != null ]] || { log "${page}: tile ${tile} is not on the canvas"; return 1; }
  [[ "$(json hit <<<"$read")" != false ]] || { log "${page}: the click on ${tile} was covered"; return 1; }
  CLICK_X="$(json at.x <<<"$read")" CLICK_Y="$(json at.y <<<"$read")" WALK_ORDERS="$(json orders <<<"$read")"
}

click_tile() {
  local page="$1" tile="$2" modifier="${4:-none}"
  # An untimed Control-click stays on CDP. A synthetic ctrlKey MouseEvent does not fire contextmenu, and controlClickOpensNoMenu counts that event on macOS.
  if [[ "$3" == now && "$modifier" == control ]]; then
    tile_pixel "$page" "$tile" now || return 1
    control_click_at "$CLICK_X" "$CLICK_Y" || { log "${page}: the click on ${tile} was not sent"; return 1; }
  else
    tile_pixel "$page" "$tile" "$3" "$modifier" || return 1
  fi
  ab wait --fn "window.__archiveOcellusProbe.log().rows.flatMap((row) => row.inputs).filter((i) => i.kind === 'walk-ordered').length > ${WALK_ORDERS}" --timeout 5000 >/dev/null ||
    log "${page}: the click on ${tile} ordered no walk"
  ab --json eval "(() => {
    const orders = window.__archiveOcellusProbe.log().rows.flatMap((row) => row.inputs).filter((i) => i.kind === 'walk-ordered');
    return { page: '${page}', tile: ${tile}, at: { x: ${CLICK_X}, y: ${CLICK_Y} }, ordered: orders[${WALK_ORDERS}]?.destination ?? null };
  })()" | json data.result >>"$VERIFY_DIR/tile-clicks.jsonl" && echo >>"$VERIFY_DIR/tile-clicks.jsonl"
}

walk_to_tile() {
  click_tile "$1" "$2" now "${4:-none}" || return 1
  ab wait --fn "(() => { const s = window.__archiveOcellusProbe.snapshot(), to = $3; return s.player.x === to.x && s.player.y === to.y; })()" \
    --timeout 15000 >/dev/null || log "player never stood on $3"
}

drive_walkway() {
  local arrived
  ab open "${URL}${WALKWAY_QUERY}" >/dev/null && wait_until_ticking || return 1
  walk_to_tile walkway "$WALKWAY_ORDER_TILE" "$WALKWAY_STOP_TILE" || return 1
  echo "{\"x\":${CLICK_X},\"y\":${CLICK_Y}}" >"$VERIFY_DIR/walkway-click.json"
  arrived="$(probe "snapshot()")"
  echo "$arrived" >"$VERIFY_DIR/walkway-arrived.json"
  ab wait --fn "window.__archiveOcellusProbe.snapshot().tick >= $(json tick <<<"$arrived") + ${EDGE_HOLD_TICKS}" --timeout 15000 >/dev/null
  probe "snapshot()" >"$VERIFY_DIR/walkway.json"
  probe "log()" >"$VERIFY_DIR/walkway-log.json"
  ab screenshot "$VERIFY_DIR/walkway.png" >/dev/null || { log "walkway screenshot failed"; return 1; }
  ab console >"$VERIFY_DIR/walkway-console.log" 2>&1 || { log "console capture failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/walkway-page-errors.json" || { log "page error capture failed"; return 1; }
  ab open "${URL}${WALKWAY_QUERY}" >/dev/null && wait_until_ticking || return 1
  walk_to_tile walkway-run-end "$WALKWAY_RUN_END_TILE" "$WALKWAY_RUN_END_TILE" || return 1
  arrived="$(probe "snapshot()")"
  ab wait --fn "window.__archiveOcellusProbe.snapshot().tick >= $(json tick <<<"$arrived") + ${EDGE_HOLD_TICKS}" --timeout 15000 >/dev/null
  probe "snapshot()" >"$VERIFY_DIR/walkway-run-end.json"
  probe "log()" >"$VERIFY_DIR/walkway-run-end-log.json"
  ab screenshot "$VERIFY_DIR/walkway-run-end.png" >/dev/null || { log "walkway run end screenshot failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/walkway-run-end-page-errors.json" || { log "page error capture failed"; return 1; }
}

# agent-browser's mouse commands take no modifier keys, so the Control-click goes through CDP's Input domain as they do.
control_click_at() {
  local cdp
  cdp="$(ab get cdp-url)" || return 1
  node -e '
    const [cdp, page, x, y, modifiers] = process.argv.slice(1);
    const socket = new WebSocket(cdp);
    let id = 0;
    const pending = new Map();
    const send = (method, params, sessionId) =>
      new Promise((resolve, reject) => {
        pending.set(++id, (reply) => (reply.error ? reject(new Error(`${method}: ${reply.error.message}`)) : resolve(reply.result)));
        socket.send(JSON.stringify({ id, method, params, sessionId }));
      });
    socket.onmessage = ({ data }) => {
      const reply = JSON.parse(data);
      pending.get(reply.id)?.(reply);
      pending.delete(reply.id);
    };
    socket.onopen = async () => {
      try {
        const pages = (await send("Target.getTargets", {})).targetInfos.filter((t) => t.type === "page" && t.url.startsWith(page));
        if (pages.length !== 1) throw new Error(`expected one page at ${page}, found ${pages.length}`);
        const { sessionId } = await send("Target.attachToTarget", { targetId: pages[0].targetId, flatten: true });
        const at = { x: Number(x), y: Number(y), modifiers: Number(modifiers) };
        await send("Input.dispatchMouseEvent", { ...at, type: "mouseMoved" }, sessionId);
        await send("Input.dispatchMouseEvent", { ...at, type: "mousePressed", button: "left", buttons: 1, clickCount: 1 }, sessionId);
        await send("Input.dispatchMouseEvent", { ...at, type: "mouseReleased", button: "left", buttons: 0, clickCount: 1 }, sessionId);
        process.exit(0);
      } catch (error) {
        console.error(`verify: ${error.message}`);
        process.exit(1);
      }
    };
  ' "$cdp" "$URL" "$1" "$2" "$CONTROL_MODIFIER"
}

drive_control_walk() {
  ab open "${URL}${WALKWAY_QUERY}" >/dev/null && wait_until_ticking && canvas_centre || return 1
  ab eval '(() => { window.__contextMenus = 0; document.querySelector("#world").addEventListener("contextmenu", () => window.__contextMenus++); return true; })()' >/dev/null || return 1
  click_tile control-walk "$WALKWAY_ORDER_TILE" now control || return 1
  ab wait --fn "window.__archiveOcellusProbe.snapshot().player.x >= 8" --timeout 15000 >/dev/null || log "player never passed x 8 after the Control-click"
  ab screenshot "$VERIFY_DIR/control-walk.png" >/dev/null || { log "control walk screenshot failed"; return 1; }
  ab wait --fn "(() => { const s = window.__archiveOcellusProbe.snapshot(), to = ${WALKWAY_STOP_TILE}; return s.player.x === to.x && s.player.y === to.y; })()" \
    --timeout 15000 >/dev/null || log "player never stood on ${WALKWAY_STOP_TILE} after the Control-click"
  ab --json eval '({ platform: navigator.platform, contextMenus: window.__contextMenus, menu: window.__archiveOcellusProbe.snapshot().menu })' | json data.result >"$VERIFY_DIR/control-walk-menu.json"
  probe "log()" >"$VERIFY_DIR/control-walk-log.json"
  tile_pixel control-walk-right-click "$WALK_TARGET_TILE" now && ab mouse move "$CLICK_X" "$CLICK_Y" >/dev/null && ab mouse down right >/dev/null && ab mouse up right >/dev/null || return 1
  ab wait 300 >/dev/null
  probe "snapshot().menu" >"$VERIFY_DIR/control-walk-right-click.json"
  ab console >"$VERIFY_DIR/control-walk-console.log" 2>&1 || { log "console capture failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/control-walk-page-errors.json" || { log "page error capture failed"; return 1; }
}

click_twice_in_one_tick() {
  local first=($1) last=($2) hits
  ab eval "(() => {
    const clock = window.__frameClock, tick = window.__archiveOcellusProbe.snapshot().tick + 1;
    clock.at({ kind: 'world', tick, fraction: ${CORRECTION_FIRST_MS} / clock.tickMs }, { kind: 'click', name: 'correction-first', x: ${first[0]}, y: ${first[1]} });
    clock.at({ kind: 'world', tick, fraction: ${CORRECTION_LATE_MS} / clock.tickMs }, { kind: 'click', name: 'correction-last', x: ${last[0]}, y: ${last[1]} });
  })()" >/dev/null || return 1
  if ab wait --fn "window.__frameClock.done['correction-first'] !== undefined && window.__frameClock.done['correction-last'] !== undefined && window.__frameClock.done['correction-first'].hit !== false && window.__frameClock.done['correction-last'].hit !== false" --timeout 10000 >/dev/null; then
    return 0
  fi
  hits="$(ab --json eval "({ first: window.__frameClock.done['correction-first']?.hit ?? null, last: window.__frameClock.done['correction-last']?.hit ?? null })" | json data.result)" || return 1
  [[ "$(json first <<<"$hits")" == false || "$(json last <<<"$hits")" == false ]] && log "correction click covered"
  return 1
}

drive_click_correction() {
  local first last attempt downs
  for attempt in $(seq 1 "$CORRECTION_ATTEMPTS"); do
    ab open "${URL}${WALKWAY_QUERY}" >/dev/null && wait_until_ticking || return 1
    start_frame_clock || { log "the frame clock was not installed"; return 1; }
    tile_pixel correction "$CORRECTION_FIRST_TILE" now || return 1
    first="$CLICK_X $CLICK_Y"
    tile_pixel correction "$CORRECTION_LAST_TILE" now || return 1
    last="$CLICK_X $CLICK_Y"
    ab eval '(() => {
      const downs = window.__correctionDowns = [];
      document.querySelector("#world").addEventListener("mousedown", () => {
        const tick = window.__archiveOcellusProbe.snapshot().tick;
        downs.push({ tick, intoTickMs: Math.round(performance.now() - window.__frameClock.starts.world[tick]) });
      }, true);
    })()' >/dev/null || return 1
    click_twice_in_one_tick "$first" "$last" || { log "the two correction clicks were not sent"; return 1; }
    downs="$(ab --json eval "window.__correctionDowns" | json data.result)" || return 1
    [[ "$(json '0.tick' <<<"$downs")" == "$(json '1.tick' <<<"$downs")" ]] && break
    log "correction attempt ${attempt}: the second click fell after the tick boundary (${downs}); reloading"
  done
  ab wait --fn "window.__archiveOcellusProbe.snapshot().tick >= window.__correctionDowns[0].tick + 4" --timeout 15000 >/dev/null || return 1
  ab --json eval '(() => {
    const rows = window.__archiveOcellusProbe.log().rows, ordered = rows.filter((row) => row.inputs.some((input) => input.kind === "walk-ordered"));
    const at = rows.indexOf(ordered[0]);
    return {
      downs: window.__correctionDowns,
      orderRows: ordered.map((row) => ({ worldTick: row.worldTick, orders: row.inputs.filter((input) => input.kind === "walk-ordered").map((input) => input.destination) })),
      tiles: at < 0 ? [] : rows.slice(at, at + 3).map((row) => row.playerAtPostTick.tile),
    };
  })()' | json data.result >"$VERIFY_DIR/click-correction.json" || return 1
  ab screenshot "$VERIFY_DIR/click-correction.png" >/dev/null || { log "click correction screenshot failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/click-correction-page-errors.json" || { log "page error capture failed"; return 1; }
}

top_down_view() {
  local step
  ab mouse move "$CX" $((CY - BACK_WALL_TOP_DOWN_DRAG_PX / 2)) >/dev/null && ab mouse down middle >/dev/null || return 1
  for step in 1 2 3 4 5 6; do
    ab mouse move "$CX" $((CY - BACK_WALL_TOP_DOWN_DRAG_PX / 2 + step * BACK_WALL_TOP_DOWN_DRAG_PX / 6)) >/dev/null || return 1
  done
  ab mouse up middle >/dev/null && ab wait "$CAMERA_SETTLE_MS" >/dev/null
}

drive_back_wall() {
  ab open "${URL}${WALKWAY_QUERY}" >/dev/null && wait_until_ticking && canvas_centre || return 1
  walk_to_tile back-wall-view "$BACK_WALL_START_TILE" "$BACK_WALL_START_TILE" || return 1
  top_down_view || return 1
  ab screenshot "$VERIFY_DIR/back-wall-top-down.png" >/dev/null || { log "back wall screenshot failed"; return 1; }
  ab open "${URL}${WALKWAY_QUERY}" >/dev/null && wait_until_ticking || return 1
  walk_to_tile back-wall "$BACK_WALL_START_TILE" "$BACK_WALL_START_TILE" || return 1
  ab wait "$CAMERA_SETTLE_MS" >/dev/null
  walk_to_tile back-wall-toward "$BACK_WALL_END_TILE" "$BACK_WALL_END_TILE" control || return 1
  ab wait "$CAMERA_SETTLE_MS" >/dev/null
  walk_to_tile back-wall-back "$BACK_WALL_START_TILE" "$BACK_WALL_START_TILE" control || return 1
  probe "log()" >"$VERIFY_DIR/back-wall-log.json"
  top_down_view || return 1
  ab screenshot "$VERIFY_DIR/back-wall-flood.png" >/dev/null || { log "back wall flood screenshot failed"; return 1; }
  ab console >"$VERIFY_DIR/back-wall-console.log" 2>&1 || { log "console capture failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/back-wall-page-errors.json" || { log "page error capture failed"; return 1; }
}

drive_corner() {
  local step
  ab open "${URL}${CORNER_QUERY}" >/dev/null && wait_until_ticking && canvas_centre || return 1
  walk_to_tile corner-hole "$CORNER_HOLE_TILE" "$CORNER_HOLE_TILE" || return 1
  probe "snapshot()" >"$VERIFY_DIR/corner-hole.json"
  probe "log()" >"$VERIFY_DIR/corner-hole-log.json"
  ab wait 1000 >/dev/null && ab screenshot "$VERIFY_DIR/corner-hole.png" >/dev/null || { log "corner screenshot failed"; return 1; }
  ab open "${URL}${CORNER_QUERY}" >/dev/null && wait_until_ticking || return 1
  walk_to_tile corner-nub "$CORNER_NUB_TILE" "$CORNER_NUB_TILE" walk || return 1
  probe "snapshot()" >"$VERIFY_DIR/corner-nub.json"
  probe "log()" >"$VERIFY_DIR/corner-nub-log.json"
  ab console >"$VERIFY_DIR/corner-console.log" 2>&1 || { log "console capture failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/corner-page-errors.json" || { log "page error capture failed"; return 1; }
  ab open "${URL}${CORNER_QUERY}" >/dev/null && wait_until_ticking || return 1
  walk_to_tile corner-view "$CORNER_VIEW_TILE" "$CORNER_VIEW_TILE" || return 1
  ab mouse move "$CX" $((CY + 100)) >/dev/null && ab mouse down middle >/dev/null || return 1
  for step in 1 2 3 4 5; do
    ab mouse move $((CX - step * CORNER_VIEW_DRAG_LEFT_PX / 5)) $((CY + 100)) >/dev/null || return 1
  done
  ab mouse up middle >/dev/null && ab wait 1500 >/dev/null || return 1
  ab screenshot "$VERIFY_DIR/corner-view.png" >/dev/null || { log "corner view screenshot failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/corner-view-page-errors.json" || { log "page error capture failed"; return 1; }
}

drive_boss_pathing() {
  ab open "${URL}${PATHING_QUERY}" >/dev/null && fight_tick_at_least 0 120000 || return 1
  walk_to_tile pathing "$PATHING_WEST_TILE" "$PATHING_WEST_TILE" || return 1
  click_tile pathing "$PATHING_EAST_TILE" "$PATHING_UNDER_TICK" || return 1
  click_tile pathing "$PATHING_BACK_TILE" "$PATHING_AROUND_TICK" || return 1
  shot_after_tick $((PATHING_AROUND_TICK + 2)) 300 pathing-around.png || { log "the pathing drill never reached P4 tick $((PATHING_AROUND_TICK + 2))"; return 1; }
  fight_tick_at_least "$PATHING_LAST_TICK" 30000 || { log "the pathing drill never stepped to P4 tick ${PATHING_LAST_TICK}"; return 1; }
  probe "log()" >"$VERIFY_DIR/pathing.json"
  ab console >"$VERIFY_DIR/pathing-console.log" 2>&1 || { log "console capture failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/pathing-page-errors.json" || { log "page error capture failed"; return 1; }
  ab open "${URL}${PATHING_QUERY}" >/dev/null && fight_tick_at_least 0 120000 || return 1
  # Shift walks where a plain click would attack the landing boss, whose model can cover (5, 4) on a slow renderer.
  click_tile pathing-reroute "$PATHING_EDGE_TILE" "$PATHING_REROUTE_TICK" walk || return 1
  fight_tick_at_least $((PATHING_REROUTE_TICK + 4)) 30000 || { log "the reroute drill never stepped to P4 tick $((PATHING_REROUTE_TICK + 4))"; return 1; }
  probe "log()" >"$VERIFY_DIR/pathing-reroute.json"
  ab console >"$VERIFY_DIR/pathing-reroute-console.log" 2>&1 || { log "console capture failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/pathing-reroute-page-errors.json" || { log "page error capture failed"; return 1; }
  ab open "${URL}${PATHING_QUERY}" >/dev/null && fight_tick_at_least 0 120000 || return 1
  click_tile pathing-control "$PATHING_EDGE_TILE" "$PATHING_REROUTE_TICK" control-walk || return 1
  fight_tick_at_least $((PATHING_REROUTE_TICK + 4)) 30000 || { log "the Control-click reroute drill never stepped to P4 tick $((PATHING_REROUTE_TICK + 4))"; return 1; }
  probe "log()" >"$VERIFY_DIR/pathing-control.json"
  ab console >"$VERIFY_DIR/pathing-control-console.log" 2>&1 || { log "console capture failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/pathing-control-page-errors.json" || { log "page error capture failed"; return 1; }
  ab open "${URL}${PATHING_QUERY}" >/dev/null && fight_tick_at_least 0 120000 || return 1
  walk_to_tile pathing-out "$PATHING_UNDER_TILE" "$PATHING_UNDER_TILE" || return 1
  click_tile pathing-out "$PATHING_OUT_TILE" "$PATHING_OUT_TICK" || return 1
  shot_after_tick $((PATHING_OUT_TICK + 1)) 300 pathing-out.png || { log "the walk-out drill never reached P4 tick $((PATHING_OUT_TICK + 1))"; return 1; }
  fight_tick_at_least $((PATHING_OUT_TICK + 4)) 30000 || { log "the walk-out drill never stepped to P4 tick $((PATHING_OUT_TICK + 4))"; return 1; }
  probe "log()" >"$VERIFY_DIR/pathing-out.json"
  ab console >"$VERIFY_DIR/pathing-out-console.log" 2>&1 || { log "console capture failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/pathing-out-page-errors.json" || { log "page error capture failed"; return 1; }
}

drive_floor_holes() {
  ab open "${URL}${HOLES_QUERY}" >/dev/null && wait_until_ticking || return 1
  ab wait 1200 >/dev/null && ab screenshot "$VERIFY_DIR/holes-drawn.png" >/dev/null || { log "holes screenshot failed"; return 1; }
  ab --json eval "(() => {
    const probe = window.__archiveOcellusProbe, box = document.querySelector('#world').getBoundingClientRect();
    const at = (tile) => { const c = probe.tileCentre(tile); return { tile, x: Math.round(box.x + c.x), y: Math.round(box.y + c.y) }; };
    return { holes: ${HOLE_LAYOUT}.tiles.map(at), free: ${HOLE_FREE_TILES}.map(at) };
  })()" | json data.result >"$VERIFY_DIR/holes-pixels.json" || { log "the hole tiles were not read"; return 1; }
  shot_after_tick "$HOLE_FLOOD_SHOT_TICK" 300 holes-flood.png || { log "the holes drill never reached P4 tick ${HOLE_FLOOD_SHOT_TICK}"; return 1; }
  walk_to_tile holes "$HOLE_TILE" "$HOLE_TILE" || return 1
  echo "{\"x\":${CLICK_X},\"y\":${CLICK_Y}}" >"$VERIFY_DIR/hole-click.json"
  ab wait --fn "window.__archiveOcellusProbe.log().rows.flatMap((row) => row.events).filter((e) => e.kind === 'hole-hit').length >= ${HOLE_HITS}" \
    --timeout 15000 >/dev/null || log "the player on the hole never took ${HOLE_HITS} hits"
  ab screenshot "$VERIFY_DIR/hole-hit.png" >/dev/null || { log "hole hit screenshot failed"; return 1; }
  probe "log()" >"$VERIFY_DIR/holes.json"
  ab console >"$VERIFY_DIR/holes-console.log" 2>&1 || { log "console capture failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/holes-page-errors.json" || { log "page error capture failed"; return 1; }
}

drive_orb_late_and_entry() {
  ab open "${URL}${ORB_QUERY}" >/dev/null && wait_until_ticking || return 1
  step_on_marks "$DODGE_STEP_TILES" $EXPLOSION_INNER_MARKS || { log "the inner marks were not dodged before the late orb"; return 1; }
  shot_after_tick "$ORB_LATE_SHOT_TICK" 300 orb-late.png || { log "the orb page never reached P4 tick ${ORB_LATE_SHOT_TICK}"; return 1; }
  tile_pixel orb-late "$RECORDED_ORB_TILE" now click || return 1
  fight_tick_at_least "$ORB_LATE_LAST_TICK" 30000 || { log "the orb drill never stepped to P4 tick ${ORB_LATE_LAST_TICK}"; return 1; }
  probe "log()" >"$VERIFY_DIR/orb-late.json"
  ab --json errors | json data.errors >"$VERIFY_DIR/orb-late-page-errors.json" || { log "page error capture failed"; return 1; }

  ab open "${URL}${ORB_QUERY}" >/dev/null && wait_until_ticking || return 1
  tile_pixel orb-entry "$ORB_ENTRY_TILE" "$ORB_ENTRY_CLICK_TICK" click || { log "the walk into the 5x5 was not clicked"; return 1; }
  shot_after_tick "$ORB_ENTRY_LAST_TICK" 300 orb-entry.png || { log "the orb drill never reached P4 tick ${ORB_ENTRY_LAST_TICK}"; return 1; }
  probe "log()" >"$VERIFY_DIR/orb-entry.json"
  ab console >"$VERIFY_DIR/orb-entry-console.log" 2>&1 || { log "console capture failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/orb-entry-page-errors.json" || { log "page error capture failed"; return 1; }
}

# The player dodges the inner marks, takes the orb back and returns to spawn, so the flood, not the drain or an explosion, is what kills them there.
drive_void_floor() {
  open_ticking "$VOID_FLOOR_QUERY" || return 1
  fight_tick_at_least "$VOID_INNER_SHOT_TICK" 120000 || { log "the reloaded boss never stepped to P4 tick ${VOID_INNER_SHOT_TICK}"; return 1; }
  ab screenshot "$VERIFY_DIR/void-inner.png" >/dev/null || { log "inner void screenshot failed"; return 1; }
  step_on_marks "$DODGE_STEP_TILES" $ORB_CLAIM_DODGE_MARKS || { log "the inner marks were not dodged"; return 1; }
  click_tile_after_tick void-floor "$RECORDED_ORB_TILE" "$ORB_GLOW_TICK" && click_tile_after_tick void-floor "$SPAWN_TILE" "$VOID_RETURN_TICK" || return 1
  fight_tick_at_least "$VOID_FLOOD_SHOT_TICK" 60000 || { probe "log()" >"$VERIFY_DIR/void-floor.json"; log "the fight never stepped to P4 tick ${VOID_FLOOD_SHOT_TICK}"; return 1; }
  ab screenshot "$VERIFY_DIR/void-flood.png" >/dev/null || { log "flood screenshot failed"; return 1; }
  ab wait --fn "window.__archiveOcellusProbe.snapshot().fight?.run.kind === 'ended'" --timeout 60000 >/dev/null || { log "the player standing on the flood never died"; return 1; }
  probe "log()" >"$VERIFY_DIR/void-floor.json"
  ab console >"$VERIFY_DIR/void-console.log" 2>&1 || { log "console capture failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/void-page-errors.json" || { log "page error capture failed"; return 1; }
}

drive_lifeforce_orb() {
  local frame armed
  open_ticking "$ORB_QUERY" || return 1
  start_frame_clock || { log "the frame clock was not installed"; return 1; }
  tile_pixel orb "$RECORDED_ORB_TILE" now || return 1
  echo "{\"x\":${CLICK_X},\"y\":${CLICK_Y}}" >"$VERIFY_DIR/orb-tile.json"
  armed="$(probe "snapshot().fight.run.tick")" || return 1
  [[ "$armed" -lt "$ORB_DORMANT_TICK" ]] || { log "the orb frames were armed at P4 tick ${armed}"; return 1; }
  # The player stays on spawn, so the camera holds still for the frames. The log is the one copied on ORB_LAST_TICK, not whatever the world has reached when CDP returns.
  ab eval "
    for (let i = 1; i <= ${ORB_FRAMES}; i++) {
      const fraction = i / (${ORB_FRAMES} + 1);
      window.__frameClock.at({ kind: 'fight', tick: ${ORB_DORMANT_TICK}, fraction }, { kind: 'shot', name: 'orb-dormant-' + i + '.png' });
      window.__frameClock.at({ kind: 'fight', tick: ${ORB_GLOW_TICK}, fraction }, { kind: 'shot', name: 'orb-glow-' + i + '.png' });
    }
    window.__frameClock.at({ kind: 'fight', tick: ${ORB_LAST_TICK}, fraction: 0 }, { kind: 'log', name: 'orb-log' });
  " >/dev/null || { log "the orb frames were not armed"; return 1; }
  fight_tick_at_least 12 120000 || { log "the orb drill never reached the lifeforce hit"; return 1; }
  ab screenshot "$VERIFY_DIR/orb-hit.png" >/dev/null || { log "lifeforce hit screenshot failed"; return 1; }
  for frame in $(seq 1 "$ORB_FRAMES"); do
    take_shot "orb-dormant-${frame}.png" "$ORB_DORMANT_TICK" || { log "dormant orb frame ${frame} missed tick ${ORB_DORMANT_TICK}"; return 1; }
    take_shot "orb-glow-${frame}.png" "$ORB_GLOW_TICK" || { log "glowing orb frame ${frame} missed tick ${ORB_GLOW_TICK}"; return 1; }
  done
  ab wait --fn "window.__frameClock.done['orb-log']?.log" --timeout 30000 >/dev/null || { log "the orb log was not sampled at P4 tick ${ORB_LAST_TICK}"; return 1; }
  ab --json eval "window.__frameClock.done['orb-log'].log" | json data.result >"$VERIFY_DIR/orb.json" || { log "orb log capture failed"; return 1; }
  ab console >"$VERIFY_DIR/orb-console.log" 2>&1 || { log "console capture failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/orb-page-errors.json" || { log "page error capture failed"; return 1; }

  open_ticking "$ORB_QUERY" || return 1
  step_on_marks "$DODGE_STEP_TILES" $ORB_CLAIM_DODGE_MARKS || { log "the marks before the orb's glow were not dodged"; return 1; }
  tile_pixel orb-claim "$RECORDED_ORB_TILE" "$ORB_GLOW_TICK" click || return 1
  ab wait --fn "(() => { const d = window.__archiveOcellusProbe.snapshot().destination, t = ${RECORDED_ORB_TILE}; return d !== null && d.x === t.x && d.y === t.y; })()" \
    --timeout 5000 >/dev/null || log "the orb click set no destination on the orb"
  probe "snapshot()" >"$VERIFY_DIR/orb-claim-click.json"
  fight_tick_at_least "$ORB_LAST_TICK" 30000 || { log "the claimed orb page never stepped to P4 tick ${ORB_LAST_TICK}"; return 1; }
  probe "log()" >"$VERIFY_DIR/orb-claim.json"
  ab --json errors | json data.errors >"$VERIFY_DIR/orb-claim-page-errors.json" || { log "page error capture failed"; return 1; }

  ab open "${URL}${ORB_QUERY}" >/dev/null || return 1
  fight_tick_at_least "$ORB_SKIP_LAST_TICK" 120000 || { log "the orb-skipping drill never stepped to P4 tick ${ORB_SKIP_LAST_TICK}"; return 1; }
  ab screenshot "$VERIFY_DIR/orb-skip.png" >/dev/null || { log "skipped orb screenshot failed"; return 1; }
  probe "log()" >"$VERIFY_DIR/orb-skip.json"
  ab console >"$VERIFY_DIR/orb-skip-console.log" 2>&1 || { log "console capture failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/orb-skip-page-errors.json" || { log "page error capture failed"; return 1; }
}

drive_explosions() {
  local inner=($EXPLOSION_INNER_MARKS) outer=($EXPLOSION_OUTER_MARKS) outside=($EXPLOSION_OUTSIDE_TICKS)
  open_ticking "${ORB_QUERY}" || return 1
  save_sound_settings true || { log "the sound settings were not saved"; return 1; }
  open_ticking "${ORB_QUERY}" || return 1
  record_audio_starts || { log "the audio probe was not installed"; return 1; }
  start_frame_clock || { log "the frame clock was not installed"; return 1; }
  arm_shot fight "${outside[0]}" "$EXPLOSION_OVERHEAD_SHOT_FRACTION" explosion-before.png && arm_shot fight "${inner[0]}" "$EXPLOSION_GLOW_SHOT_FRACTION" explosion-left.png &&
    arm_shot fight "${outside[1]}" "$EXPLOSION_OVERHEAD_SHOT_FRACTION" explosion-after.png && arm_shot fight "${outer[0]}" "$EXPLOSION_OVERHEAD_SHOT_FRACTION" explosion-standing.png ||
    { log "the explosion shots were not armed"; return 1; }
  step_on_marks "$DODGE_STEP_TILES" "${inner[@]}" || { log "the dodges were not clicked"; return 1; }
  take_shot explosion-before.png "${outside[0]}" || { log "pre-series shot failed"; return 1; }
  take_shot explosion-left.png "${inner[0]}" || { log "left marker shot failed"; return 1; }
  take_shot explosion-after.png "${outside[1]}" || { log "post-series shot failed"; return 1; }
  step_on_marks "$DODGE_STEP_TILES" $((outer[0] + 1)) || { log "the late step was not clicked"; return 1; }
  take_shot explosion-standing.png "${outer[0]}" || { log "the late step shot failed"; return 1; }
  fight_tick_at_least "$EXPLOSION_LAST_TICK" 30000 || { log "the explosions drill never stepped to P4 tick ${EXPLOSION_LAST_TICK}"; return 1; }
  probe "log()" >"$VERIFY_DIR/explosions.json"
  ab --json eval "window.__frameClock.audio" | json data.result >"$VERIFY_DIR/explosion-audio.json" || { log "audio capture failed"; return 1; }
  ab console >"$VERIFY_DIR/explosion-console.log" 2>&1 || { log "console capture failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/explosion-page-errors.json" || { log "page error capture failed"; return 1; }
  save_sound_settings false || { log "the sound settings were not restored"; return 1; }

  ab open "${URL}${DRILL_QUERY}" >/dev/null || return 1
  tile_pixel explosions-under "$UNDER_BOSS_TILE" 1 click || { log "the walk under the hidden boss was not clicked"; return 1; }
  start_frame_clock || { log "the frame clock was not installed"; return 1; }
  arm_shot fight "${inner[0]}" "$EXPLOSION_GLOW_SHOT_FRACTION" explosion-under.png && take_shot explosion-under.png "${inner[0]}" || { log "under-boss shot failed"; return 1; }
  fight_tick_at_least "$EXPLOSION_UNDER_LAST_TICK" 30000 || { log "the camping drill never stepped to P4 tick ${EXPLOSION_UNDER_LAST_TICK}"; return 1; }
  probe "log()" >"$VERIFY_DIR/explosions-under.json"
  ab console >"$VERIFY_DIR/explosion-under-console.log" 2>&1 || { log "console capture failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/explosion-under-page-errors.json" || { log "page error capture failed"; return 1; }
}

# Each mark's step goes one row south and back, and the boss is clicked on the mark's tick.
drive_dodge_speedup() {
  local dy=1 mark plan=()
  ab open "${URL}${DRILL_QUERY}" >/dev/null || return 1
  click_boss dodge-speedup "$DODGE_BOSS_CLICK_TICK" || { log "the hovering boss was not clicked"; return 1; }
  for mark in $EXPLOSION_INNER_MARKS; do
    plan+=("$((mark - 1))|{ x: probe.snapshot().player.x, y: probe.snapshot().player.y + (${dy}) }|click|0" "${mark}|${UNDER_BOSS_TILE}|click|boss")
    dy=$((-dy))
  done
  click_plan dodge-speedup "${plan[@]}" || { log "the dodges on marks ${EXPLOSION_INNER_MARKS} were not all clicked"; return 1; }
  fight_tick_at_least "$DODGE_SPEEDUP_LAST_TICK" 30000 || { log "the dodging drill never stepped to P4 tick ${DODGE_SPEEDUP_LAST_TICK}"; return 1; }
  probe "log()" >"$VERIFY_DIR/dodge-speedup.json"
  ab console >"$VERIFY_DIR/dodge-speedup-console.log" 2>&1 || { log "console capture failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/dodge-speedup-page-errors.json" || { log "page error capture failed"; return 1; }
}

drive_explosion_run_end() {
  local inner=($EXPLOSION_INNER_MARKS) frame fraction ended
  ab open "${URL}${EXPLOSION_RUN_END_QUERY}" >/dev/null || return 1
  fight_tick_at_least 1 120000 || { log "the run-end page never started"; return 1; }
  probe "setBossHp(${EXPLOSION_RUN_END_BOSS_HP})" >/dev/null || { log "the boss's HP was not set to ${EXPLOSION_RUN_END_BOSS_HP}"; return 1; }
  start_frame_clock || { log "the frame clock was not installed"; return 1; }
  click_boss explosion-run-end "$EXPLOSION_KILL_CLICK_TICK" || { log "the hovering boss was not clicked"; return 1; }
  step_on_marks "$DODGE_STEP_TILES" "${inner[0]}" || { log "the step off the mark was not clicked"; return 1; }
  frame=0
  for fraction in $EXPLOSION_MARKED_SHOT_FRACTIONS; do
    frame=$((frame + 1))
    arm_shot fight "${inner[0]}" "$fraction" "explosion-run-end-marked-${frame}.png" || { log "marked shot was not armed"; return 1; }
  done
  for frame in $(seq 1 "$frame"); do
    take_shot "explosion-run-end-marked-${frame}.png" "${inner[0]}" || { log "marked shot failed"; return 1; }
  done
  ab wait --fn "window.__archiveOcellusProbe.snapshot().fight?.run.kind === 'ended'" --timeout 30000 >/dev/null || { log "the run-end drill never ended"; return 1; }
  ended="$(probe "snapshot().tick")" || return 1
  for frame in $(seq 1 "$EXPLOSION_RUN_END_FRAMES"); do
    arm_shot world $((ended + frame)) "$EXPLOSION_GLOW_SHOT_FRACTION" "explosion-run-end-${frame}.png" || { log "run-end shot was not armed"; return 1; }
  done
  for frame in $(seq 1 "$EXPLOSION_RUN_END_FRAMES"); do
    take_shot "explosion-run-end-${frame}.png" $((ended + frame)) || { log "run-end shot failed"; return 1; }
  done
  probe "log()" >"$VERIFY_DIR/explosion-run-end.json"
  ab console >"$VERIFY_DIR/explosion-run-end-console.log" 2>&1 || { log "console capture failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/explosion-run-end-page-errors.json" || { log "page error capture failed"; return 1; }
}

drive_transition_attack() {
  ab open "${URL}${SPECIAL_QUERY}" >/dev/null || return 1
  canvas_centre || { log "canvas box unreadable"; return 1; }
  shot_after_tick "$SPECIAL_BEFORE_SHOT_TICK" 0 special-before.png || { log "pre-tell screenshot failed"; return 1; }
  panel_offset "$PROTECT_MAGIC_RIGHT_PX" "$PROTECT_DOWN_PX" && click_after_tick "$SPECIAL_PRAY_TICK" "$PDX" "$PDY" || { log "Protect from Magic was not clicked before the landing"; return 1; }
  shot_after_tick "$SPECIAL_VORTEX_SHOT_TICK" 0 special-vortex.png || { log "vortex screenshot failed"; return 1; }
  fight_tick_at_least "$SOUL_SPLIT_HEAL_TICK" 30000 || { log "the transition drill never stepped to the Soul Split heal at P4 tick ${SOUL_SPLIT_HEAL_TICK}"; return 1; }
  probe "log()" >"$VERIFY_DIR/special.json"
  ab console >"$VERIFY_DIR/special-console.log" 2>&1 || { log "console capture failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/special-page-errors.json" || { log "page error capture failed"; return 1; }

  save_sound_settings true || { log "the sound settings were not saved"; return 1; }
  restart_run || { log "Restart did not reload the transition drill"; return 1; }
  fight_tick_at_least 0 120000 || { log "the late-prayer drill never started"; return 1; }
  record_audio_starts || { log "the audio probe was not installed"; return 1; }
  panel_offset "$PROTECT_MAGIC_RIGHT_PX" "$PROTECT_DOWN_PX" && click_after_tick "$SPECIAL_HIT_TICK" "$PDX" "$PDY" || { log "the late Protect from Magic was not clicked"; return 1; }
  shot_after_tick "$SOUL_SPLIT_HEAL_TICK" 0 special-heal.png || { log "Soul Split heal screenshot failed"; return 1; }
  shot_after_tick "$SPECIAL_SPIKE_SHOT_TICK" 0 special-spike-disk.png || { log "spike disk screenshot failed"; return 1; }
  shot_after_tick "$SPECIAL_SEMICIRCLE_SHOT_TICK" 0 special-semicircle.png || { log "semicircle screenshot failed"; return 1; }
  shot_after_tick "$SPECIAL_BLACK_SHOT_TICK" 0 special-black-disk.png || { log "black disk screenshot failed"; return 1; }
  fight_tick_at_least $((SPECIAL_BLACK_SHOT_TICK + 3)) 30000 || { log "the late-prayer page never stepped to P4 tick $((SPECIAL_BLACK_SHOT_TICK + 3))"; return 1; }
  probe "log()" >"$VERIFY_DIR/special-late.json"
  ab --json eval "window.__frameClock.audio" | json data.result >"$VERIFY_DIR/special-audio.json" || { log "audio capture failed"; return 1; }
  ab console >"$VERIFY_DIR/special-late-console.log" 2>&1 || { log "console capture failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/special-late-page-errors.json" || { log "page error capture failed"; return 1; }
  save_sound_settings false || { log "the sound settings were not restored"; return 1; }
}

drive_overheads_rifts() {
  local shot
  ab open "${URL}${RIFT_QUERY}" >/dev/null || return 1
  fight_tick_at_least 0 120000 || { log "the rifts drill never loaded"; return 1; }
  save_sound_settings true || { log "the sound settings were not saved"; return 1; }
  restart_run || { log "Restart did not reload the rifts drill"; return 1; }
  fight_tick_at_least 0 120000 || { log "the rifts drill never started"; return 1; }
  record_audio_starts || { log "the audio probe was not installed"; return 1; }
  record_overhead_draws || { log "the overhead draw probe was not installed"; return 1; }
  canvas_centre || { log "canvas box unreadable"; return 1; }
  for shot in $OVERHEAD_SHOT_TICKS; do
    shot_after_tick "$shot" 0 "overhead-${shot}.png" || { log "overhead screenshot at P4 tick ${shot} failed"; return 1; }
  done
  tile_pixel rifts "$(rift_tile "$RIFT_SHOT")" $((RIFT_CLICK_TICK - 1)) || return 1
  shot_after_tick "$RIFT_CLICK_TICK" 0 rift-spawned.png || { log "rift spawn screenshot failed"; return 1; }
  click_after_tick "$RIFT_CLICK_TICK" $((CLICK_X - CX)) $((CLICK_Y - CY)) || { log "the rift was not clicked after the spawn screenshot"; return 1; }
  ab wait --fn "window.__archiveOcellusProbe.log().rows.some((row) => row.events.some((e) => e.kind === 'rift-destroyed'))" --timeout 30000 >/dev/null || { log "no rift was destroyed after the click"; return 1; }
  tile_pixel rifts "$(rift_tile "$RIFT_TIMED")" now && printf '{"x":%d,"y":%d}\n' "$CLICK_X" "$CLICK_Y" >"$VERIFY_DIR/rift-timed-tile.json" || { log "the timed rift's tile was not read"; return 1; }
  ab wait "$CHAT_POLL_WAIT_MS" >/dev/null
  ab screenshot "$VERIFY_DIR/rift-destroyed.png" >/dev/null || { log "rift kill screenshot failed"; return 1; }
  ab --json get text "#game_chat" >"$VERIFY_DIR/rift-chat.json" || { log "chat text capture failed"; return 1; }
  shot_after_tick "$RIFT_CHARGED_SHOT_TICK" 0 rift-charged.png || { log "charged rift screenshot failed"; return 1; }
  shot_after_tick "$RIFT_BURST_TICK" 0 rift-burst.png || { log "rift burst screenshot failed"; return 1; }
  fight_tick_at_least $((RIFT_BURST_TICK + 1)) 30000 || { log "the rifts drill never stepped past the burst at P4 tick ${RIFT_BURST_TICK}"; return 1; }
  probe "log()" >"$VERIFY_DIR/rifts.json"
  ab --json eval "window.__frameClock.audio" | json data.result >"$VERIFY_DIR/rift-audio.json" || { log "audio capture failed"; return 1; }
  ab --json eval "window.__overheadDraws" | json data.result >"$VERIFY_DIR/overhead-draws.json" || { log "overhead draw capture failed"; return 1; }
  ab console >"$VERIFY_DIR/rift-console.log" 2>&1 || { log "console capture failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/rift-page-errors.json" || { log "page error capture failed"; return 1; }
  save_sound_settings false || { log "the sound settings were not restored"; return 1; }

  ab open "${URL}${RIFT_QUERY}" >/dev/null || return 1
  fight_tick_at_least 0 120000 || { log "the Ralos rifts drill never loaded"; return 1; }
  click_panel "$LOADOUT_INVENTORY_TAB_X" "$LOADOUT_INVENTORY_TAB_Y" || return 1
  ab wait 600 >/dev/null
  click_inventory_slot "$LOADOUT_SPECIAL_SLOT" || { log "Ralos was not wielded"; return 1; }
  canvas_centre || { log "canvas box unreadable"; return 1; }
  click_tile_after_tick rift-ralos "$(rift_tile "$RIFT_SHOT")" "$RIFT_CLICK_TICK" || return 1
  fight_tick_at_least "$RIFT_RALOS_LAST_TICK" 30000 || { log "the Ralos rifts drill never stepped to P4 tick ${RIFT_RALOS_LAST_TICK}"; return 1; }
  probe "log()" >"$VERIFY_DIR/rift-ralos.json"
  ab console >"$VERIFY_DIR/rift-ralos-console.log" 2>&1 || { log "console capture failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/rift-ralos-page-errors.json" || { log "page error capture failed"; return 1; }

  ab open "${URL}${RIFT_MELEE_QUERY}" >/dev/null || return 1
  fight_tick_at_least 1 120000 || { log "the melee rifts page never loaded"; return 1; }
  click_tile_after_tick rift-melee "$(rift_tile "$RIFT_SHOT")" "$RIFT_CLICK_TICK" || return 1
  shot_after_tick "$RIFT_MELEE_SPLAT_TICK" 0 rift-melee-hit.png || { log "melee rift hit screenshot failed"; return 1; }
  fight_tick_at_least "$RIFT_MELEE_LAST_TICK" 30000 || { log "the melee rifts drill never stepped to P4 tick ${RIFT_MELEE_LAST_TICK}"; return 1; }
  probe "log()" >"$VERIFY_DIR/rift-melee.json"
  ab console >"$VERIFY_DIR/rift-melee-console.log" 2>&1 || { log "console capture failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/rift-melee-page-errors.json" || { log "page error capture failed"; return 1; }

  ab open "${URL}${DEFLECT_QUERY}" >/dev/null || return 1
  fight_tick_at_least 1 120000 || return 1
  click_boss deflect "$DEFLECT_CLICK_TICK" || { log "the risen boss was not clicked"; return 1; }
  shot_after_tick "$DEFLECT_HOVER_SHOT_TICK" 0 hover-out-of-reach.png || { log "hovering boss screenshot failed"; return 1; }
  shot_after_tick "$DEFLECT_BLOCKED_SHOT_TICK" 0 deflect-blocked.png || { log "deflected attack screenshot failed"; return 1; }
  fight_tick_at_least "$DEFLECT_LAST_TICK" 60000 || { log "the deflect drill never stepped to P4 tick ${DEFLECT_LAST_TICK}"; return 1; }
  probe "log()" >"$VERIFY_DIR/deflect.json"
  ab console >"$VERIFY_DIR/deflect-console.log" 2>&1 || { log "console capture failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/deflect-page-errors.json" || { log "page error capture failed"; return 1; }

  ab open "${URL}${REFLECT_QUERY}" >/dev/null || return 1
  click_boss reflect "$REFLECT_CLICK_TICK" || { log "the landed boss was not clicked"; return 1; }
  shot_after_tick "$REFLECT_NONE_SHOT_TICK" 0 reflect-none.png || { log "unreflected hit screenshot failed"; return 1; }
  shot_after_tick "$REFLECT_HIT_SHOT_TICK" 0 reflect-hit.png || { log "reflected hit screenshot failed"; return 1; }
  fight_tick_at_least "$REFLECT_LAST_TICK" 60000 || { log "the reflect drill never stepped to P4 tick ${REFLECT_LAST_TICK}"; return 1; }
  probe "log()" >"$VERIFY_DIR/reflect.json"
  ab console >"$VERIFY_DIR/reflect-console.log" 2>&1 || { log "console capture failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/reflect-page-errors.json" || { log "page error capture failed"; return 1; }
}

audio_contexts() {
  ab --json eval "(window.__audioContexts ?? []).map((context) => context.state)" | json data.result
}

sound_toggles() {
  open_settings || return 1
  printf '{"sound":{"visible":%s,"checked":%s},"areaSound":{"visible":%s,"checked":%s}}\n' \
    "$(ab --json is visible "#sound" | json data.visible)" "$(ab --json is checked "#sound" | json data.checked)" \
    "$(ab --json is visible "#area_sound" | json data.visible)" "$(ab --json is checked "#area_sound" | json data.checked)"
}

audio_resumed() {
  ab wait --fn "(window.__audioContexts ?? []).length > 0 && window.__audioContexts.every((context) => context.state === 'running')" --timeout 5000 >/dev/null
}

drive_cues() {
  local BROWSER_SESSION="${BROWSER_SESSION}-autoplay" START_ON_LOAD=0
  echo "$AUTOPLAY_POLICY_JS" >"$VERIFY_DIR/autoplay-policy.js"
  ab --init-script "$VERIFY_DIR/autoplay-policy.js" set viewport 1280 800 >/dev/null || { log "the autoplay session did not start"; return 1; }
  ab open "${URL}${CUE_QUERY}" >/dev/null || return 1
  wait_for_start || { log "the fresh cue drill never loaded"; return 1; }
  record_audio_starts || { log "the audio probe was not installed"; return 1; }
  audio_contexts >"$VERIFY_DIR/cue-contexts-fresh.json" || { log "audio context capture failed"; return 1; }
  sound_toggles >"$VERIFY_DIR/cue-toggles-fresh.json" || { log "sound toggle capture failed"; return 1; }
  start_run && fight_tick_at_least 0 120000 || { log "the fresh cue drill never started"; return 1; }
  canvas_centre || { log "canvas box unreadable"; return 1; }
  click_after_tick 0 0 0 || { log "the canvas was not clicked"; return 1; }
  probe "snapshot().fight.run.tick" >"$VERIFY_DIR/cue-fresh-click.json"
  audio_resumed || log "the audio context did not resume after the canvas click"
  audio_contexts >"$VERIFY_DIR/cue-contexts-fresh-clicked.json" || { log "audio context capture failed"; return 1; }
  fight_tick_at_least "$CUE_TOGGLE_TICK" 30000 || { log "the fresh cue drill never stepped to P4 tick ${CUE_TOGGLE_TICK}"; return 1; }
  ab --json eval "window.__frameClock.audio" | json data.result >"$VERIFY_DIR/cue-fresh-audio.json" || { log "audio capture failed"; return 1; }
  open_settings && ab click "#area_sound" >/dev/null && ab click "#sound" >/dev/null || { log "the sound toggles were not unticked"; return 1; }
  ab --json eval "localStorage.getItem('${SOUND_SETTINGS_KEY}')" | json data.result >"$VERIFY_DIR/cue-sound-off-saved.json" || { log "saved settings capture failed"; return 1; }
  ab console >"$VERIFY_DIR/cue-fresh-console.log" 2>&1 || { log "console capture failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/cue-fresh-page-errors.json" || { log "page error capture failed"; return 1; }

  restart_run || { log "Restart did not reload the fresh cue drill"; return 1; }
  record_audio_starts || { log "the audio probe was not installed"; return 1; }
  probe "snapshot().fight.run.tick ?? -1" >"$VERIFY_DIR/cue-recording-from.json"
  audio_contexts >"$VERIFY_DIR/cue-contexts-loaded.json" || { log "audio context capture failed"; return 1; }
  sound_toggles >"$VERIFY_DIR/cue-toggles-off.json" || { log "sound toggle capture failed"; return 1; }
  start_run || return 1
  fight_tick_at_least "$CUE_TOGGLE_TICK" 30000 || { log "the cue drill never stepped to P4 tick ${CUE_TOGGLE_TICK}"; return 1; }
  open_settings && ab click "#area_sound" >/dev/null && ab click "#sound" >/dev/null || { log "the sound toggles were not clicked"; return 1; }
  probe "snapshot().fight.run.tick" >"$VERIFY_DIR/cue-toggle-click.json"
  audio_resumed || log "the audio context did not resume after the toggle click"
  audio_contexts >"$VERIFY_DIR/cue-contexts-toggled.json" || { log "audio context capture failed"; return 1; }
  sound_toggles >"$VERIFY_DIR/cue-toggles-on.json" || { log "sound toggle capture failed"; return 1; }
  ab --json eval "localStorage.getItem('${SOUND_SETTINGS_KEY}')" | json data.result >"$VERIFY_DIR/cue-sound-saved.json" || { log "saved settings capture failed"; return 1; }
  fight_tick_at_least "$CUE_LAST_TICK" 60000 || { log "the cue drill never stepped to P4 tick ${CUE_LAST_TICK}"; return 1; }
  ab --json eval "window.__frameClock.audio" | json data.result >"$VERIFY_DIR/cue-toggle-audio.json" || { log "audio capture failed"; return 1; }
  probe "log()" >"$VERIFY_DIR/cue-toggle.json"
  ab console >"$VERIFY_DIR/cue-toggle-console.log" 2>&1 || { log "console capture failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/cue-toggle-page-errors.json" || { log "page error capture failed"; return 1; }

  restart_run || { log "Restart did not reload the cue drill"; return 1; }
  record_audio_starts || { log "the audio probe was not installed"; return 1; }
  audio_contexts >"$VERIFY_DIR/cue-contexts-reloaded.json" || { log "audio context capture failed"; return 1; }
  sound_toggles >"$VERIFY_DIR/cue-toggles-reloaded.json" || { log "sound toggle capture failed"; return 1; }
  start_run && fight_tick_at_least 0 120000 || { log "the reloaded cue drill never started"; return 1; }
  canvas_centre || { log "canvas box unreadable"; return 1; }
  click_after_tick 0 0 0 || { log "the canvas was not clicked"; return 1; }
  audio_resumed || log "the audio context did not resume after the canvas click"
  audio_contexts >"$VERIFY_DIR/cue-contexts-clicked.json" || { log "audio context capture failed"; return 1; }
  fight_tick_at_least "$CUE_CHAT_BEFORE_TICK" 30000 || { log "the cue drill never stepped to P4 tick ${CUE_CHAT_BEFORE_TICK}"; return 1; }
  ab --json get text "#game_chat" >"$VERIFY_DIR/cue-chat-before.json" || { log "chat text capture failed"; return 1; }
  fight_tick_at_least "$CUE_CHAT_TICK" 30000 || { log "the cue drill never stepped to the lifeforce tell at P4 tick ${CUE_CHAT_TICK}"; return 1; }
  ab wait "$CHAT_POLL_WAIT_MS" >/dev/null
  ab --json get text "#game_chat" >"$VERIFY_DIR/cue-chat.json" || { log "chat text capture failed"; return 1; }
  fight_tick_at_least "$CUE_LAST_TICK" 60000 || { log "the reloaded cue drill never stepped to P4 tick ${CUE_LAST_TICK}"; return 1; }
  probe "log()" >"$VERIFY_DIR/cues.json"
  ab --json eval "window.__frameClock.audio" | json data.result >"$VERIFY_DIR/cue-audio.json" || { log "audio capture failed"; return 1; }
  ab console >"$VERIFY_DIR/cue-console.log" 2>&1 || { log "console capture failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/cue-page-errors.json" || { log "page error capture failed"; return 1; }
  ab close >/dev/null 2>&1
}

click_result() {
  local loaded
  loaded="$(ab --json eval "performance.timeOrigin" | json data.result)" || return 1
  ab click "#$1" >/dev/null || return 1
  reloaded_from "$loaded" || { log "#$1 never loaded a new run"; return 1; }
}

telemetry_box() {
  ab --json eval "({ checked: document.getElementById('perf_data')?.checked ?? null, saved: localStorage.getItem('archive-ocellus:perf-data'), version: document.getElementById('app_version')?.textContent ?? null, search: location.search })" | json data.result
}

click_boss() {
  tile_pixel "$1" "$UNDER_BOSS_TILE" "$2" click boss
}

kill_and_wait_for_beacon() {
  fight_tick_at_least 2 120000 || { log "the telemetry page never reached P4 tick 2"; return 1; }
  ab eval "window.__archiveOcellusProbe.setBossHp(${KILL_RESULT_BOSS_HP})" >/dev/null || { log "the boss HP was not set"; return 1; }
  click_boss telemetry "$KILL_RESULT_CLICK_TICK" || { log "the boss was not clicked on the telemetry page"; return 1; }
  ab wait --fn "window.__archiveOcellusProbe.snapshot().fight?.run.kind === 'ended'" --timeout 60000 >/dev/null || { log "the telemetry run never ended"; return 1; }
  ab wait "$TELEMETRY_BEACON_WAIT_MS" >/dev/null
}

drive_telemetry() {
  local before after restored
  ab network route "**/telemetry.json" --body '{"sampleRate":1}' >/dev/null && ab network route "**/t" --body '' >/dev/null || { log "the telemetry routes were not set"; ab network unroute >/dev/null; return 1; }
  ab network requests --clear >/dev/null || return 1
  ab open "${URL}${KILL_RESULT_QUERY}" >/dev/null || return 1
  fight_tick_at_least 2 120000 && ab click "#pause" >/dev/null && ab wait "$TELEMETRY_PAUSE_MS" >/dev/null && ab click "#resume" >/dev/null || { log "the telemetry run was not paused and resumed"; ab network unroute >/dev/null; return 1; }
  kill_and_wait_for_beacon || { ab network unroute >/dev/null; return 1; }
  before="$(telemetry_box)" || return 1
  ab click "#perf_data" >/dev/null || { log "the performance data box was not clicked"; ab network unroute >/dev/null; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/telemetry-page-errors.json" || { log "page error capture failed"; return 1; }
  click_result result_retry || { ab network unroute >/dev/null; return 1; }
  after="$(telemetry_box)" || return 1
  kill_and_wait_for_beacon || { ab network unroute >/dev/null; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/telemetry-opted-out-page-errors.json" || { log "page error capture failed"; return 1; }
  ab --json network requests | json data.requests >"$VERIFY_DIR/telemetry-requests.json" || { log "telemetry request capture failed"; return 1; }
  ab click "#perf_data" >/dev/null || { log "the performance data box was not ticked again"; ab network unroute >/dev/null; return 1; }
  restored="$(telemetry_box)" || return 1
  ab network unroute >/dev/null || { log "the telemetry routes were not lifted"; return 1; }
  printf '{"before":%s,"after":%s,"restored":%s}\n' "$before" "$after" "$restored" >"$VERIFY_DIR/telemetry-box.json"
}

record_setup_draws() {
  ab eval '(() => {
    const record = window.__setupDraws = { frames: 0, orbFrames: 0, getReady: 0 };
    let orbs = 0;
    const fillText = CanvasRenderingContext2D.prototype.fillText;
    CanvasRenderingContext2D.prototype.fillText = function (text, ...rest) {
      if (String(text).startsWith("GET READY")) record.getReady++;
      if (this.font.endsWith("px Stats_11") && /^\d+$/.test(String(text))) orbs++;
      return fillText.call(this, text, ...rest);
    };
    const frame = () => {
      record.frames++;
      if (orbs > 0) record.orbFrames++;
      orbs = 0;
      requestAnimationFrame(frame);
    };
    requestAnimationFrame(frame);
  })()' >/dev/null
}

record_ticks_seen() {
  ab eval '(() => {
    const seen = window.__ticksSeen = [];
    const watch = () => {
      const t = window.__archiveOcellusProbe.snapshot().tick;
      if (seen[seen.length - 1] !== t) seen.push(t);
      requestAnimationFrame(watch);
    };
    watch();
  })()' >/dev/null
}

gate_state() {
  ab --json eval "({ start: document.getElementById('start')?.checkVisibility() === true, pause: document.getElementById('pause')?.checkVisibility() === true, resume: document.getElementById('resume')?.checkVisibility() === true })" | json data.result
}

click_with_departing_input() {
  local slot_x slot_y
  panel_point "$LOADOUT_SLOT_X" "$LOADOUT_SLOT_Y" || return 1
  slot_x=$PX slot_y=$PY
  tile_pixel departing "$WALK_TARGET_TILE" now || return 1
  panel_offset "$PROTECT_MAGIC_RIGHT_PX" "$PROTECT_DOWN_PX" || return 1
  printf '[["mouse","move","%d","%d"],["mouse","down","left"],["mouse","up","left"],["press","%s"],["mouse","move","%d","%d"],["mouse","down","left"],["mouse","up","left"],["press","%s"],["mouse","move","%d","%d"],["mouse","down","left"],["mouse","up","left"],["click","#%s"]]' \
    "$CLICK_X" "$CLICK_Y" "$PRAYER_KEY" $((CX + PDX)) $((CY + PDY)) \
    "$KEYBIND_DEFAULT_KEY" "$slot_x" "$slot_y" "$1" | ab batch --bail >/dev/null
}

replace_run() {
  local button="$1" name="$2" origin waiting first_tick first_row
  origin="$(ab --json eval "performance.timeOrigin" | json data.result)" || return 1
  click_with_departing_input "$button" || { log "${name}: the walk, prayer and inventory clicks or #${button} were not sent"; return 1; }
  ab wait --fn "document.getElementById('start')?.checkVisibility() === true && performance.timeOrigin !== $origin" --timeout 60000 >/dev/null || log "${name}: no reloaded page showed Start"
  ab wait "$REPLACEMENT_HOLD_MS" >/dev/null
  waiting="$(ab --json eval "(() => { const probe = window.__archiveOcellusProbe, snapshot = probe.snapshot(); return { reloaded: performance.timeOrigin !== $origin, search: location.search, start: document.getElementById('start')?.checkVisibility() === true, pause: document.getElementById('pause') !== null, tick: snapshot.tick, ticking: snapshot.ticking, rows: probe.log().rows.length }; })()" | json data.result)" || return 1
  [[ "$(json start <<<"$waiting")" != true ]] || ab click "#start" >/dev/null || { log "${name}: Start was not clicked"; return 1; }
  ab wait --fn "window.__archiveOcellusProbe.snapshot().tick > $(json tick <<<"$waiting")" --timeout 30000 >/dev/null || log "${name}: the world never ticked"
  first_tick="$(ab --json eval "(() => { const snapshot = window.__archiveOcellusProbe.snapshot(), carrier = snapshot.fight?.player; return { tick: snapshot.tick, player: snapshot.player, destination: snapshot.destination, weapon: carrier?.equipped.weapon ?? null, slot0: carrier?.inventory[0] ?? null }; })()" | json data.result)" || return 1
  ab wait --fn "window.__archiveOcellusProbe.log().rows.length > $(json rows <<<"$waiting")" --timeout 30000 >/dev/null || log "${name}: the boss never stepped"
  first_row="$(probe "log().rows.map((row) => ({ tick: row.tick, tile: row.playerAtPostTick.tile, prayer: row.playerAtPostTick.prayer, inputs: row.inputs })).at(-1) ?? null")" || return 1
  printf '{"waiting":%s,"firstTick":%s,"firstRow":%s}\n' "$waiting" "$first_tick" "$first_row" >"$VERIFY_DIR/${name}.json"
}

drive_setup_pause() {
  local held
  START_ON_LOAD=0 ab open "${URL}${SETUP_QUERY}" >/dev/null || return 1
  wait_for_start || { log "the set-up page never showed Start"; return 1; }
  record_setup_draws || { log "the set-up draw probe was not installed"; return 1; }
  ab wait "$SETUP_WATCH_MS" >/dev/null
  ab --json eval "({ snapshot: window.__archiveOcellusProbe.snapshot(), rows: window.__archiveOcellusProbe.log().rows.length, draws: window.__setupDraws })" | json data.result >"$VERIFY_DIR/setup.json" || { log "set-up state capture failed"; return 1; }
  gate_state >"$VERIFY_DIR/setup-gate.json" || return 1
  ab screenshot "$VERIFY_DIR/setup.png" >/dev/null || { log "set-up screenshot failed"; return 1; }
  bind_inventory_key "$KEYBIND_NEW_KEY" || { log "the inventory key was not bound before Start"; return 1; }
  ab --json eval "({ snapshot: window.__archiveOcellusProbe.snapshot(), rows: window.__archiveOcellusProbe.log().rows.length })" | json data.result >"$VERIFY_DIR/setup-bound.json" || { log "bound state capture failed"; return 1; }
  start_run && fight_tick_at_least 1 120000 || { log "Start did not begin the run"; return 1; }
  ab press "$KEYBIND_NEW_KEY" >/dev/null && ab wait 300 >/dev/null || return 1
  probe "snapshot().panel" >"$VERIFY_DIR/setup-started-key.json"

  fight_tick_at_least "$PAUSE_AT_TICK" 60000 || { log "the run never reached P4 tick ${PAUSE_AT_TICK}"; return 1; }
  ab click "#pause" >/dev/null || { log "Pause was not clicked"; return 1; }
  held="$(probe "snapshot().tick")" || return 1
  ab wait "$PAUSE_HOLD_MS" >/dev/null
  probe "snapshot()" >"$VERIFY_DIR/pause-held.json"
  gate_state >"$VERIFY_DIR/pause-gate.json" || return 1
  ab screenshot "$VERIFY_DIR/pause.png" >/dev/null || { log "pause screenshot failed"; return 1; }
  bind_inventory_key "$PAUSE_REBIND_KEY" || { log "the inventory key was not bound while paused"; return 1; }
  probe "snapshot()" >"$VERIFY_DIR/pause-bound.json"
  record_ticks_seen || { log "the tick probe was not installed"; return 1; }
  ab click "#resume" >/dev/null || { log "Resume was not clicked"; return 1; }
  ab wait 2000 >/dev/null
  ab --json eval "window.__ticksSeen" | json data.result >"$VERIFY_DIR/pause-ticks.json" || { log "tick capture failed"; return 1; }
  ab press "$PAUSE_REBIND_KEY" >/dev/null && ab wait 300 >/dev/null || return 1
  probe "snapshot().panel" >"$VERIFY_DIR/pause-resumed-key.json"
  printf '{"held":%s,"resumed":%s}\n' "$held" "$(gate_state)" >"$VERIFY_DIR/pause-key.json"
  probe "log()" >"$VERIFY_DIR/pause-log.json"
  bind_inventory_key "$KEYBIND_DEFAULT_KEY" || { log "the default inventory key was not restored"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/setup-pause-page-errors.json" || { log "page error capture failed"; return 1; }
  ab click "#pause" >/dev/null || { log "Pause was not clicked before Restart"; return 1; }
  replace_run restart_fight restart-paused
}

# A sprite started with new Image() holds agent-browser's open on the load event. The set-up panel does not need that event.
record_get_ready() {
  ab eval '(() => {
    const now = () => window.__archiveOcellusProbe?.snapshot() ?? null;
    const record = { installedAt: now(), clickTick: null, overlay: {}, player: {} };
    window.__getReady = record;
    const fillText = CanvasRenderingContext2D.prototype.fillText;
    CanvasRenderingContext2D.prototype.fillText = function (text, ...rest) {
      const count = /^GET READY\.\.\.(\d+)$/.exec(String(text))?.[1];
      const t = count === undefined ? undefined : now()?.tick;
      if (t !== undefined && !(record.overlay[t] ??= []).includes(Number(count))) record.overlay[t].push(Number(count));
      return fillText.call(this, text, ...rest);
    };
    document.addEventListener("mousedown", (event) => { if (event.target?.id === "world") record.clickTick ??= now()?.tick ?? null; }, true);
    const frame = () => {
      const snapshot = now();
      if (snapshot?.player) record.player[snapshot.tick] = snapshot.player;
      requestAnimationFrame(frame);
    };
    frame();
  })()' >/dev/null
}

drive_stored_view() {
  local BROWSER_SESSION="${BROWSER_SESSION}-stored-view"
  echo "$VIEWPORT_RENDERS_JS" >"$VERIFY_DIR/viewport-renders.js"
  ab --init-script "$VERIFY_DIR/viewport-renders.js" set viewport 1280 800 >/dev/null || { log "the stored view session did not start"; return 1; }
  START_ON_LOAD=0 ab open "${URL}osrs-assets/manifest.json" >/dev/null || return 1
  ab eval "localStorage.setItem('${SOUND_SETTINGS_KEY}', JSON.stringify({ version: 1, values: { use3dView: false, rotated: 'south' } }))" >/dev/null || { log "the 2D view was not stored"; return 1; }
  ab --json eval "JSON.parse(localStorage.getItem('${SOUND_SETTINGS_KEY}')).values" | json data.result >"$VERIFY_DIR/stored-view-before.json" || { log "the stored view was not read"; return 1; }
  ab open "${URL}${STORED_VIEW_QUERY}" >/dev/null || return 1
  ab wait --fn "window.__archiveOcellusProbe?.snapshot().ticking === true && window.__archiveOcellusProbe.snapshot().tick >= 8" --timeout 90000 >/dev/null || log "the page with a stored 2D view never started ticking"
  ab screenshot "$VERIFY_DIR/stored-view.png" >/dev/null || { log "stored view screenshot failed"; return 1; }
  ab --json eval "({ tick: window.__archiveOcellusProbe?.snapshot().tick ?? null, viewportRenders: window.__viewportRenders.count, saved: JSON.parse(localStorage.getItem('${SOUND_SETTINGS_KEY}')).values })" |
    json data.result >"$VERIFY_DIR/stored-view.json" || { log "stored view capture failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/stored-view-page-errors.json" || { log "page error capture failed"; return 1; }
  ab close >/dev/null 2>&1
}

drive_get_ready() {
  START_ON_LOAD=0 ab open "${URL}${GET_READY_QUERY}" >/dev/null || return 1
  record_get_ready || { log "the GET READY probe was not installed"; return 1; }
  start_run || return 1
  ab wait --fn "window.__archiveOcellusProbe?.snapshot().ticking === true && window.__archiveOcellusProbe.snapshot().tick >= ${GET_READY_CLICK_TICK}" \
    --timeout 90000 >/dev/null || { log "the GET READY page never started ticking"; return 1; }
  tile_pixel get-ready "$WALK_TARGET_TILE" now click || return 1
  fight_tick_at_least 1 30000 || { log "the boss never stepped to P4 tick 1 after GET READY"; return 1; }
  ab --json eval "window.__getReady" | json data.result >"$VERIFY_DIR/get-ready.json" || { log "GET READY capture failed"; return 1; }
  probe "log()" >"$VERIFY_DIR/get-ready-log.json"
  ab --json errors | json data.errors >"$VERIFY_DIR/get-ready-page-errors.json" || { log "page error capture failed"; return 1; }
}

drive_load_retry() {
  local file opened deadline
  file="$(node -p 'require(process.argv[1]).assets["npc-" + process.argv[2]].file' "$MANIFEST" "$BOSS_NPC")" || { log "the boss asset is not in the manifest"; return 1; }
  echo "$file" >"$VERIFY_DIR/load-retry-asset.txt"
  ab open about:blank >/dev/null || return 1
  ab network har start --content none >/dev/null || { log "HAR recording did not start"; return 1; }
  ab network route "**/osrs-assets/${file}" --abort >/dev/null || { log "the boss asset route was not set"; return 1; }
  ab network requests --clear >/dev/null || return 1
  START_ON_LOAD=0 ab open "${URL}${LOAD_RETRY_QUERY}" >/dev/null &
  opened=$!
  deadline=$((SECONDS + 90))
  until [[ "$(ab --json network requests --filter "$file" | json data.requests.length)" -gt 0 ]]; do
    (( SECONDS < deadline )) || { log "the page never requested the boss asset"; ab network unroute >/dev/null; wait "$opened"; return 1; }
  done
  ab network unroute >/dev/null || { log "the boss asset route was not lifted"; return 1; }
  wait "$opened" || return 1
  start_run || return 1
  ab wait --fn "window.__archiveOcellusProbe?.snapshot().tick >= 8" --timeout 90000 >/dev/null || log "the trainer never started ticking after the dropped boss asset"
  ab network har stop "$VERIFY_DIR/load-retry.har" >/dev/null || { log "HAR capture failed"; return 1; }
  ab --json network requests --filter "favicon.ico" | json data.requests >"$VERIFY_DIR/load-favicon-requests.json" || { log "favicon request capture failed"; return 1; }
  ab --json eval "({ text: document.body.innerText, tick: window.__archiveOcellusProbe?.snapshot().tick ?? null })" | json data.result >"$VERIFY_DIR/load-retry.json" || { log "load state capture failed"; return 1; }
  ab screenshot "$VERIFY_DIR/load-retry.png" >/dev/null || { log "load retry screenshot failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/load-retry-page-errors.json" || { log "page error capture failed"; return 1; }
}

whats_new_state() {
  ab --json eval "(() => {
    const visible = (element) => element?.checkVisibility() === true;
    const box = (id) => { const r = document.getElementById(id)?.getBoundingClientRect(); return r ? { left: r.left, top: r.top, right: r.right, bottom: r.bottom } : null; };
    const panel = document.getElementById('whats_new_panel');
    const version = document.getElementById('app_version');
    return {
      menuDot: visible(document.querySelector('#whats_new .unseen_dot')),
      whatsNewButton: visible(document.getElementById('whats_new')),
      inAbout: document.getElementById('sidebar_about')?.contains(document.getElementById('whats_new')) === true,
      panel: visible(panel),
      releases: [...(panel?.querySelectorAll('article') ?? [])].map((release) => ({ version: release.querySelector('h3')?.textContent ?? null, notes: [...release.querySelectorAll('li')].map((note) => note.textContent) })),
      panelBox: box('whats_new_panel'),
      credit: document.getElementById('credit_line')?.textContent ?? null,
      version: visible(version) ? version.textContent : null,
      creditBox: box('credit_line'),
      versionBox: box('app_version'),
      seen: localStorage.getItem('archive-ocellus:seen-release'),
      focused: document.activeElement?.id || null,
      focusedVisible: visible(document.activeElement),
      viewport: { width: innerWidth, height: innerHeight, scrollWidth: document.documentElement.scrollWidth },
    };
  })()" | json data.result
}

open_whats_new_page() {
  ab open "${URL}${MENU_QUERY}" >/dev/null && fight_tick_at_least 0 120000 || { log "the What's new page never took its first P4 step"; return 1; }
}

drive_whats_new() {
  local notes first opened small phone closed escape key_opened key_closed key_escaped reloaded
  notes="$(node scripts/release-notes.mjs)" || { log "release-notes.mjs rejected the changelog"; return 1; }
  echo "$notes" >"$VERIFY_DIR/whats-new-notes.md"
  open_whats_new_page || return 1
  first="$(whats_new_state)" || return 1
  ab scrollintoview "#whats_new" >/dev/null && ab screenshot "$VERIFY_DIR/whats-new-unseen.png" >/dev/null || { log "unseen What's new screenshot failed"; return 1; }
  ab click "#whats_new" >/dev/null && ab wait 300 >/dev/null || { log "the What's new button was not clicked"; return 1; }
  opened="$(whats_new_state)" || return 1
  ab screenshot "$VERIFY_DIR/whats-new-open.png" >/dev/null || { log "open What's new screenshot failed"; return 1; }
  ab set viewport $MENU_SMALL_VIEWPORT >/dev/null && ab wait 300 >/dev/null || return 1
  small="$(whats_new_state)" || return 1
  ab screenshot "$VERIFY_DIR/whats-new-small.png" >/dev/null || { log "small What's new screenshot failed"; return 1; }
  ab set viewport $WHATS_NEW_PHONE_VIEWPORT >/dev/null && ab wait 300 >/dev/null || return 1
  phone="$(whats_new_state)" || return 1
  ab screenshot "$VERIFY_DIR/whats-new-phone.png" >/dev/null || { log "phone What's new screenshot failed"; return 1; }
  ab set viewport 1280 800 >/dev/null && ab wait 300 >/dev/null || return 1
  ab click "#whats_new_close" >/dev/null && ab wait 300 >/dev/null || { log "the What's new Close button was not clicked"; return 1; }
  closed="$(whats_new_state)" || return 1
  ab click "#whats_new" >/dev/null && ab wait 300 >/dev/null && ab press Escape >/dev/null && ab wait 300 >/dev/null || { log "Escape was not pressed on the open What's new panel"; return 1; }
  escape="$(whats_new_state)" || return 1
  ab focus "#whats_new" >/dev/null && ab press Enter >/dev/null && ab wait 300 >/dev/null || { log "Enter was not pressed on What's new"; return 1; }
  key_opened="$(whats_new_state)" || return 1
  ab focus "#whats_new_close" >/dev/null && ab press Enter >/dev/null && ab wait 300 >/dev/null || { log "Enter was not pressed on Close"; return 1; }
  key_closed="$(whats_new_state)" || return 1
  ab focus "#whats_new" >/dev/null && ab press Enter >/dev/null && ab wait 300 >/dev/null && ab press Escape >/dev/null && ab wait 300 >/dev/null || { log "Escape was not pressed on the keyboard-opened panel"; return 1; }
  key_escaped="$(whats_new_state)" || return 1
  ab --json errors | json data.errors >"$VERIFY_DIR/whats-new-page-errors.json" || { log "page error capture failed"; return 1; }
  open_whats_new_page || return 1
  reloaded="$(whats_new_state)" || return 1
  ab scrollintoview "#whats_new" >/dev/null && ab screenshot "$VERIFY_DIR/whats-new-seen.png" >/dev/null || { log "seen What's new screenshot failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/whats-new-reload-page-errors.json" || { log "page error capture failed"; return 1; }

  printf '{"first":%s,"opened":%s,"small":%s,"phone":%s,"closed":%s,"escape":%s,"keyOpened":%s,"keyClosed":%s,"keyEscaped":%s,"reloaded":%s}\n' \
    "$first" "$opened" "$small" "$phone" "$closed" "$escape" "$key_opened" "$key_closed" "$key_escaped" "$reloaded" >"$VERIFY_DIR/whats-new.json"
}

p3_page_done() {
  probe "log()" >"$VERIFY_DIR/$1.json" || { log "$1: fight log capture failed"; return 1; }
  ab console >"$VERIFY_DIR/$1-console.log" 2>&1 || { log "$1: console capture failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/$1-page-errors.json" || { log "$1: page error capture failed"; return 1; }
}

pause_by_tab_switch() {
  local trainer
  trainer="$(ab --json tab list | node -e 'let s="";process.stdin.on("data",(d)=>(s+=d)).on("end",()=>console.log(JSON.parse(s).data.tabs.find((tab)=>tab.active).tabId))')" || return 1
  ab tab new about:blank >/dev/null && ab tab close >/dev/null && ab tab "$trainer" >/dev/null || { log "the tab switch that pauses the trainer failed"; return 1; }
  ab wait --fn "window.__archiveOcellusProbe.snapshot().ticking === false && [...document.querySelectorAll('button')].some((button) => button.textContent === 'Resume')" --timeout 5000 >/dev/null ||
    { log "switching tabs did not pause the trainer"; return 1; }
}

click_resume() {
  ab find role button click --name Resume --exact >/dev/null && ab wait --fn "window.__archiveOcellusProbe.snapshot().ticking === true" --timeout 5000 >/dev/null || log "Resume did not restart the trainer"
}

# The WebGL layer reads back blank outside a frame that drew it, so the expected screen waits for a frame callback after a 3D render.
frame_present() {
  local scene="(() => {
    const world = document.querySelector('#world'), area = world.parentElement, edges = world.getBoundingClientRect();
    const box = (e) => { const b = e.getBoundingClientRect(); return { x: b.x, y: b.y, width: b.width, height: b.height }; };
    const meets = (b) => b.width > 0 && b.height > 0 && b.right > edges.left && b.left < edges.right && b.bottom > edges.top && b.top < edges.bottom;
    const covers = (b) => b.left <= edges.left && b.top <= edges.top && b.right >= edges.right && b.bottom >= edges.bottom;
    const layers = [...area.querySelectorAll(':scope > canvas')].filter((canvas) => !canvas.hidden);
    const overlays = [...area.children, ...document.body.children].filter((e) => !layers.includes(e) && !e.contains(world) && getComputedStyle(e).visibility !== 'hidden' && meets(e.getBoundingClientRect()));
    const backdrops = overlays.filter((e) => covers(e.getBoundingClientRect()));
    return { world, box, layers, backdrops, excluded: overlays.flatMap((e) => (backdrops.includes(e) ? [...e.children] : [e])).map(box) };
  })()"
  ab --json eval "new Promise((done) => {
    let clears = window.__webglClears, waited = 0;
    const compose = () => {
      const drew = window.__webglClears !== clears;
      clears = window.__webglClears;
      if (!drew && waited++ < ${PRESENT_FRAME_WAIT_LIMIT}) return requestAnimationFrame(compose);
      const { world, box, layers, backdrops, excluded } = ${scene};
      const expected = new OffscreenCanvas(world.width, world.height), context = expected.getContext('2d');
      context.fillStyle = 'black';
      context.fillRect(0, 0, world.width, world.height);
      for (const layer of layers) context.drawImage(layer, 0, 0);
      for (const backdrop of backdrops) {
        context.fillStyle = getComputedStyle(backdrop).backgroundColor;
        context.fillRect(0, 0, world.width, world.height);
      }
      const frame = {
        ticking: window.__archiveOcellusProbe.snapshot().ticking,
        drew,
        devicePixelRatio,
        centre: window.__archiveOcellusProbe.tileCentre(${PRESENT_CENTRE_TILE}),
        world: { ...box(world), backing: [world.width, world.height] },
        layers: layers.map((layer) => ({ ...box(layer), backing: [layer.width, layer.height] })),
        excluded,
      };
      expected.convertToBlob({ type: 'image/png' }).then((blob) => {
        const reader = new FileReader();
        reader.onload = () => done({ ...frame, expected: String(reader.result).split(',')[1] });
        reader.readAsDataURL(blob);
      });
    };
    requestAnimationFrame(compose);
  })" | node -e '
    let s = "";
    process.stdin.on("data", (d) => (s += d)).on("end", () => {
      const { success, data } = JSON.parse(s);
      if (!success) process.exit(1);
      const { expected, ...frame } = data.result;
      require("fs").writeFileSync(`${process.argv[1]}-expected.png`, Buffer.from(expected, "base64"));
      require("fs").writeFileSync(`${process.argv[1]}.json`, JSON.stringify(frame));
    });
  ' "$VERIFY_DIR/$1" || { log "$1: the expected frame was not composed"; return 1; }
  ab screenshot "$VERIFY_DIR/$1-screen.png" >/dev/null || { log "$1: screenshot failed"; return 1; }
  ab --json eval "${scene}.excluded" | node -e '
    let s = "";
    process.stdin.on("data", (d) => (s += d)).on("end", () => {
      const { success, data } = JSON.parse(s);
      if (!success) process.exit(1);
      const file = `${process.argv[1]}.json`, frame = JSON.parse(require("fs").readFileSync(file, "utf8"));
      require("fs").writeFileSync(file, JSON.stringify({ ...frame, excluded: [...frame.excluded, ...data.result] }));
    });
  ' "$VERIFY_DIR/$1" || { log "$1: the overlays were not measured after the screenshot"; return 1; }
}

camera_still() {
  [[ "$(ab --json eval "new Promise((done) => {
    const seen = [], started = performance.now();
    const look = () => {
      seen.push(JSON.stringify(window.__archiveOcellusProbe.tileCentre($1)));
      if (seen.length >= 5 && seen.slice(-5).every((at) => at === seen.at(-1))) return done(true);
      if (performance.now() - started > 10000) return done(false);
      setTimeout(look, 100);
    };
    look();
  })" | json data.result)" == true ]] || log "the camera never settled on $1"
}

live_present() {
  ab --json eval "({ lost: window.__webglContexts[0].isContextLost(), contexts: window.__webglContexts.length, centre: window.__archiveOcellusProbe.tileCentre(${PRESENT_CENTRE_TILE}) })" |
    json data.result >"$VERIFY_DIR/$1.json" || { log "$1: context state capture failed"; return 1; }
  ab screenshot "$VERIFY_DIR/$1.png" >/dev/null || { log "$1: screenshot failed"; return 1; }
}

drive_layered_present() {
  local BROWSER_SESSION="${BROWSER_SESSION}-present"
  echo "$PRESENT_WEBGL_HOOKS_JS" >"$VERIFY_DIR/present-webgl-hooks.js"
  ab --init-script "$VERIFY_DIR/present-webgl-hooks.js" set viewport 1280 800 >/dev/null || { log "the present session did not start"; return 1; }
  ab open "${URL}${PRESENT_QUERY}" >/dev/null && wait_until_ticking || return 1

  ab set viewport $PRESENT_RESIZED_VIEWPORT >/dev/null || return 1
  ab wait --fn "(([width, height], world) => innerWidth === width && innerHeight === height && world.width === Math.round(world.getBoundingClientRect().width) && world.height === Math.round(world.getBoundingClientRect().height))([${PRESENT_RESIZED_VIEWPORT// /,}], document.querySelector('#world'))" --timeout 5000 >/dev/null ||
    { log "#world never took the ${PRESENT_RESIZED_VIEWPORT} viewport"; return 1; }
  camera_still "$PRESENT_RESIZED_TILE"
  walk_to_tile present-resized "$PRESENT_RESIZED_TILE" "$PRESENT_RESIZED_TILE" || return 1
  pause_by_tab_switch && frame_present present-resized && click_resume || return 1

  ab set viewport $PRESENT_RESIZED_VIEWPORT "$PRESENT_DEVICE_SCALE" >/dev/null || return 1
  ab wait --fn "devicePixelRatio === ${PRESENT_DEVICE_SCALE}" --timeout 5000 >/dev/null || { log "the device scale never became ${PRESENT_DEVICE_SCALE}"; return 1; }
  camera_still "$PRESENT_SCALED_TILE"
  walk_to_tile present-scaled "$PRESENT_SCALED_TILE" "$PRESENT_SCALED_TILE" || return 1
  pause_by_tab_switch && frame_present present-scaled && click_resume || return 1

  ab set viewport 1280 800 >/dev/null && ab wait --fn "devicePixelRatio === 1 && innerWidth === 1280 && document.querySelector('#world').width === Math.round(document.querySelector('#world').getBoundingClientRect().width)" --timeout 5000 >/dev/null || return 1
  pause_by_tab_switch && frame_present present-paused || return 1
  ab wait "$PRESENT_HOLD_MS" >/dev/null && ab screenshot "$VERIFY_DIR/present-paused-held-screen.png" >/dev/null || { log "held pause screenshot failed"; return 1; }
  click_resume
  probe "snapshot().ticking" >"$VERIFY_DIR/present-resumed.json"

  ab eval "(window.__loseContext = window.__webglContexts[0].getExtension('WEBGL_lose_context')).loseContext()" >/dev/null || { log "the WebGL context could not be lost"; return 1; }
  ab wait "$PRESENT_LOST_MS" >/dev/null && live_present present-context-lost || return 1
  ab eval "window.__loseContext.restoreContext()" >/dev/null || { log "the WebGL context could not be restored"; return 1; }
  ab wait --fn "!window.__webglContexts[0].isContextLost()" --timeout 5000 >/dev/null || log "the WebGL context was never restored"
  ab wait "$PRESENT_LOST_MS" >/dev/null && live_present present-context-restored-live || return 1
  pause_by_tab_switch && frame_present present-context-restored && click_resume || return 1
  ab console >"$VERIFY_DIR/present-console.log" 2>&1 || { log "console capture failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/present-page-errors.json" || { log "page error capture failed"; return 1; }
  ab close >/dev/null 2>&1
}

rift_tile() {
  printf 'window.__archiveOcellusProbe.log().rows.flatMap((row) => row.events).find((e) => e.kind === "rift-spawned" && e.rift === "%s")?.tile' "$1"
}

click_tile_after_tick() {
  tile_pixel "$1" "$2" "$3+" click || { log "$1: the click on $2 after P4 tick $3 was not sent"; return 1; }
}

drive_recorded_fights() {
  ab open "${URL}${RECORDED_LEAD_IN_QUERY}" >/dev/null || return 1
  fight_tick_at_least 0 120000 || { log "the lead-in page never started"; return 1; }
  click_plan recorded-lead-in "0+|${RECORDED_RING_TILE}|click|0" "${RECORDED_LEAD_IN_SHOT_TICK}+|${RECORDED_BOSS_TILE}|click|0" || return 1
  fight_tick_at_least "$RECORDED_LEAD_IN_LAST_TICK" 30000 || { log "the lead-in page never reached P4 tick ${RECORDED_LEAD_IN_LAST_TICK}"; return 1; }
  ab screenshot "$VERIFY_DIR/recorded-lead-in.png" >/dev/null || { log "lead-in hit screenshot failed"; return 1; }
  p3_page_done recorded-lead-in || return 1

  ab open "${URL}${RECORDED_ORB_QUERY}" >/dev/null || return 1
  fight_tick_at_least 0 120000 || { log "the waiting orb page never started"; return 1; }
  # Off the orb for the first mark, so the explosions leave the drained player alive to take it on its glow tick.
  click_plan recorded-orb "${RECORDED_ORB_CLICK_TICK}+|${RECORDED_ORB_TILE}|click|0" "$(step_entry 1 "$RECORDED_ORB_DODGE_MARK")" "${RECORDED_ORB_DODGE_MARK}+|${RECORDED_ORB_TILE}|click|0" || return 1
  shot_after_tick $((RECORDED_ORB_LAST_TICK - 2)) 0 recorded-orb-waiting.png || { log "waiting orb screenshot failed"; return 1; }
  fight_tick_at_least "$RECORDED_ORB_LAST_TICK" 30000 || { log "the waiting orb page never reached P4 tick ${RECORDED_ORB_LAST_TICK}"; return 1; }
  ab screenshot "$VERIFY_DIR/recorded-orb-returned.png" >/dev/null || { log "returned orb screenshot failed"; return 1; }
  p3_page_done recorded-orb || return 1

  ab open "${URL}${RECORDED_RIFT_QUERY}" >/dev/null || return 1
  fight_tick_at_least 0 120000 || { log "the rift reset page never started"; return 1; }
  click_tile_after_tick recorded-rift "$(rift_tile "$RECORDED_FIRST_RIFT")" "$RECORDED_RIFT_FIRST_TICK" || return 1
  click_tile_after_tick recorded-rift "$(rift_tile "$RECORDED_SECOND_RIFT")" "$RECORDED_RIFT_SECOND_TICK" || return 1
  fight_tick_at_least "$RECORDED_RIFT_LAST_TICK" 30000 || { log "the rift reset page never reached P4 tick ${RECORDED_RIFT_LAST_TICK}"; return 1; }
  p3_page_done recorded-rift || return 1
}

drive_p4_cycle() {
  ab open "${URL}${DRILL_QUERY}" >/dev/null || return 1
  drive_lead_in || return 1
  ab wait --fn "window.__archiveOcellusProbe?.snapshot().ticking === true && window.__archiveOcellusProbe.snapshot().tick >= 8" \
    --timeout 90000 >/dev/null || { log "trainer never started ticking"; return 1; }
  drive_walk && drive_edge && drive_cycle
}

clear_browser() {
  ab set viewport 1280 800 >/dev/null && ab network unroute >/dev/null && START_ON_LOAD=0 ab open "${URL}osrs-assets/manifest.json" >/dev/null &&
    ab eval "localStorage.clear(); sessionStorage.clear()" >/dev/null && ab console --clear >/dev/null && ab errors --clear >/dev/null
}

run_unit() {
  local unit=$1 VERIFY_DIR="$VERIFY_DIR/units/$1" UNIT_LOG= CX= CY= CLICK_X= CLICK_Y= WALK_ORDERS= started=$SECONDS status=0
  mkdir -p "$VERIFY_DIR" || return 1
  log "unit ${unit}"
  UNIT_LOG="$VERIFY_DIR/unit.log"
  clear_browser || { log "the browser was not cleared before ${unit}"; status=1; }
  [[ $status -ne 0 ]] || "drive_${unit}" || status=$?
  [[ -n "$CX" ]] || canvas_centre >/dev/null 2>&1
  [[ -z "$CX" ]] || printf '{"x":%d,"y":%d,"left":%d,"top":%d,"width":%d,"height":%d}\n' "$CX" "$CY" "$CL" "$CT" "$CW" "$CH" >"$VERIFY_DIR/canvas-centre.json"
  node scripts/verify/judge.mjs "$unit" "$VERIFY_DIR" "$status" $((SECONDS - started))
}

drive() {
  ab set viewport 1280 800 >/dev/null || return 1
  # A new browser's first screenshot takes about 10 s, longer than the hidden lead-in, so it goes to a blank page.
  ab open about:blank >/dev/null && ab screenshot "$VERIFY_DIR/warm-up.png" >/dev/null || { log "warm-up screenshot failed"; return 1; }
  local unit
  for unit in "${BROWSER_UNITS[@]}"; do
    run_unit "$unit"
  done
  node scripts/verify/report.mjs "$VERIFY_DIR" "${BROWSER_UNITS[@]}"
}

release_browser() {
  ab close >/dev/null 2>&1
  agent-browser --session "${BROWSER_SESSION}-autoplay" close >/dev/null 2>&1
  agent-browser --session "${BROWSER_SESSION}-mobile" close >/dev/null 2>&1
  agent-browser --session "${BROWSER_SESSION}-stored-view" close >/dev/null 2>&1
  agent-browser --session "${BROWSER_SESSION}-refused" close >/dev/null 2>&1
  agent-browser --session "${BROWSER_SESSION}-present" close >/dev/null 2>&1
  [[ -n "$LAUNCHED_PID" && -f "$STATE_FILE" && "$(state pid)" == "$LAUNCHED_PID" ]] || return 0
  stop
}

bounded() {
  local seconds=$1 pid watcher status=0
  shift
  "$@" &
  pid=$!
  sleep "$seconds" &
  watcher=$!
  while kill -0 "$pid" 2>/dev/null && kill -0 "$watcher" 2>/dev/null; do
    sleep 0.1
  done
  if kill -0 "$pid" 2>/dev/null; then
    kill "$pid" 2>/dev/null || true
    wait "$pid" 2>/dev/null || true
    status=124
  else
    wait "$pid" || status=$?
  fi
  kill "$watcher" 2>/dev/null || true
  wait "$watcher" 2>/dev/null || true
  return "$status"
}

chrome_launch() {
  local session="archive-ocellus-chrome-$$" line=""
  command -v agent-browser >/dev/null || line="agent-browser is not on PATH"
  mkdir -p "$VERIFY_DIR"
  if [[ -z "$line" ]] && ! bounded 30 agent-browser --session "$session" open about:blank >"$VERIFY_DIR/chrome-open.log" 2>&1; then
    line="$(tail -n 1 "$VERIFY_DIR/chrome-open.log" || true)"
    [[ -n "$line" ]] || line="agent-browser open produced no output"
  fi
  if [[ -z "$line" ]] && ! bounded 30 agent-browser --session "$session" --json eval "1+1" >"$VERIFY_DIR/chrome-eval.log" 2>&1; then
    line="$(tail -n 1 "$VERIFY_DIR/chrome-eval.log" || true)"
    [[ -n "$line" ]] || line="agent-browser eval produced no output"
  fi
  bounded 30 agent-browser --session "$session" close >/dev/null 2>&1 || true
  if [[ -n "$line" ]]; then
    log "chrome: did not launch: ${line}"
    return 1
  fi
  log "chrome: launched"
}

stage_browser() {
  chrome_launch || return 1
  BROWSER_SESSION="archive-ocellus-verify-$(basename "$VERIFY_DIR")"
  LAUNCHED_PID=
  local result=1
  trap 'release_browser; exit 130' INT TERM
  if serve && doctor; then
    drive
    result=$?
  fi
  release_browser || result=1
  trap - INT TERM
  return $result
}

production_listener() {
  VERIFY_PORT=$PRODUCTION_PORT port_listener
}

watch_production_page() {
  local name=$1
  ab wait --fn "window.__orbs?.first !== null" --timeout 90000 >/dev/null || log "${name}: the minimap orbs never drew their numbers"
  start_run || return 1
  sleep "$PRODUCTION_WATCH_SECONDS"
  ab --json eval "({ text: document.body.innerText, orbs: window.__orbs, cssImages: [...new Set([...document.querySelectorAll('*')].flatMap((el) => [...getComputedStyle(el).backgroundImage.matchAll(/url\\(\"?([^\")]+)\"?\\)/g)].map((m) => new URL(m[1], location.href).pathname)))] })" | json data.result >"$VERIFY_DIR/${name}.json" || { log "${name}: page state capture failed"; return 1; }
  ab screenshot "$VERIFY_DIR/${name}.png" >/dev/null || { log "${name}: screenshot failed"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/${name}-page-errors.json" || { log "${name}: page error capture failed"; return 1; }
}

drive_production() {
  local url="http://127.0.0.1:${PRODUCTION_PORT}/${PRODUCTION_QUERY}" opened deadline
  echo "$PRODUCTION_ORBS_JS" >"$VERIFY_DIR/production-orbs.js"
  ab --init-script "$VERIFY_DIR/production-orbs.js" set viewport 1280 800 >/dev/null || { log "the production session did not start"; return 1; }
  ab open "$url" >/dev/null || return 1
  watch_production_page production || return 1

  ab open about:blank >/dev/null || return 1
  ab network har start --content none >/dev/null || { log "HAR recording did not start"; return 1; }
  ab network route "http://127.0.0.1:${PRODUCTION_PORT}/*.png" --abort >/dev/null || { log "the SDK image route was not set"; return 1; }
  ab network requests --clear >/dev/null || return 1
  ab open "$url" >/dev/null &
  opened=$!
  deadline=$((SECONDS + 90))
  until [[ "$(ab --json network requests --filter ".png" | json data.requests.length)" -gt 0 ]]; do
    (( SECONDS < deadline )) || { log "the page never requested an SDK image"; ab network unroute >/dev/null; wait "$opened"; return 1; }
  done
  ab network unroute >/dev/null || { log "the SDK image route was not lifted"; return 1; }
  wait "$opened" || return 1
  watch_production_page production-dropped-images || return 1
  ab network har stop "$VERIFY_DIR/production-dropped-images.har" >/dev/null || { log "HAR capture failed"; return 1; }

  node -e '
    const fs = require("fs"), [dir, port, expectedOrbs] = process.argv.slice(1);
    const read = (name) => JSON.parse(fs.readFileSync(`${dir}/${name}`, "utf8"));
    const statuses = {};
    for (const { request, response } of read("production-dropped-images.har").log.entries) {
      if (new RegExp(`^http://127\\.0\\.0\\.1:${port}/[^/]+\\.png$`).test(request.url)) (statuses[request.url] ??= []).push(response.status);
    }
    // The panel draws its stone frames as CSS backgrounds, which a browser never retries; the check covers the SDK loader.
    const cssImages = new Set(read("production.json").cssImages);
    const failedFirst = Object.entries(statuses).filter(([, attempts]) => attempts[0] === 0);
    const dropped = failedFirst.filter(([url]) => !cssImages.has(new URL(url).pathname));
    const cssDropped = failedFirst.filter(([url]) => cssImages.has(new URL(url).pathname)).map(([url, attempts]) => ({ url, attempts }));
    const page = (name) => {
      const { text, orbs } = read(`${name}.json`);
      return {
        loaded: !text.includes("Loading failed"),
        orbs,
        errors: read(`${name}-page-errors.json`).map((error) => error.text ?? error.message ?? String(error)).slice(0, 3),
        errorCount: read(`${name}-page-errors.json`).length,
      };
    };
    const [clean, retried] = ["production", "production-dropped-images"].map(page);
    const orbsDrawn = ({ orbs }) => orbs.first !== null && JSON.stringify(orbs.first) === expectedOrbs && orbs.last.length === 4 && orbs.blankSinceFirst === 0;
    const checks = {
      productionLoads: clean.loaded,
      productionOrbsShowNumbers: orbsDrawn(clean),
      noProductionPageErrors: clean.errorCount === 0,
      droppedSdkImagesRetried: dropped.length > 0 && dropped.every(([, attempts]) => attempts[attempts.length - 1] === 200),
      productionLoadsAfterDroppedImages: retried.loaded,
      orbsShowNumbersAfterDroppedImages: orbsDrawn(retried),
      noPageErrorsAfterDroppedImages: retried.errorCount === 0,
    };
    console.log(JSON.stringify({ clean, retried, dropped: dropped.map(([url, attempts]) => ({ url, attempts })), cssDropped, checks }, null, 2));
    process.exit(Object.values(checks).every(Boolean) ? 0 : 1);
  ' "$VERIFY_DIR" "$PRODUCTION_PORT" "$PRODUCTION_ORBS" >"$VERIFY_DIR/production-checks.json"
  local verdict=$?
  cat "$VERIFY_DIR/production-checks.json"
  [[ $verdict -eq 0 ]] || log "a production check failed"
  drive_production_old_link || verdict=1
  return $verdict
}

drive_production_old_link() {
  ab open "http://127.0.0.1:${PRODUCTION_PORT}/${PRODUCTION_P3_QUERY}" >/dev/null || return 1
  ab wait --fn "document.getElementById('start')?.checkVisibility() === true && document.getElementById('trainer-loading') === null" --timeout 90000 >/dev/null || { log "the production page never settled behind the loading splash"; return 1; }
  ab --json eval "({ search: location.search, startAt: document.getElementById('start_phase')?.value ?? null, drillControls: document.getElementById('drill_controls') !== null })" |
    json data.result >"$VERIFY_DIR/production-phase-p3.json" || { log "the production phase=p3 page was not read"; return 1; }
  ab --json errors | json data.errors >"$VERIFY_DIR/production-phase-p3-page-errors.json" || { log "page error capture failed"; return 1; }
  node -e '
    const fs = require("fs"), [dir, query] = process.argv.slice(1);
    const page = JSON.parse(fs.readFileSync(`${dir}/production-phase-p3.json`, "utf8"));
    const errors = JSON.parse(fs.readFileSync(`${dir}/production-phase-p3-page-errors.json`, "utf8"));
    const checks = { oldPhaseP3LinkOpensFullFightAtP4: page.search === query && page.startAt === "4" && !page.drillControls && errors.length === 0 };
    console.log(JSON.stringify({ page, errors: errors.length, checks }, null, 2));
    process.exit(Object.values(checks).every(Boolean) ? 0 : 1);
  ' "$VERIFY_DIR" "$PRODUCTION_P3_QUERY" >"$VERIFY_DIR/production-phase-p3-checks.json"
  local verdict=$?
  cat "$VERIFY_DIR/production-phase-p3-checks.json"
  [[ $verdict -eq 0 ]] || log "the old phase=p3 link check failed"
  return $verdict
}

release_production() {
  ab close >/dev/null 2>&1
  [[ -n "$PRODUCTION_PID" ]] || return 0
  kill "$PRODUCTION_PID" 2>/dev/null
  wait "$PRODUCTION_PID" 2>/dev/null
  [[ -z "$(production_listener)" ]] || { log "port ${PRODUCTION_PORT} is still held by $(production_listener)"; return 1; }
  log "production: static server PID ${PRODUCTION_PID} is gone"
}

production_port_free() {
  case "$PRODUCTION_PORT" in 8000 | 8001 | "$VERIFY_PORT")
    log "port ${PRODUCTION_PORT} belongs to another server; refusing to use it"
    return 1
    ;;
  esac
  [[ -z "$(production_listener)" ]] || { log "port ${PRODUCTION_PORT} is already in use by PID $(production_listener)"; return 1; }
}

serve_static() {
  # `python3 -m http.server` listens with a queue of 5, and macOS resets the connections past it when the page fetches
  # its payloads in one burst. 128 is the most macOS grants.
  python3 -c '
import functools, http.server, sys
class Server(http.server.ThreadingHTTPServer):
    request_queue_size = 128
Server(("127.0.0.1", int(sys.argv[1])), functools.partial(http.server.SimpleHTTPRequestHandler, directory=sys.argv[2])).serve_forever()
' "$PRODUCTION_PORT" "$1" >"$2" 2>&1 &
  PRODUCTION_PID=$!
  log "started static server PID ${PRODUCTION_PID} on http://127.0.0.1:${PRODUCTION_PORT}/"
  for _ in $(seq 1 30); do
    curl -sf -o /dev/null "http://127.0.0.1:${PRODUCTION_PORT}/" && return 0
    sleep 0.5
  done
  log "the static server never answered"
  return 1
}

stage_production() {
  chrome_launch || return 1
  production_port_free || return 1
  manifest_ready || { log "assets missing: run scripts/verify.sh assets"; return 1; }
  node node_modules/.bin/webpack --mode production --output-path "$VERIFY_DIR/production" >"$VERIFY_DIR/production-build.log" 2>&1 || { log "the production build failed"; return 1; }

  local BROWSER_SESSION="archive-ocellus-verify-$(basename "$VERIFY_DIR")-production" PRODUCTION_PID= START_ON_LOAD=0 result=1
  trap 'release_production; exit 130' INT TERM
  if serve_static "$VERIFY_DIR/production" "$VERIFY_DIR/production-server.log"; then
    drive_production
    result=$?
  fi
  release_production || result=1
  trap - INT TERM
  return $result
}

perf_gate() {
  json "$1" <"$PERF_GATE"
}

perf_base_revision() {
  local base
  base="$(git rev-parse --verify "${VERIFY_PERF_BASE:-$(git merge-base origin/main HEAD)}^{commit}")" || { log "perf: no base revision; set VERIFY_PERF_BASE"; return 1; }
  log "perf: comparing against base ${base}"
  echo "$base" >"$VERIFY_DIR/perf/base-revision"
}

build_perf_base() {
  local base src="$VERIFY_DIR/perf/base-src"
  base="$(cat "$VERIFY_DIR/perf/base-revision")"
  mkdir -p "$src/public" && git archive "$base" | tar -x -C "$src" || { log "perf: the base tree could not be exported"; return 1; }
  ln -s "$ROOT/public/osrs-assets" "$src/public/osrs-assets"
  if git diff --quiet "$base" -- package.json package-lock.json scripts/install-beta-sdk.sh; then
    ln -s "$ROOT/node_modules" "$src/node_modules"
  else
    log "perf: the base pins other dependencies; installing them"
    (cd "$src" && npm ci --no-audit --no-fund && scripts/install-beta-sdk.sh) >"$VERIFY_DIR/perf/base-install.log" 2>&1 || { log "perf: the base install failed"; return 1; }
  fi
  (cd "$src" && node node_modules/.bin/webpack --mode production --output-path "$VERIFY_DIR/perf/www/base") >"$VERIFY_DIR/perf/base-build.log" 2>&1 || { log "perf: the base build failed"; return 1; }
  rm -rf "$src"
}

perf_tab() {
  ab --json tab list | json data.tabs.0.targetId
}

release_throttle() {
  [[ -n "$THROTTLE_PID" ]] || return 0
  kill "$THROTTLE_PID" 2>/dev/null
  wait "$THROTTLE_PID" 2>/dev/null
  log "perf: CPU throttle holder PID ${THROTTLE_PID} is gone"
  THROTTLE_PID=
}

throttle_perf() {
  local log_file="$VERIFY_DIR/perf/throttle.log"
  : >"$log_file"
  node --import tsx src/perf/devtools.ts throttle "$(ab get cdp-url)" "$(perf_tab)" "$(perf_gate workload.cpuThrottleRate)" >"$log_file" 2>&1 &
  THROTTLE_PID=$!
  for _ in $(seq 1 60); do
    grep -q "^throttled" "$log_file" && { log "perf: $(cat "$log_file"), PID ${THROTTLE_PID}"; return 0; }
    kill -0 "$THROTTLE_PID" 2>/dev/null || break
    sleep 0.5
  done
  log "perf: the CPU throttle did not start: $(cat "$log_file")"
  return 1
}

start_or_await_run() {
  ab wait --fn "document.getElementById('start')?.checkVisibility() === true || window.__perfGate.p4Tick() >= 0" --timeout 120000 >/dev/null || return 1
  [[ "$(ab --json eval "document.getElementById('start')?.checkVisibility() === true" | json data.result)" != true ]] || ab click "#start" >/dev/null
}

perf_capture() {
  local name=$1 side=$2 until=$3 heap_from=${4:-} at
  ab open about:blank >/dev/null && ab open "http://127.0.0.1:${PRODUCTION_PORT}/${side}/$(perf_gate workload.query)#perf" >/dev/null || { log "perf: the ${name} page did not open"; return 1; }
  start_or_await_run || { log "perf: the ${name} run did not start"; return 1; }
  for at in $heap_from "$until"; do
    ab wait --fn "window.__perfGate.p4Tick() >= ${at}" --timeout $((until * 600 + 120000)) >/dev/null || { log "perf: the ${name} run did not reach P4 tick ${at}"; return 1; }
    [[ -z "$heap_from" ]] || node --import tsx src/perf/devtools.ts heap "$(ab get cdp-url)" "$(perf_tab)" >>"$VERIFY_DIR/perf/heap.log" || { log "perf: no heap reading at P4 tick ${at} of ${name}"; return 1; }
  done
  ab --json eval "JSON.stringify(window.__perfGate.capture())" | json data.result >"$VERIFY_DIR/perf/captures/${name}.json" || { log "perf: the ${name} capture could not be read"; return 1; }
  [[ -z "$THROTTLE_PID" ]] || kill -0 "$THROTTLE_PID" 2>/dev/null || { log "perf: the CPU throttle ended during ${name}: $(cat "$VERIFY_DIR/perf/throttle.log")"; return 1; }
  log "perf: captured ${name}"
}

drive_perf() {
  local mode=$1 pair side order
  ab --init-script "$ROOT/src/perf/observer.js" set viewport 1280 800 >/dev/null || { log "the perf session did not start"; return 1; }
  if [[ $mode == pairs ]]; then
    throttle_perf || return 1
    for pair in $(seq 1 "$(perf_gate timing.pairs)"); do
      order=(base head)
      ((pair % 2 == 0)) && order=(head base)
      for side in "${order[@]}"; do
        perf_capture "${side}-${pair}" "$side" "$(perf_gate workload.window.to)" || return 1
      done
    done
    release_throttle
  fi
  perf_capture long head "$(perf_gate workload.resources.to)" "$(perf_gate workload.resources.from)" || return 1
  VERIFY_PERF_BASE="$(cat "$VERIFY_DIR/perf/base-revision")" node node_modules/.bin/tsx src/perf/check.ts "$PERF_GATE" "$VERIFY_DIR/perf/captures" "$VERIFY_DIR/perf/www/head" "$mode" >"$VERIFY_DIR/perf-checks.json"
}

stage_perf() {
  perf_stage pairs
}

stage_perfbudgets() {
  perf_stage no-pairs
}

perf_stage() {
  local mode=$1
  chrome_launch || return 1
  production_port_free || return 1
  manifest_ready || { log "assets missing: run scripts/verify.sh assets"; return 1; }
  mkdir -p "$VERIFY_DIR/perf/captures"
  node node_modules/.bin/webpack --mode production --output-path "$VERIFY_DIR/perf/www/head" >"$VERIFY_DIR/perf/head-build.log" 2>&1 || { log "perf: the head build failed"; return 1; }
  perf_base_revision || return 1
  [[ $mode == no-pairs ]] || build_perf_base || return 1

  local BROWSER_SESSION="archive-ocellus-verify-$(basename "$VERIFY_DIR")-perf" PRODUCTION_PID= THROTTLE_PID= START_ON_LOAD=0 result=1
  trap 'release_throttle; release_production; exit 130' INT TERM
  if serve_static "$VERIFY_DIR/perf/www" "$VERIFY_DIR/perf/server.log"; then
    drive_perf "$mode"
    result=$?
  fi
  release_throttle
  release_production || result=1
  trap - INT TERM
  return $result
}

all_units() {
  local module
  for module in scripts/verify/units/*.mjs; do basename "$module" .mjs; done
}

plan_base() {
  git rev-parse --verify "${VERIFY_PLAN_BASE:-$(git merge-base origin/main HEAD)}^{commit}"
}

changed_paths() {
  git diff --name-only --no-renames "$1"
  git ls-files --others --exclude-standard
}

plan() {
  local base changed=()
  base="$(plan_base)" || { log "plan: no base revision; set VERIFY_PLAN_BASE"; return 1; }
  mapfile -t changed < <(changed_paths "$base")
  log "plan: ${#changed[@]} paths changed since ${base}"
  node node_modules/.bin/tsx src/verifyPlan/main.ts scripts/verify-impact.json scripts/verify/units "$@" -- "${changed[@]}"
}

run_t1() {
  local handoff="$VERIFY_DIR/handoff.json" kind args_file drive_args=()
  mkdir -p "$VERIFY_DIR" "$ROOT/.verify"
  plan --handoff "$handoff" || return $?
  "$0" t0 || return $?
  kind="$(node -e '
    const handoff = JSON.parse(require("fs").readFileSync(process.argv[1], "utf8"));
    if (handoff.kind !== "local" && handoff.kind !== "defer" && handoff.kind !== "drive") process.exit(2);
    process.stdout.write(handoff.kind);
  ' "$handoff")" || { log "t1: the handoff file could not be read"; return 2; }
  case "$kind" in
    local) return 0 ;;
    defer)
      log "t1: this change selects every unit. CI runs them. scripts/verify.sh t2 runs them on this machine."
      return 0
      ;;
    drive)
      args_file="$VERIFY_DIR/handoff-args"
      node -e '
        const fs = require("fs");
        const handoff = JSON.parse(fs.readFileSync(process.argv[1], "utf8"));
        const args = [];
        if (handoff.browser.length > 0) args.push("browser", ...handoff.browser.flatMap((id) => ["--unit", id]));
        args.push(...handoff.stages);
        fs.writeFileSync(process.argv[2], args.join("\n") + (args.length ? "\n" : ""));
      ' "$handoff" "$args_file" || return 2
      mapfile -t drive_args <"$args_file"
      [[ ${#drive_args[@]} -gt 0 ]] || { log "t1: the handoff names no browser unit and no stage"; return 2; }
      exec "$0" "${drive_args[@]}"
      ;;
    *) log "t1: unknown handoff ${kind}"; return 2 ;;
  esac
}

ci_verdict() {
  local sha
  sha="$(git rev-parse --verify "${1:-HEAD}^{commit}")" || { log "ci: no such revision"; return 2; }
  node scripts/verify/ci-verdict.mjs "$sha"
}

judge_evidence() {
  loadout_expectations || return 1
  local dir=$1 unit units=("${@:2}")
  [[ ${#units[@]} -gt 0 ]] || mapfile -t units < <(ls "$dir/units")
  for unit in "${units[@]}"; do
    node scripts/verify/judge.mjs "$unit" "$dir/units/$unit" 0 "$(json seconds <"$dir/units/$unit/verdict.json" 2>/dev/null || echo 0)"
  done
  node scripts/verify/report.mjs "$dir" "${units[@]}"
}

case "${1:-}" in
  serve) mkdir -p "$VERIFY_DIR" "$ROOT/.verify" && ensure_deps && serve && doctor && log "drive ${URL}; evidence in ${VERIFY_DIR}; stop with scripts/verify.sh stop"; exit $? ;;
  doctor) doctor; exit $? ;;
  stop) stop; exit $? ;;
  units) all_units; exit 0 ;;
  plan) plan "${@:2}"; exit $? ;;
  t1) run_t1; exit $? ;;
  chrome) mkdir -p "$VERIFY_DIR" "$ROOT/.verify"; chrome_launch; exit $? ;;
  ci) ci_verdict "${2:-}"; exit $? ;;
  judge) [[ -d "${2:-}/units" ]] || { log "usage: scripts/verify.sh judge <evidence dir> [unit...]"; exit 2; }; judge_evidence "${@:2}"; exit $? ;;
  report) [[ -d "${2:-}/units" ]] || { log "usage: scripts/verify.sh report <evidence dir>"; exit 2; }; node scripts/verify/report.mjs "$2" $(all_units); exit $? ;;
esac

stages=() BROWSER_UNITS=() BROWSER_SHARD= TEST_SCOPE=all
while [[ $# -gt 0 ]]; do
  case "$1" in
    --unit) [[ -n "${2:-}" ]] || { log "--unit needs a unit name"; exit 2; }; BROWSER_UNITS+=("$2"); shift 2 ;;
    --shard) [[ "${2:-}" =~ ^[1-9][0-9]*/[1-9][0-9]*$ ]] || { log "--shard needs INDEX/COUNT, such as 3/8"; exit 2; }; BROWSER_SHARD=$2; shift 2 ;;
    t0) TEST_SCOPE=affected; stages+=(bundle build types test parity); shift ;;
    t2) TEST_SCOPE=all; stages+=(assets build types test browser production); shift ;;
    *) stages+=("$1"); shift ;;
  esac
done
[[ ${#stages[@]} -gt 0 ]] || stages=(assets build types test browser production)
for stage in "${stages[@]}"; do
  case "$stage" in bundle | build | types | test | parity | assets | browser | production | perf | perfbudgets) ;; *) log "unknown stage: ${stage}"; exit 2 ;; esac
done
if [[ " ${stages[*]} " == *" browser "* ]]; then
  [[ ${#BROWSER_UNITS[@]} -gt 0 ]] || mapfile -t BROWSER_UNITS < <(all_units)
  [[ -z "$BROWSER_SHARD" ]] || mapfile -t BROWSER_UNITS < <(node scripts/verify/shard.mjs scripts/verify/unit-seconds.json "${BROWSER_SHARD%/*}" "${BROWSER_SHARD#*/}" "${BROWSER_UNITS[@]}")
  [[ ${#BROWSER_UNITS[@]} -gt 0 ]] || { log "browser shard ${BROWSER_SHARD} has no units"; exit 2; }
  for unit in "${BROWSER_UNITS[@]}"; do
    [[ -f "scripts/verify/units/${unit}.mjs" ]] && declare -F "drive_${unit}" >/dev/null || { log "unknown browser unit ${unit}; scripts/verify.sh units lists them"; exit 2; }
  done
elif [[ ${#BROWSER_UNITS[@]} -gt 0 || -n "$BROWSER_SHARD" ]]; then
  log "--unit and --shard select browser units; add the browser stage"
  exit 2
fi

mkdir -p "$VERIFY_DIR" "$ROOT/.verify"
ensure_deps || { echo "FAIL deps" | tee "$VERIFY_DIR/summary.txt"; exit 1; }
log "evidence: ${VERIFY_DIR}"
failed=0
: >"$VERIFY_DIR/summary.txt"
for stage in "${stages[@]}"; do
  if "stage_$stage"; then
    echo "PASS $stage" | tee -a "$VERIFY_DIR/summary.txt"
  else
    echo "FAIL $stage" | tee -a "$VERIFY_DIR/summary.txt"
    failed=1
  fi
done
exit $failed
