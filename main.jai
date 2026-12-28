#import "Basic";
#import "Compiler";
#import "Hash_Table";
#import "Input";
Math :: #import "Math";
#import "Print_Vars";
#import "Program_Print";
#import "Random";
#import "Sloppy_Math";
#import "Sort";
#import "String";
#import "System";

#import "raylib";

#load "utils.jai";
#load "raylib-utils.jai";
#load "controls.jai";
#load "sprites.jai";

window_width  := 1600;
window_height := 800;

////////////////////////////////////////////////////////////////////////////////////////////////////
// Constants
////////////////////////////////////////////////////////////////////////////////////////////////////

IRON_TWINKLE_COOLDOWN_MS :: 5000;

INCREMENT_Y :: 20;

CAMERA_MOVE_SPEED_BASE :: 4;
CAMERA_ZOOM_LOD_CLOSE_MIN  :: 1.0;
CAMERA_ZOOM_LOD_NORMAL_MIN :: 0.3;

DIRT_HEALTH :: 100;
IRON_HEALTH :: 200;
WALL_HEALTH :: 200;

DWARF_MOVE_SPEED :: 33;
DWARF_MOVE_SPEED_FAST :: DWARF_MOVE_SPEED * 2;
DWARF_FIRED_BY_CANNON_SPEED :: DWARF_MOVE_SPEED_FAST * 5;
DWARF_SPAWN_GRACE_PERIOD_MS :: 2000;

DWARF_MINER_START_COUNT :: 1;
DWARF_MINER_DIG_COOLDOWN_MS    :: 1000;
DWARF_MINER_ATTACK_COOLDOWN_MS :: 2000;
DWARF_MINER_DAMAGE_DIG_PER_SWING    :: 50;
DWARF_MINER_DAMAGE_ATTACK_PER_SWING :: 10;
DWARF_MINER_HIT_CHANCE :: 0.50; // TODO: will have to be based on level
DWARF_MINER_SPAWN_MS :: 100000000;
DWARF_MINER_SPAWN_ENABLED :: true;
DWARF_MINER_STARTING_HP :: 75;

DWARF_MINER_ANIMATION_IDLE_START_FRAME            :: 1;
DWARF_MINER_ANIMATION_IDLE_FRAME_COUNT            :: 8;
DWARF_MINER_ANIMATION_IDLE_FRAME_DURATION_MS      :: 100;
DWARF_MINER_ANIMATION_WALK_START_FRAME            :: 9;
DWARF_MINER_ANIMATION_WALK_FRAME_COUNT            :: 8;
DWARF_MINER_ANIMATION_WALK_FRAME_DURATION_MS      :: 100;
DWARF_MINER_ANIMATION_MINE_DOWN_START_FRAME       :: 17;
DWARF_MINER_ANIMATION_MINE_DOWN_FRAME_COUNT       :: 8;
DWARF_MINER_ANIMATION_MINE_DOWN_FRAME_ACTION      :: 22;
DWARF_MINER_ANIMATION_MINE_DOWN_FRAME_DURATION_MS :: 100;
DWARF_MINER_ANIMATION_MINE_SIDE_START_FRAME       :: 25;
DWARF_MINER_ANIMATION_MINE_SIDE_FRAME_COUNT       :: 8;
DWARF_MINER_ANIMATION_MINE_SIDE_FRAME_ACTION      :: 30;
DWARF_MINER_ANIMATION_MINE_SIDE_FRAME_DURATION_MS :: 100;
DWARF_MINER_ANIMATION_MINE_UP_START_FRAME         :: 33;
DWARF_MINER_ANIMATION_MINE_UP_FRAME_COUNT         :: 8;
DWARF_MINER_ANIMATION_MINE_UP_FRAME_ACTION        :: 38;
DWARF_MINER_ANIMATION_MINE_UP_FRAME_DURATION_MS   :: 100;
DWARF_MINER_ANIMATION_DIE_START_FRAME             :: 57;
DWARF_MINER_ANIMATION_DIE_FRAME_COUNT             :: 6;
DWARF_MINER_ANIMATION_DIE_FRAME_DURATION_MS       :: 100;

DWARF_WARRIOR_START_COUNT :: 1;
DWARF_WARRIOR_DIG_COOLDOWN_MS    :: 2000;
DWARF_WARRIOR_ATTACK_COOLDOWN_MS :: 1000;
DWARF_WARRIOR_DAMAGE_DIG_PER_SWING    :: 25;
DWARF_WARRIOR_DAMAGE_ATTACK_PER_SWING :: 50;
DWARF_WARRIOR_HIT_CHANCE :: 0.80; // TODO: will have to be based on level
DWARF_WARRIOR_SPAWN_ENABLED :: true;
DWARF_WARRIOR_STARTING_HP :: 100;

DWARF_WARRIOR_ANIMATION_IDLE_START_FRAME        :: 1;
DWARF_WARRIOR_ANIMATION_IDLE_FRAME_COUNT        :: 5;
DWARF_WARRIOR_ANIMATION_IDLE_FRAME_DURATION_MS  :: 100;
DWARF_WARRIOR_ANIMATION_WALK_START_FRAME        :: 6;
DWARF_WARRIOR_ANIMATION_WALK_FRAME_COUNT        :: 8;
DWARF_WARRIOR_ANIMATION_WALK_FRAME_DURATION_MS  :: 100;
DWARF_WARRIOR_ANIMATION_ATTACK_DOWN_START_FRAME       :: 14;
DWARF_WARRIOR_ANIMATION_ATTACK_DOWN_FRAME_COUNT       :: 7;
DWARF_WARRIOR_ANIMATION_ATTACK_DOWN_FRAME_ACTION      :: 17;
DWARF_WARRIOR_ANIMATION_ATTACK_DOWN_FRAME_DURATION_MS :: 100;
DWARF_WARRIOR_ANIMATION_ATTACK_SIDE_START_FRAME       :: 21;
DWARF_WARRIOR_ANIMATION_ATTACK_SIDE_FRAME_COUNT       :: 7;
DWARF_WARRIOR_ANIMATION_ATTACK_SIDE_FRAME_ACTION      :: 24;
DWARF_WARRIOR_ANIMATION_ATTACK_SIDE_FRAME_DURATION_MS :: 100;
DWARF_WARRIOR_ANIMATION_ATTACK_UP_START_FRAME         :: 28;
DWARF_WARRIOR_ANIMATION_ATTACK_UP_FRAME_COUNT         :: 7;
DWARF_WARRIOR_ANIMATION_ATTACK_UP_FRAME_ACTION        :: 31;
DWARF_WARRIOR_ANIMATION_ATTACK_UP_FRAME_DURATION_MS   :: 100;
DWARF_WARRIOR_ANIMATION_DIE_START_FRAME         :: 38;
DWARF_WARRIOR_ANIMATION_DIE_FRAME_COUNT         :: 7;
DWARF_WARRIOR_ANIMATION_DIE_FRAME_DURATION_MS   :: 100;

SHAMAN_ANIMATION_REVEAL_START_FRAME       :: 1;
SHAMAN_ANIMATION_REVEAL_FRAME_COUNT       :: 8;
SHAMAN_ANIMATION_REVEAL_FRAME_DURATION_MS :: 100;
SHAMAN_ANIMATION_IDLE_START_FRAME       :: 9;
SHAMAN_ANIMATION_IDLE_FRAME_COUNT       :: 8;
SHAMAN_ANIMATION_IDLE_FRAME_DURATION_MS :: 100;
SHAMAN_ANIMATION_ATTACK_UP_START_FRAME       :: 25;
SHAMAN_ANIMATION_ATTACK_UP_FRAME_COUNT       :: 8;
SHAMAN_ANIMATION_ATTACK_UP_FRAME_DURATION_MS :: 100;
SHAMAN_ANIMATION_ATTACK_UP_FRAME_ACTION      :: 28;
SHAMAN_ANIMATION_ATTACK_SIDE_START_FRAME       :: 33;
SHAMAN_ANIMATION_ATTACK_SIDE_FRAME_COUNT       :: 8;
SHAMAN_ANIMATION_ATTACK_SIDE_FRAME_DURATION_MS :: 100;
SHAMAN_ANIMATION_ATTACK_SIDE_FRAME_ACTION      :: 36;
SHAMAN_ANIMATION_ATTACK_DOWN_START_FRAME       :: 41;
SHAMAN_ANIMATION_ATTACK_DOWN_FRAME_COUNT       :: 8;
SHAMAN_ANIMATION_ATTACK_DOWN_FRAME_DURATION_MS :: 100;
SHAMAN_ANIMATION_ATTACK_DOWN_FRAME_ACTION      :: 44;
SHAMAN_ANIMATION_SUMMON_START_FRAME       :: 49;
SHAMAN_ANIMATION_SUMMON_FRAME_COUNT       :: 16;
SHAMAN_ANIMATION_SUMMON_FRAME_DURATION_MS :: 100;
SHAMAN_ANIMATION_SUMMON_FRAME_ACTION      :: 61;

SHAMAN_SUMMON_COOLDOWN_MS :: 40000;
SHAMAN_ATTACK_COOLDOWN_MS :: 2000;
SHAMAN_ATTACK_DAMAGE_PER_SWING :: 75;
SHAMAN_HIT_CHANCE :: 0.80; // TODO: will have to be based on level
SHAMAN_SPAWN_ENABLED :: true;
SHAMAN_STARTING_HP :: 1000;

SPIDER_QUEEN_ANIMATION_REVEAL_START_FRAME            :: 33;
SPIDER_QUEEN_ANIMATION_REVEAL_FRAME_COUNT            :: 9;
SPIDER_QUEEN_ANIMATION_REVEAL_FRAME_DURATION_MS      :: 100;
SPIDER_QUEEN_ANIMATION_IDLE_START_FRAME              :: 1;
SPIDER_QUEEN_ANIMATION_IDLE_FRAME_COUNT              :: 8;
SPIDER_QUEEN_ANIMATION_IDLE_FRAME_DURATION_MS        :: 100;
SPIDER_QUEEN_ANIMATION_ATTACK_UP_START_FRAME         :: 9;
SPIDER_QUEEN_ANIMATION_ATTACK_UP_FRAME_COUNT         :: 8;
SPIDER_QUEEN_ANIMATION_ATTACK_UP_FRAME_DURATION_MS   :: 100;
SPIDER_QUEEN_ANIMATION_ATTACK_UP_FRAME_ACTION        :: 13;
SPIDER_QUEEN_ANIMATION_ATTACK_SIDE_START_FRAME       :: 25;
SPIDER_QUEEN_ANIMATION_ATTACK_SIDE_FRAME_COUNT       :: 8;
SPIDER_QUEEN_ANIMATION_ATTACK_SIDE_FRAME_DURATION_MS :: 100;
SPIDER_QUEEN_ANIMATION_ATTACK_SIDE_FRAME_ACTION      :: 28;
SPIDER_QUEEN_ANIMATION_ATTACK_DOWN_START_FRAME       :: 17;
SPIDER_QUEEN_ANIMATION_ATTACK_DOWN_FRAME_COUNT       :: 8;
SPIDER_QUEEN_ANIMATION_ATTACK_DOWN_FRAME_DURATION_MS :: 100;
SPIDER_QUEEN_ANIMATION_ATTACK_DOWN_FRAME_ACTION      :: 21;
SPIDER_QUEEN_ANIMATION_SUMMON_START_FRAME            :: 42;
SPIDER_QUEEN_ANIMATION_SUMMON_FRAME_COUNT            :: 8;
SPIDER_QUEEN_ANIMATION_SUMMON_FRAME_DURATION_MS      :: 50;
SPIDER_QUEEN_ANIMATION_SUMMON_FRAME_ACTION           :: 46;

SPIDER_QUEEN_SUMMON_COOLDOWN_MS :: 5000;
SPIDER_QUEEN_ATTACK_COOLDOWN_MS :: 2000;
SPIDER_QUEEN_ATTACK_DAMAGE_PER_SWING :: 75;
SPIDER_QUEEN_HIT_CHANCE :: 0.80; // TODO: will have to be based on level
SPIDER_QUEEN_SPAWN_ENABLED :: true;
SPIDER_QUEEN_STARTING_HP :: 3000;

SPIDER_ANIMATION_IDLE_START_FRAME              :: 1;
SPIDER_ANIMATION_IDLE_FRAME_COUNT              :: 8;
SPIDER_ANIMATION_IDLE_FRAME_DURATION_MS        :: 100;
SPIDER_ANIMATION_WALK_START_FRAME              :: 9;
SPIDER_ANIMATION_WALK_FRAME_COUNT              :: 4;
SPIDER_ANIMATION_WALK_FRAME_DURATION_MS        :: 100;
SPIDER_ANIMATION_ATTACK_UP_START_FRAME         :: 13;
SPIDER_ANIMATION_ATTACK_UP_FRAME_COUNT         :: 4;
SPIDER_ANIMATION_ATTACK_UP_FRAME_DURATION_MS   :: 100;
SPIDER_ANIMATION_ATTACK_UP_FRAME_ACTION        :: 16;
SPIDER_ANIMATION_ATTACK_DOWN_START_FRAME       :: 17;
SPIDER_ANIMATION_ATTACK_DOWN_FRAME_COUNT       :: 4;
SPIDER_ANIMATION_ATTACK_DOWN_FRAME_DURATION_MS :: 100;
SPIDER_ANIMATION_ATTACK_DOWN_FRAME_ACTION      :: 20;
SPIDER_ANIMATION_ATTACK_SIDE_START_FRAME       :: 21;
SPIDER_ANIMATION_ATTACK_SIDE_FRAME_COUNT       :: 4;
SPIDER_ANIMATION_ATTACK_SIDE_FRAME_DURATION_MS :: 100;
SPIDER_ANIMATION_ATTACK_SIDE_FRAME_ACTION      :: 24;

SPIDER_ATTACK_COOLDOWN_MS :: 2000;
SPIDER_ATTACK_DAMAGE_PER_SWING :: 25;
SPIDER_HIT_CHANCE :: 0.80; // TODO: will have to be based on level
SPIDER_SPAWN_ENABLED :: true;
SPIDER_STARTING_HP :: 300;

GOBLIN_MOVE_SPEED :: 20;
GOBLIN_ATTACK_COOLDOWN_MS :: 1000;
GOBLIN_ATTACK_DAMAGE_PER_SWING :: 25;
GOBLIN_HIT_CHANCE :: 0.80; // TODO: will have to be based on level
GOBLIN_SPAWN_ENABLED :: true;
GOBLIN_STARTING_HP :: 100;
GOBLIN_LINE_OF_SIGHT_TILE_COUNT :: 15;

GOBLIN_ANIMATION_IDLE_START_FRAME       :: 1;
GOBLIN_ANIMATION_IDLE_FRAME_COUNT       :: 16;
GOBLIN_ANIMATION_IDLE_FRAME_DURATION_MS :: 100;
GOBLIN_ANIMATION_WALK_START_FRAME       :: 17;
GOBLIN_ANIMATION_WALK_FRAME_COUNT       :: 16;
GOBLIN_ANIMATION_WALK_FRAME_DURATION_MS :: 100;
GOBLIN_ANIMATION_ATTACK_START_FRAME       :: 33;
GOBLIN_ANIMATION_ATTACK_FRAME_COUNT       :: 13;
GOBLIN_ANIMATION_ATTACK_FRAME_ACTION      :: 40;
GOBLIN_ANIMATION_ATTACK_FRAME_DURATION_MS :: 100;
GOBLIN_ANIMATION_DIE_START_FRAME        :: 65;
GOBLIN_ANIMATION_DIE_FRAME_COUNT        :: 6;
GOBLIN_ANIMATION_DIE_FRAME_DURATION_MS  :: 100;

PARTICLE_FLOAT_SPEED :: -15.0;

DWARF_MINER_DROP_SHADOW_CLOSE_SOURCE_COL :: 6;
DWARF_MINER_DROP_SHADOW_CLOSE_SOURCE_ROW :: 4;
DWARF_MINER_DROP_SHADOW_CLOSE_SOURCE_RECT :: Rectangle.{
    DWARF_MINER_DROP_SHADOW_CLOSE_SOURCE_COL * TILEMAP_GENERAL_TILE_WIDTH,
    DWARF_MINER_DROP_SHADOW_CLOSE_SOURCE_ROW * TILEMAP_GENERAL_TILE_HEIGHT,
    TILEMAP_GENERAL_TILE_WIDTH,
    TILEMAP_GENERAL_TILE_HEIGHT,
};

DWARF_MINER_DROP_SHADOW_FAR_SOURCE_COL :: 7;
DWARF_MINER_DROP_SHADOW_FAR_SOURCE_ROW :: 4;
DWARF_MINER_DROP_SHADOW_FAR_SOURCE_RECT :: Rectangle.{
    DWARF_MINER_DROP_SHADOW_FAR_SOURCE_COL * TILEMAP_GENERAL_TILE_WIDTH,
    DWARF_MINER_DROP_SHADOW_FAR_SOURCE_ROW * TILEMAP_GENERAL_TILE_HEIGHT,
    TILEMAP_GENERAL_TILE_WIDTH,
    TILEMAP_GENERAL_TILE_HEIGHT,
};

DWARF_WARRIOR_DROP_SHADOW_CLOSE_SOURCE_COL :: 6;
DWARF_WARRIOR_DROP_SHADOW_CLOSE_SOURCE_ROW :: 3;
DWARF_WARRIOR_DROP_SHADOW_CLOSE_SOURCE_RECT :: Rectangle.{
    DWARF_WARRIOR_DROP_SHADOW_CLOSE_SOURCE_COL * TILEMAP_GENERAL_TILE_WIDTH,
    DWARF_WARRIOR_DROP_SHADOW_CLOSE_SOURCE_ROW * TILEMAP_GENERAL_TILE_HEIGHT,
    TILEMAP_GENERAL_TILE_WIDTH,
    TILEMAP_GENERAL_TILE_HEIGHT,
};

DWARF_WARRIOR_DROP_SHADOW_FAR_SOURCE_COL :: 7;
DWARF_WARRIOR_DROP_SHADOW_FAR_SOURCE_ROW :: 3;
DWARF_WARRIOR_DROP_SHADOW_FAR_SOURCE_RECT :: Rectangle.{
    DWARF_WARRIOR_DROP_SHADOW_FAR_SOURCE_COL * TILEMAP_GENERAL_TILE_WIDTH,
    DWARF_WARRIOR_DROP_SHADOW_FAR_SOURCE_ROW * TILEMAP_GENERAL_TILE_HEIGHT,
    TILEMAP_GENERAL_TILE_WIDTH,
    TILEMAP_GENERAL_TILE_HEIGHT,
};

GOBLIN_DROP_SHADOW_CLOSE_SOURCE_COL :: 6;
GOBLIN_DROP_SHADOW_CLOSE_SOURCE_ROW :: 5;
GOBLIN_DROP_SHADOW_CLOSE_SOURCE_RECT :: Rectangle.{
    GOBLIN_DROP_SHADOW_CLOSE_SOURCE_COL * TILEMAP_GENERAL_TILE_WIDTH,
    GOBLIN_DROP_SHADOW_CLOSE_SOURCE_ROW * TILEMAP_GENERAL_TILE_HEIGHT,
    TILEMAP_GENERAL_TILE_WIDTH,
    TILEMAP_GENERAL_TILE_HEIGHT,
};

GOBLIN_DROP_SHADOW_FAR_SOURCE_COL :: 7;
GOBLIN_DROP_SHADOW_FAR_SOURCE_ROW :: 5;
GOBLIN_DROP_SHADOW_FAR_SOURCE_RECT :: Rectangle.{
    GOBLIN_DROP_SHADOW_FAR_SOURCE_COL * TILEMAP_GENERAL_TILE_WIDTH,
    GOBLIN_DROP_SHADOW_FAR_SOURCE_ROW * TILEMAP_GENERAL_TILE_HEIGHT,
    TILEMAP_GENERAL_TILE_WIDTH,
    TILEMAP_GENERAL_TILE_HEIGHT,
};

NUMBER_ONE_SOURCE_ROW :: 9;
NUMBER_ONE_SOURCE_COL :: 0;

PARTICLE_IRON_ORE_TWINKLE_TIME_TO_LIVE_MS   :: 1500;
PARTICLE_IRON_ORE_TWINKLE_SPRITE_SOURCE_ROW :: 6;
PARTICLE_IRON_ORE_TWINKLE_SPRITE_SOURCE_COL :: 3;

PARTICLE_GOLD_TIME_TO_LIVE_MS   :: 1500;
PARTICLE_GOLD_SPRITE_SOURCE_ROW :: 0;
PARTICLE_GOLD_SPRITE_SOURCE_COL :: 9;

PARTICLE_DWARF_DEATH_TIME_TO_LIVE_MS   :: 1500;
PARTICLE_DWARF_DEATH_SPRITE_SOURCE_ROW :: 0;
PARTICLE_DWARF_DEATH_SPRITE_SOURCE_COL :: 8;

PARTICLE_SHAMAN_DEATH_TIME_TO_LIVE_MS   :: 3000;
PARTICLE_SHAMAN_DEATH_SPRITE_SOURCE_ROW :: 4;
PARTICLE_SHAMAN_DEATH_SPRITE_SOURCE_COL :: 2;

PARTICLE_SPIDER_QUEEN_DEATH_TIME_TO_LIVE_MS   :: 3000;
PARTICLE_SPIDER_QUEEN_DEATH_SPRITE_SOURCE_ROW :: 4;
PARTICLE_SPIDER_QUEEN_DEATH_SPRITE_SOURCE_COL :: 3;

PARTICLE_ENTITY_DEATH_POOF_TIME_TO_LIVE_MS :: 3000;
PARTICLE_ENTITY_DEATH_POOF_SPRITE_SOURCE_ROW :: 4;
PARTICLE_ENTITY_DEATH_POOF_SPRITE_SOURCE_COL :: 1;

PARTICLE_GOBLIN_DEATH_TIME_TO_LIVE_MS   :: 1500;
PARTICLE_GOBLIN_DEATH_SPRITE_SOURCE_ROW :: 1;
PARTICLE_GOBLIN_DEATH_SPRITE_SOURCE_COL :: 8;

PARTICLE_DWARF_AGGRO_TIME_TO_LIVE_MS   :: 1000;
PARTICLE_DWARF_AGGRO_SPRITE_SOURCE_ROW :: 1;
PARTICLE_DWARF_AGGRO_SPRITE_SOURCE_COL :: 9;

PARTICLE_DWARF_SELECTED_TIME_TO_LIVE_MS   :: 99999999;
PARTICLE_DWARF_SELECTED_SPRITE_SOURCE_ROW :: 1;
PARTICLE_DWARF_SELECTED_SPRITE_SOURCE_COL :: 7;

PARTICLE_DAMAGE_STAR_TIME_TO_LIVE_MS   :: 750;
PARTICLE_DAMAGE_STAR_SPRITE_SOURCE_ROW :: 1;
PARTICLE_DAMAGE_STAR_SPRITE_SOURCE_COL :: 6;
PARTICLE_DAMAGE_STAR_STARTING_SPEED    :: 50;

PARTICLE_DAMAGE_TIME_TO_LIVE_MS :: 1500;

LAVA_DAMAGE_PER_HIT :: 20;
LAVA_SPRITE_SOURCE_ROW :: 1;
LAVA_SPRITE_SOURCE_COL :: 5;
LAVA_FLOWING_FRAME_COUNT :: 8;

WATER_FLOWING_FRAME_COUNT :: LAVA_FLOWING_FRAME_COUNT;

WATER_STILL_FRAME_COUNT :: 4;
WATER_STILL_FRAME_DURATION_MS :: 750;

SCALE :: 1;

TILEMAP_GENERAL_TILE_WIDTH   :: 32;
TILEMAP_GENERAL_TILE_HEIGHT  :: 32;
TILEMAP_GENERAL_WORLD_WIDTH  :: TILEMAP_GENERAL_TILE_WIDTH  * SCALE;
TILEMAP_GENERAL_WORLD_HEIGHT :: TILEMAP_GENERAL_TILE_HEIGHT * SCALE;
TILEMAP_GENERAL_WORLD_WIDTH_RECIPROCAL  :: 1.0 / TILEMAP_GENERAL_WORLD_WIDTH;
TILEMAP_GENERAL_WORLD_HEIGHT_RECIPROCAL :: 1.0 / TILEMAP_GENERAL_WORLD_HEIGHT;

WORLD_COLS_HUGE   :: 2048;
WORLD_ROWS_HUGE   :: WORLD_COLS_HUGE;
WORLD_COLS_LARGE  :: WORLD_COLS_HUGE   * 0.5;
WORLD_ROWS_LARGE  :: WORLD_COLS_LARGE;
WORLD_COLS_MEDIUM :: WORLD_COLS_LARGE  * 0.5;
WORLD_ROWS_MEDIUM :: WORLD_COLS_MEDIUM;
WORLD_COLS_SMALL  :: WORLD_COLS_MEDIUM * 0.5;
WORLD_ROWS_SMALL  :: WORLD_COLS_SMALL;
WORLD_COLS_TUTORIAL_CONTROLS         :: 32;
WORLD_ROWS_TUTORIAL_CONTROLS         :: 32;
WORLD_COLS_TUTORIAL_LAVA_AND_WATER   :: 128;
WORLD_ROWS_TUTORIAL_LAVA_AND_WATER   :: 128;
WORLD_COLS_TUTORIAL_CAVE_TRAPPING    :: 128;
WORLD_ROWS_TUTORIAL_CAVE_TRAPPING    :: 128;
WORLD_COLS_TUTORIAL_DARK_CAVES       :: 128;
WORLD_ROWS_TUTORIAL_DARK_CAVES       :: 128;
WORLD_COLS_TUTORIAL_FIGHTING_MINIONS :: 128;
WORLD_ROWS_TUTORIAL_FIGHTING_MINIONS :: 128;
WORLD_COLS_TUTORIAL_OUTPOSTS         :: 128;
WORLD_ROWS_TUTORIAL_OUTPOSTS         :: 128;
WORLD_COLS_TUTORIAL_GRADUATION       :: 128;
WORLD_ROWS_TUTORIAL_GRADUATION       :: 128;

TILE_WIDTH_F  :: cast(float32) TILEMAP_GENERAL_WORLD_WIDTH;
TILE_HEIGHT_F :: cast(float32) TILEMAP_GENERAL_WORLD_HEIGHT;

// TODO: don't hardcode this
WORLD_WIDTH  :: WORLD_COLS_HUGE * TILE_WIDTH_F;
WORLD_HEIGHT :: WORLD_ROWS_HUGE * TILE_HEIGHT_F; 

CHUNK_SIZE_TILE_COUNT :: 32;
CHUNK_SIZE_F :: TILE_WIDTH_F * CHUNK_SIZE_TILE_COUNT;
CHUNK_COUNT :: cast(int) ((WORLD_WIDTH * WORLD_HEIGHT) / (CHUNK_SIZE_F * CHUNK_SIZE_F));

TRANSPARENT_WHITE :: Color.{ 255, 255, 255, 100 };
TRANSPARENT_RED   :: Color.{ 255,   0,   0, 100 };
TRANSPARENT_GREEN :: Color.{   0, 255,   0, 100 };

WATER_FLOW_COOLDOWN_MS :: 1000;
LAVA_FLOW_COOLDOWN_MS  :: 2500;

// TODO: gold and points probably depend on difficulty level

GOLD_FROM_MINE_DIRT :: 1;
GOLD_FROM_MINE_IRON :: 75;
GOLD_FROM_TREASURE  :: 75;

POINTS_FROM_MINE_DIRT :: 1;
POINTS_FROM_MINE_IRON :: 50;
POINTS_FROM_TREASURE  :: 75;

GOLD_COST_OUTPOST      :: 250;
GOLD_COST_DYNAMITE  :: 50;
GOLD_COST_OBSIDIAN  :: 75;
GOLD_COST_PATH_STEP :: 5;
GOLD_COST_WALL      :: 50;

PANIC_PAUSE_DURATION_MS :: 7500;
PANIC_PAUSE_COOLDOWN_MS :: 30000;

ALERT_BANNER_TEXT_MS :: 3000;
HOME_BASE_UNDER_ATTACK_COOLDOWN_MS :: 10000;

////////////////////////////////////////////////////////////////////////////////////////////////////
// Metagame state
////////////////////////////////////////////////////////////////////////////////////////////////////

MetagameThingRunning :: enum {
    MAIN_MENU;
    ROUND;
    TUTORIAL_CONTROLS;
}

MainMenuScreen :: enum {
    ROOT;
    SETTINGS;
    TUTORIAL;
}

MetagameState :: enum {
    RUNNING;
    PAUSED;
    GAME_OVER;
}

PauseState :: enum {
    MENU;
    OPTIONS;
}

GameOverState :: enum {
    MENU;
    LOOK_AROUND;
}

Level :: enum {
    NORMAL;
    TUTORIAL_CONTROLS;
}

SoundEffectType :: enum {
    DIGGING             :: 0;
    SHAMAN_REVEAL       :: 1;
    SPIDER_QUEEN_REVEAL :: 2;
}

SOUND_EFFECT_TYPE_COUNT :: #run (cast(*Type_Info_Enum) type_info(SoundEffectType)).values.count;

// TODO: I feel like an enum isn't great for this because we may want multiple keys of the same value...
SoundEffectTypeMaxCurrentlyPlaying :: enum {
    DIGGING       :: 3;
    SHAMAN_REVEAL :: 2;
    SPIDER_QUEEN_REVEAL :: 1;
}

SoundEffect :: struct {
    id: int;
    type: SoundEffectType;
    duration_remaining_ms: int;
    duck_music: bool;
}

RENDER_TEXTURES_RESIZE_DEBOUNCE_MS :: 200;

Metagame :: struct {
    state : MetagameState;
    thing_running : MetagameThingRunning;
    main_menu_screen : MainMenuScreen;
    initialized : bool;
    should_quit_game : bool;
    debug_mode : bool;
    pause_state : PauseState;
    game_over_state : GameOverState;
    controls : Controls;
    level : Level;
    music_currently_playing : Music;
    deduck_music_ms : int;
}

sounds : [SOUND_EFFECT_TYPE_COUNT] Sound;
sound_effects_currently_playing : [..] SoundEffect;
sound_effect_currently_playing_counts : [SOUND_EFFECT_TYPE_COUNT] int;
sound_effect_maximums : [SOUND_EFFECT_TYPE_COUNT] int;

////////////////////////////////////////////////////////////////////////////////////////////////////
// Tilemap source rectangles
////////////////////////////////////////////////////////////////////////////////////////////////////

TILEMAP_SOURCE_RECT_OUTPOST_FLOOR  :: #run sprite_source_rect_generate(4,  0,  TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT);
TILEMAP_SOURCE_RECT_HOME_BASE      :: #run sprite_source_rect_generate(5,  0,  TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT, 3, 3);
TILEMAP_SOURCE_RECT_OUTPOST        :: #run sprite_source_rect_generate(10, 0, TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT);
TILEMAP_SOURCE_RECT_IRON_ORE_CLOSE :: #run sprite_source_rect_generate(5,  3,  TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT);
TILEMAP_SOURCE_RECT_WALL           :: #run sprite_source_rect_generate(1,  4,  TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT);
TILEMAP_SOURCE_RECT_IRON_ORE_FAR   :: #run sprite_source_rect_generate(5,  4,  TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT);
TILEMAP_SOURCE_RECT_SPIDER_WEB     :: #run sprite_source_rect_generate(6,  4,  TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT);
TILEMAP_SOURCE_RECT_DYNAMITE       :: #run sprite_source_rect_generate(0,  4,  TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT);
TILEMAP_SOURCE_RECT_DIRT_GENERAL   :: #run sprite_source_rect_generate(4,  4,  TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT);
TILEMAP_SOURCE_RECT_TREASURE       :: #run sprite_source_rect_generate(0,  5,  TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT);
TILEMAP_SOURCE_RECT_HOLE           :: #run sprite_source_rect_generate(3,  5,  TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT);
TILEMAP_SOURCE_RECT_OBSIDIAN       :: #run sprite_source_rect_generate(4,  5,  TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT);

TILEMAP_SOURCE_RECT_COL_CANNON_PERIMETER :: 5;
TILEMAP_SOURCE_RECT_ROW_CANNON_PERIMETER :: 5;
TILEMAP_SOURCE_RECT_CANNON_PERIMETER :: #run sprite_source_rect_generate(
    TILEMAP_SOURCE_RECT_COL_CANNON_PERIMETER,
    TILEMAP_SOURCE_RECT_ROW_CANNON_PERIMETER,
    TILEMAP_GENERAL_TILE_WIDTH,
    TILEMAP_GENERAL_TILE_HEIGHT
);

TILEMAP_SOURCE_RECT_HOME_BASE_FLOOR_WEST       :: #run sprite_source_rect_generate(7, 5,  TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT);
TILEMAP_SOURCE_RECT_HOME_BASE_FLOOR_NORTH_WEST :: #run sprite_source_rect_generate(6, 5,  TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT);
TILEMAP_SOURCE_RECT_HOME_BASE_FLOOR_SOUTH_WEST :: #run sprite_source_rect_generate(8, 5,  TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT);
TILEMAP_SOURCE_RECT_HOME_BASE_FLOOR_NORTH      :: #run sprite_source_rect_generate(6, 6,  TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT);
TILEMAP_SOURCE_RECT_HOME_BASE_FLOOR_CENTER     :: #run sprite_source_rect_generate(7, 6,  TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT);
TILEMAP_SOURCE_RECT_HOME_BASE_FLOOR_SOUTH      :: #run sprite_source_rect_generate(8, 6,  TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT);
TILEMAP_SOURCE_RECT_REMOVE                     :: #run sprite_source_rect_generate(0, 7,  TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT);
TILEMAP_SOURCE_RECT_HOME_BASE_FLOOR_NORTH_EAST :: #run sprite_source_rect_generate(6, 7,  TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT);
TILEMAP_SOURCE_RECT_HOME_BASE_FLOOR_EAST       :: #run sprite_source_rect_generate(7, 7,  TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT);
TILEMAP_SOURCE_RECT_HOME_BASE_FLOOR_SOUTH_EAST :: #run sprite_source_rect_generate(8, 7,  TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT);
TILEMAP_SOURCE_RECT_OUTPOST_FLOOR_FAR_LOD      :: #run sprite_source_rect_generate(6, 8,  TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT);
TILEMAP_SOURCE_RECT_HOME_BASE_FLOOR_FAR_LOD    :: #run sprite_source_rect_generate(7, 8,  TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT);
TILEMAP_SOURCE_RECT_COIN                       :: #run sprite_source_rect_generate(0, 9,  TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT);
TILEMAP_SOURCE_RECT_IRON                       :: #run sprite_source_rect_generate(4, 9,  TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT);
TILEMAP_SOURCE_RECT_DIRT                       :: #run sprite_source_rect_generate(7, 9,  TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT);
TILEMAP_SOURCE_RECT_OUTLINE_1_BY_1             :: #run sprite_source_rect_generate(0, 10, TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT);
TILEMAP_SOURCE_RECT_OUTLINE_3_BY_3             :: #run sprite_source_rect_generate(1, 10, TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT, 3, 3);
TILEMAP_SOURCE_RECT_OUTPOST_MENU_3_BY_3        :: #run sprite_source_rect_generate(4, 10, TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT, 3, 3);
TILEMAP_SOURCE_RECT_OUTPOST_MENU_SPAWN_MINERS  :: #run sprite_source_rect_generate(7, 10, TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT);
TILEMAP_SOURCE_RECT_TOO_EXPENSIVE              :: #run sprite_source_rect_generate(0, 11, TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT);
TILEMAP_SOURCE_RECT_OUTPOST_MENU_SPAWN_WARRIOR :: #run sprite_source_rect_generate(7, 11, TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT);
TILEMAP_SOURCE_RECT_OUTPOST_MENU_CANNON        :: #run sprite_source_rect_generate(7, 12, TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT);
TILEMAP_SOURCE_RECT_OUTLINE_4_BY_3             :: #run sprite_source_rect_generate(2, 13, TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT, 4, 3);
TILEMAP_SOURCE_RECT_OUTLINE_2_BY_2             :: #run sprite_source_rect_generate(4, 13, TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT, 2, 2);

TILEMAP_OUTPOST_WORLD_WIDTH  :: 3 * TILEMAP_GENERAL_WORLD_WIDTH;
TILEMAP_OUTPOST_WORLD_HEIGHT :: 3 * TILEMAP_GENERAL_WORLD_HEIGHT;

////////////////////////////////////////////////////////////////////////////////////////////////////
// Entity animation parameters
////////////////////////////////////////////////////////////////////////////////////////////////////

TILEMAP_DWARF_MINER_TILE_WIDTH     :: 96;
TILEMAP_DWARF_MINER_TILE_HEIGHT    :: 64;
TILEMAP_DWARF_MINER_TILE_PADDING_X :: 32;
TILEMAP_DWARF_MINER_TILE_PADDING_Y :: 24;
DWARF_MINER_SCALE_X                :: TILEMAP_DWARF_WARRIOR_TILE_WIDTH  / TILEMAP_GENERAL_TILE_WIDTH;
DWARF_MINER_SCALE_Y                :: TILEMAP_DWARF_WARRIOR_TILE_HEIGHT / TILEMAP_GENERAL_TILE_HEIGHT;
TILEMAP_DWARF_MINER_WORLD_WIDTH    :: TILEMAP_GENERAL_WORLD_WIDTH * DWARF_MINER_SCALE_X;
TILEMAP_DWARF_MINER_WORLD_HEIGHT   :: TILEMAP_GENERAL_WORLD_WIDTH * DWARF_MINER_SCALE_Y;

TILEMAP_DWARF_WARRIOR_TILE_WIDTH     :: 96;
TILEMAP_DWARF_WARRIOR_TILE_HEIGHT    :: 64;
TILEMAP_DWARF_WARRIOR_TILE_PADDING_X :: 32;
TILEMAP_DWARF_WARRIOR_TILE_PADDING_Y :: 24;
DWARF_WARRIOR_SCALE_X                :: TILEMAP_DWARF_WARRIOR_TILE_WIDTH  / TILEMAP_GENERAL_TILE_WIDTH;
DWARF_WARRIOR_SCALE_Y                :: TILEMAP_DWARF_WARRIOR_TILE_HEIGHT / TILEMAP_GENERAL_TILE_HEIGHT;
TILEMAP_DWARF_WARRIOR_WORLD_WIDTH    :: TILEMAP_GENERAL_WORLD_WIDTH * DWARF_WARRIOR_SCALE_X;
TILEMAP_DWARF_WARRIOR_WORLD_HEIGHT   :: TILEMAP_GENERAL_WORLD_WIDTH * DWARF_WARRIOR_SCALE_Y;

TILEMAP_GOBLIN_TILE_WIDTH     :: 96;
TILEMAP_GOBLIN_TILE_HEIGHT    :: 64;
TILEMAP_GOBLIN_TILE_PADDING_X :: 32;
TILEMAP_GOBLIN_TILE_PADDING_Y :: 24;
GOBLIN_SCALE_X                :: TILEMAP_GOBLIN_TILE_WIDTH  / TILEMAP_GENERAL_TILE_WIDTH;
GOBLIN_SCALE_Y                :: TILEMAP_GOBLIN_TILE_HEIGHT / TILEMAP_GENERAL_TILE_HEIGHT;
TILEMAP_GOBLIN_WORLD_WIDTH    :: TILEMAP_GENERAL_WORLD_WIDTH  * GOBLIN_SCALE_X;
TILEMAP_GOBLIN_WORLD_HEIGHT   :: TILEMAP_GENERAL_WORLD_HEIGHT * GOBLIN_SCALE_Y;

// TODO: make these less confusing (wtf is padding and scale factor?)
TILEMAP_SHAMAN_TILE_WIDTH     :: 128;
TILEMAP_SHAMAN_TILE_HEIGHT    :: 48;
TILEMAP_SHAMAN_TILE_PADDING_X :: 48;
TILEMAP_SHAMAN_TILE_PADDING_Y :: 4;
SHAMAN_SCALE_FACTOR           :: 2;
SHAMAN_SCALE_X                :: SHAMAN_SCALE_FACTOR * TILEMAP_SHAMAN_TILE_WIDTH  / TILEMAP_GENERAL_TILE_WIDTH;
SHAMAN_SCALE_Y                :: SHAMAN_SCALE_FACTOR * TILEMAP_SHAMAN_TILE_HEIGHT / TILEMAP_GENERAL_TILE_HEIGHT;
TILEMAP_SHAMAN_WORLD_WIDTH  :: TILEMAP_GENERAL_WORLD_WIDTH  * 2;
TILEMAP_SHAMAN_WORLD_HEIGHT :: TILEMAP_GENERAL_WORLD_HEIGHT * 2;
TILEMAP_SHAMAN_WORLD_WIDTH_SCALED  :: TILEMAP_GENERAL_WORLD_WIDTH  * SHAMAN_SCALE_X;
TILEMAP_SHAMAN_WORLD_HEIGHT_SCALED :: TILEMAP_GENERAL_WORLD_HEIGHT * SHAMAN_SCALE_Y;

// TODO: make these less confusing (wtf is padding and scale factor?)
TILEMAP_SPIDER_QUEEN_TILE_WIDTH     :: 128;
TILEMAP_SPIDER_QUEEN_TILE_HEIGHT    :: 96;
TILEMAP_SPIDER_QUEEN_TILE_PADDING_X :: 56;
TILEMAP_SPIDER_QUEEN_TILE_PADDING_Y :: 34;
SPIDER_QUEEN_SCALE_FACTOR           :: 2;
SPIDER_QUEEN_SCALE_X                :: SPIDER_QUEEN_SCALE_FACTOR * TILEMAP_SPIDER_QUEEN_TILE_WIDTH  / TILEMAP_GENERAL_TILE_WIDTH;
SPIDER_QUEEN_SCALE_Y                :: SPIDER_QUEEN_SCALE_FACTOR * TILEMAP_SPIDER_QUEEN_TILE_HEIGHT / TILEMAP_GENERAL_TILE_HEIGHT;
TILEMAP_SPIDER_QUEEN_WORLD_WIDTH  :: TILEMAP_GENERAL_WORLD_WIDTH  * 4;
TILEMAP_SPIDER_QUEEN_WORLD_HEIGHT :: TILEMAP_GENERAL_WORLD_HEIGHT * 3;
TILEMAP_SPIDER_QUEEN_WORLD_WIDTH_SCALED  :: TILEMAP_GENERAL_WORLD_WIDTH  * SPIDER_QUEEN_SCALE_X;
TILEMAP_SPIDER_QUEEN_WORLD_HEIGHT_SCALED :: TILEMAP_GENERAL_WORLD_HEIGHT * SPIDER_QUEEN_SCALE_Y;

TILEMAP_SPIDER_TILE_WIDTH     :: 32;
TILEMAP_SPIDER_TILE_HEIGHT    :: 32;
TILEMAP_SPIDER_TILE_PADDING_X :: 0;
TILEMAP_SPIDER_TILE_PADDING_Y :: 0;
SPIDER_SCALE_FACTOR         :: 3;
SPIDER_SCALE_X              :: TILEMAP_SPIDER_TILE_WIDTH  / TILEMAP_GENERAL_TILE_WIDTH;
SPIDER_SCALE_Y              :: TILEMAP_SPIDER_TILE_HEIGHT / TILEMAP_GENERAL_TILE_HEIGHT;
TILEMAP_SPIDER_WORLD_WIDTH_SCALED  :: TILEMAP_GENERAL_WORLD_WIDTH * SPIDER_SCALE_X;
TILEMAP_SPIDER_WORLD_HEIGHT_SCALED :: TILEMAP_GENERAL_WORLD_WIDTH * SPIDER_SCALE_Y;

PARTICLE_TEXT_SIZE :: 20;

////////////////////////////////////////////////////////////////////////////////////////////////////
// Tilemap source rectangles
////////////////////////////////////////////////////////////////////////////////////////////////////

tilemap_texture_general : Texture;
lava_flowing_texture    : Texture;
water_flowing_texture   : Texture;
water_still_texture     : Texture;
dirt_texture            : Texture;
dwarf_miner_texture     : Texture;
dwarf_warrior_texture   : Texture;
goblin_texture          : Texture;
shaman_texture          : Texture;
spider_queen_texture    : Texture;
spider_texture          : Texture;

init_textures :: () {
    // TODO: have just one big happy atlas, maybe?
    tilemap_texture_general = LoadTexture("data/tilemap-general.png");
    lava_flowing_texture    = LoadTexture("data/lava-flowing.png");
    water_flowing_texture   = LoadTexture("data/water-flowing.png");
    water_still_texture     = LoadTexture("data/water-still.png");
    dirt_texture            = LoadTexture("data/dirt.png");
    dwarf_miner_texture     = LoadTexture("data/dwarf-miner.png");
    dwarf_warrior_texture   = LoadTexture("data/dwarf-warrior.png");
    goblin_texture          = LoadTexture("data/goblin.png");
    shaman_texture          = LoadTexture("data/shaman.png");
    spider_queen_texture    = LoadTexture("data/spider-queen.png");
    spider_texture          = LoadTexture("data/spider.png");

    world_render_texture    = LoadRenderTexture(GetScreenWidth(), GetScreenHeight());
    lightmap_render_texture = LoadRenderTexture(GetScreenWidth(), GetScreenHeight());

    SetTextureWrap(dirt_texture, .TEXTURE_WRAP_REPEAT);
}

////////////////////////////////////////////////////////////////////////////////////////////////////
// Controls
////////////////////////////////////////////////////////////////////////////////////////////////////

ControlsState :: struct {
    select_is_pressed_once         : bool;
    select_is_held_down            : bool;
    selection_cleared              : bool;
    toggle_outpost_mode            : bool;
    toggle_dynamite_mode           : bool;
    toggle_obsidian_mode           : bool;
    toggle_wall_mode               : bool;
    toggle_remove_mode             : bool;
    add_iron                       : bool;
    select_as_place_miner_dwarf    : bool;
    select_as_place_warrior_dwarf  : bool;
    select_as_place_goblin         : bool;
    started_to_draw_path           : bool;
    drawing_path                   : bool;
    drag_camera_pressed            : bool;
    drag_camera_down               : bool;
    move_camera_up                 : bool;
    move_camera_down               : bool;
    move_camera_left               : bool;
    move_camera_right              : bool;
    panic_pause                    : bool;
    fast_forward                   : bool;
    close_outpost_menu             : bool;
    close_outpost_cannon_perimeter : bool;
}

////////////////////////////////////////////////////////////////////////////////////////////////////
// Music / sound effects
////////////////////////////////////////////////////////////////////////////////////////////////////

MUSIC_DUCK_VOLUME :: 0.33;
MUSIC_DEDUCK_MS :: 1000;

MUSIC_VINDKALDR_AMBIENT_I_MOON_SNATCHER_FILE_PATH :: "C:\\bin\\Vindkaldr - Ambient I ogg\\Vindkaldr - Ambient I - 01 Moon Snatcher.ogg";
MUSIC_VINDKALDR_AMBIENT_I_THE_FAIRY_THAT_DISAPPEARED_FILE_PATH :: "C:\\bin\\Vindkaldr - Ambient I ogg\\Vindkaldr - Ambient I - 04 The Fairy That Disappeared.ogg";

SOUND_DIGGING_FILE_PATH :: ".\\data\\digging.wav";
SOUND_SHAMAN_REVEAL_FILE_PATH :: ".\\data\\shaman_reveal.wav";
SOUND_SPIDER_QUEEN_REVEAL_FILE_PATH :: ".\\data\\spider_queen_reveal.wav";

PLAY_MUSIC :: false;

////////////////////////////////////////////////////////////////////////////////////////////////////
// Other
////////////////////////////////////////////////////////////////////////////////////////////////////

// TODO: add this as param in build or something
PAUSE_ON_PANIC :: true;

mouse_pos_when_path_creation_started : Vector2;

GameState :: struct {
    selected_dwarf_id                  : s32;
    selected_dwarf_particle_id         : s32;
    water_flow_cooldown_ms             : int;
    lava_flow_cooldown_ms              : int;
    time_remaining_ms                  : int;
    points                             : int;
    gold                               : int;
    control_mode                       : ControlMode;
    panic_pause_timer_ms               : int;
    controls_state_this_frame          : ControlsState;
    controls_state_prev_frame          : ControlsState;
    alert_banner_text                  : string;
    alert_banner_text_ms               : int;
    alert_banner_text_color            : Color;
    home_base_under_attack_cooldown_ms : int;
    camera_target_when_drag_initiated  : Vector2;
    mouse_drag_began_at_pos            : Vector2;
    camera_has_not_moved_since_camera_drag_initiated : bool;
}

Direction :: enum u8 #specified {
    NORTH      :: 0;
    SOUTH      :: 1;
    EAST       :: 2;
    WEST       :: 3;
    NORTH_EAST :: 4;
    NORTH_WEST :: 5;
    SOUTH_EAST :: 6;
    SOUTH_WEST :: 7;
    CENTER     :: 8; // essentially no direction
}

DIRECTIONS_CARDINAL :: #run array_view(enum_values_as_enum(Direction), 0, 4);
DIRECTIONS_CORNER   :: #run array_view(enum_values_as_enum(Direction), 4, enum_highest_value(Direction));
DIRECTIONS_COMPASS  :: #run array_view(enum_values_as_enum(Direction), 0, enum_highest_value(Direction));
DIRECTIONS_ALL      :: #run array_view(enum_values_as_enum(Direction), 0, enum_highest_value(Direction) + 1);

TILE_DIRECTION_DELTAS :: [2] float32.[
    .[0.0, -TILEMAP_GENERAL_WORLD_HEIGHT], // north
    .[0.0, +TILEMAP_GENERAL_WORLD_HEIGHT], // south
    .[+TILEMAP_GENERAL_WORLD_WIDTH, 0.0],  // east
    .[-TILEMAP_GENERAL_WORLD_WIDTH, 0.0],  // west
    .[+TILEMAP_GENERAL_WORLD_WIDTH, -TILEMAP_GENERAL_WORLD_HEIGHT], // north east
    .[-TILEMAP_GENERAL_WORLD_WIDTH, -TILEMAP_GENERAL_WORLD_HEIGHT], // north west
    .[+TILEMAP_GENERAL_WORLD_WIDTH, +TILEMAP_GENERAL_WORLD_HEIGHT], // south east
    .[-TILEMAP_GENERAL_WORLD_WIDTH, +TILEMAP_GENERAL_WORLD_HEIGHT], // south west
    .[0.0, 0.0], // center
];

#add_context dt_seconds          : float;
#add_context dt_seconds_raw      : float;
#add_context game_state          : GameState;
#add_context metagame            : Metagame;
#add_context camera              : Camera2D;
#add_context camera_zoom_min     : float32;
#add_context world_cols          : int;
#add_context world_rows          : int;
#add_context world_cols_mask     : int;  
#add_context world_rows_mask     : int;  
#add_context world_cols_shift    : int;  
#add_context world_cols_recip    : float;
#add_context world_rows_recip    : float;
#add_context window_start        : Vector2;
#add_context window_end          : Vector2;
#add_context mouse_pos_in_ui     : Vector2;
#add_context mouse_pos_in_world  : Vector2;
#add_context mouse_wheel_move    : float;
#add_context dwarf_miner_count   : int;
#add_context dwarf_warrior_count : int;
// TODO: is there any way to do this that isn't, fucking, this?
#add_context is_user_still_holding_select_down_from_opening_outpost_menu : bool;
#add_context enable_outpost_menu : bool;

get_tile_direction_id_deltas :: (direction: Direction) -> [2] s32 {
    if #complete direction == {
        case .NORTH;      return .[ 0, xx -context.world_cols];
        case .SOUTH;      return .[ 0, xx +context.world_cols];
        case .EAST;       return .[+1,  0];
        case .WEST;       return .[-1,  0];
        case .NORTH_EAST; return .[+1, xx -context.world_cols];
        case .NORTH_WEST; return .[-1, xx -context.world_cols];
        case .SOUTH_EAST; return .[+1, xx +context.world_cols];
        case .SOUTH_WEST; return .[-1, xx +context.world_cols];
        case .CENTER;     return .[ 0,  0];
    }
}

TileType :: enum u8 {
    UNTOUCHED_DIRT;
    TOUCHED_DIRT;
    MINED;
    CAVE; // Unrevealed cave
    IRON;
    OBSIDIAN;
    WALL;
    HOLE;
}

TileProperty :: enum_flags u16 {
    ENCASED         :: 0b0000000000000001; // 1
    HAS_DYNAMITE    :: 0b0000000000000010; // 2
    WATER_WARNING   :: 0b0000000000000100; // 4
    WATER_ALERT     :: 0b0000000000001000; // 8
    LAVA_WARNING    :: 0b0000000000010000; // 16
    LAVA_ALERT      :: 0b0000000000100000; // 32
    HAS_TREASURE    :: 0b0000000001000000; // 64
    OUTPOST_FLOOR   :: 0b0000000010000000; // 128
    HOME_BASE_FLOOR :: 0b0000000100000000; // 256
    WATER_STILL     :: 0b0000001000000000; // 512
    WATER_FLOWING   :: 0b0000010000000000; // 1024
    LAVA_STILL      :: 0b0000100000000000; // 2048
    LAVA_FLOWING    :: 0b0001000000000000; // 4096
}

TrenchDirections :: enum_flags u8 {
    NORTH      :: 0b00000001; // 1
    SOUTH      :: 0b00000010; // 2
    EAST       :: 0b00000100; // 4
    WEST       :: 0b00001000; // 8
    NORTH_EAST :: 0b00010000; // 16
    NORTH_WEST :: 0b00100000; // 32
    SOUTH_EAST :: 0b01000000; // 64
    SOUTH_WEST :: 0b10000000; // 128
}

// TODO: soa
Tile :: struct {
    id              : s32;
    pos             : Vector2;
    type            : TileType;
    health          : s16;
    properties      : TileProperty;
    animated_sprite : AnimatedSprite;
    trench_directions_sides                 : TrenchDirections;
    trench_directions_corners_mostly_crust  : TrenchDirections;
    trench_directions_corners_mostly_dirt   : TrenchDirections;
    trench_directions_corners_special_crust : TrenchDirections;
    trench_directions_dark                  : TrenchDirections;
    iron_twinkle_cooldown_ms : int;
}

CaveType :: enum u8 {
    EMPTY;
    WATER;
    LAVA;
    TREASURE;
    GOBLIN;
    SHAMAN;
    SPIDER_QUEEN;
}

Entity :: struct {
    id   : s32;
    pos  : Vector2;
    hp   : s32;
    type : Type;
}

Moveable :: struct {
    direction        : Direction;
    tile_ids_on_path : [..] s32;
}

Animated :: struct {
    animations      : [..] AnimatedSprite;
    did_anim_action : bool;
    is_facing_left  : bool;
}

LightFlicker :: struct {
    flame_flicker_sample_index: s64;
}

FLAME_FLICKER_SAMPLES :: float.[0, 0.057683, 0.382812, 1.006042, 1.367909, 1.854082, 2.077511, 2.345548, 2.45699, 2.205991, 2.069151, 1.916465, 1.660685, 1.617573, 1.651184, 1.541285, 1.393802, 1.339234, 1.115296, 0.754701, 0.408435, 0.053656, 0.025263, 0.030784, 0.078993, 0, 0.156929, 0.175225, 0.046489, 0.060402, 0.29754, 0.26555, 0.087475, 0.296601, 0.537845, 0.715679, 0.782645, 0.970256, 0.957309, 0.525424, 0.384198, 0.310991, 0.31661, 0.617006, 0.778486, 0.543852, 0.457481, 0.444076, 0.499297, 0.415225, 0, 0.37722, 0.4903, 0.626039, 0.689198, 0.791016, 0.87059, 0.735215, 0.515917, 0.125071, 0.091904, 0.255145, 0.424903, 0.546684, 0.626994, 0.605633, 0.515997, 0.453483, 0.340268, 0.193267, 0.191236, 0.022256, 0.124116, 0.239093, 0.20612, 0, 0.363064, 0.608936, 0.850385, 0.946358, 0.97146, 0.957507, 0.945304, 0.818496, 0.808197, 0.546406, 0.287446, 0.136138, 0.042618, 0.024479, 0.028194, 0.031762, 0.247487, 0.142115, 0.034327, 0.006712, 0.120788];

Outpost :: struct {
    #as using entity: Entity;
    type = Outpost;

    build_completion_percentage : float32;
    spawn_dwarf_cooldown_ms : s32;

    // PERF: props?
    is_home_base : bool;
    is_menu_enabled : bool;
    is_menu_open : bool;
    is_spawning_miners: bool;
    cannon_perimeter_particle_ids: [..] s32;
    dwarf_warrior_ids: [..] s32;
}

DwarfState :: enum {
    IDLE;
    DECIDING;
    MOVING;
    ATTACKING;
    MINING;
    FIRED_BY_CANNON;
}

DwarfType :: enum {
    MINER;
    WARRIOR;
}

DwarfAnimationMiner :: enum {
    IDLE      :: 0;
    WALK      :: 1;
    MINE_DOWN :: 2;
    MINE_SIDE :: 3;
    MINE_UP   :: 4;
    DIE       :: 5;
};

DwarfAnimationWarrior :: enum {
    IDLE        :: 0;
    WALK        :: 1;
    ATTACK_DOWN :: 2;
    ATTACK_SIDE :: 3;
    ATTACK_UP   :: 4;
    DIE         :: 5;
};

Dwarf :: struct {
    #as using entity: Entity;
    type = Dwarf;

    using move: Moveable;
    using anim: Animated;
    using flicker: LightFlicker;

    state               : DwarfState;
    attack_cooldown_ms  : s32;
    tile_id_mining      : s32;
    entity_id_attacking : s32;
    dwarf_type          : DwarfType;
    ignore_goblins_for  : int;
    is_moving_quickly   : bool;
    // Allow dwarves to be on the same tile as another dwarf right after they spawn,
    // since they could all spawn on the same tile.
    spawn_grace_period_ms : int;
    tile_id_cannon_fired_at : s32;
}

GoblinAnimation :: enum {
    IDLE :: 0;
    WALK :: 1;
    ATTACK :: 2;
    DIE  :: 3;
};

GoblinState :: enum {
    IDLE;
    DECIDING;
    MOVING;
    ATTACKING;
}

Goblin :: struct {
    #as using entity: Entity;
    type = Goblin;

    using move: Moveable;
    using anim: Animated;

    state               : GoblinState;
    attack_cooldown_ms  : s32;
    entity_id_attacking : s32;
}

ShamanAnimation :: enum {
    REVEAL      :: 0;
    IDLE        :: 1;
    ATTACK_UP   :: 2;
    ATTACK_SIDE :: 3;
    ATTACK_DOWN :: 4;
    SUMMON      :: 5;
};

ShamanState :: enum {
    REVEALING :: 0;
    IDLE      :: 1;
    ATTACKING :: 2;
    SUMMONING :: 3;
}

Shaman :: struct {
    #as using entity: Entity;
    type = Shaman;

    using move: Moveable; // TODO: remove?
    using anim: Animated;

    state              : ShamanState;
    attack_cooldown_ms : s32;
    summon_cooldown_ms : s32;
    tile_id_to_spawn_plague_on : s32;
}

SpiderQueenAnimation :: enum {
    REVEAL      :: 0;
    IDLE        :: 1;
    ATTACK_UP   :: 2;
    ATTACK_SIDE :: 3;
    ATTACK_DOWN :: 4;
    TOOT        :: 5;
};

SpiderQueenState :: enum {
    REVEALING :: 0;
    IDLE      :: 1;
    ATTACKING :: 2;
    SUMMONING :: 3;
    WEBBING   :: 4;
}

SpiderQueen :: struct {
    #as using entity: Entity;
    type = SpiderQueen;
    
    using move: Moveable;
    using anim: Animated;
    
    state              : SpiderQueenState;
    attack_cooldown_ms : s32;
    summon_cooldown_ms : s32;
    tile_id_to_spawn_plague_on : s32;
}

SpiderAnimation :: enum {
    IDLE        :: 0;
    ATTACK_UP   :: 1;
    ATTACK_SIDE :: 2;
    ATTACK_DOWN :: 3;
    WALK        :: 4;
};

SpiderState :: enum {
    IDLE      :: 0;
    DECIDING  :: 1;
    ATTACKING :: 2;
    MOVING    :: 3;
}

Spider :: struct {
    #as using entity: Entity;
    type = Spider;
    
    using move: Moveable;
    using anim: Animated;
    
    state : SpiderState;
    attack_cooldown_ms : s32;
}

// EntityKind :: 
// Looking for the definition of EntityKind? It's generated from this.
// Keep in mind that this line has to be below all subclasses of Entity.
#insert #run generate_kind_enum_from_base_struct(Entity);

Path :: struct {
    start_tile_id : s32;
    direction     : Direction;
    tile_count    : int;
}

ParticleSprite :: struct {
    texture            : Texture;
    texture_source_row : int;
    texture_source_col : int;
    tint               : Color;
}

Particle :: struct {
    id                    : s32;
    sprites               : [..] ParticleSprite;
    position              : Vector2;
    velocity              : Vector2;
    acceleration          : Vector2;
    rotation              : float; // degrees
    rotational_velocity   : float; // degrees per second
    orbital_center        : Vector2;
    orbital_period        : float; // how many seconds it should take to do a full orbit
    orbital_angle         : float; // the current angle in degrees of the orbit
    orbital_radius        : float;
    size                  : float;
    fade                  : bool;
    opacity               : float;
    auto_remove           : bool;
    time_left_ms          : int;
    time_left_max         : int;
    entity_id_to_follow   : s32;
    entity_kind_to_follow : EntityKind;
    entity_to_follow_pos_delta : Vector2;
    step_function         : #type (x: float) -> float;
    follow_mouse          : bool;
}

NOTIFICATION_RADIUS :: TILEMAP_GENERAL_WORLD_WIDTH;
ALERT_TIME_TO_LIVE_MS :: 5000;

AlertType :: enum {
    WATER;
    LAVA;
    GOBLINS;
    TREASURE;
    HOME_BASE_UNDER_ATTACK;
    OUTPOST_UNDER_ATTACK;
    SHAMAN;
    SPIDER_QUEEN;
}

Alert :: struct {
    pos          : Vector2;
    seen         : bool; // Whether the user has seen it onscreen yet
    color        : Color;
    alert_type   : AlertType;
    time_left_ms : int;
}

data_folder: string;

#add_context tiles: [..] Tile;
#add_context tile_ids_to_index: Table(s32, s64);
tile_indices_water_still   : [..] s64;
tile_indices_water_flowing : [..] s64;
tile_indices_lava_still    : [..] s64;
tile_indices_lava_flowing  : [..] s64;
tile_indices_iron_ore      : [..] s64;
tile_indices_to_draw_this_frame_iron_ore : [..] s64;

tiles_to_draw_this_frame : [..] Tile;

entity_id_counter   : s32 = 0;
control_id_counter  : s32 = 0;
particle_id_counter : s32 = 0;
sound_effect_id_counter : s32 = 0;

outposts : [..] Outpost;
outpost_id_to_index : Table(s32, s64);
outposts_to_draw_this_frame : [..] Outpost;

dwarves : [..] Dwarf;
dwarf_id_to_index : Table(s32, s64);
dwarves_to_draw_this_frame : [..] Dwarf;

goblins : [..] Goblin;
goblin_id_to_index : Table(s32, s64);
goblins_to_draw_this_frame : [..] Goblin;

shamans : [..] Shaman;
shaman_id_to_index : Table(s32, s64);
shamans_to_draw_this_frame : [..] Shaman;

spider_queens : [..] SpiderQueen;
spider_queen_id_to_index : Table(s32, s64);
spider_queens_to_draw_this_frame : [..] SpiderQueen;

spiders : [..] Spider;
spider_id_to_index : Table(s32, s64);
spiders_to_draw_this_frame : [..] Spider;

particles : [..] Particle;
particle_id_to_index : Table(s32, s64);
particles_to_draw_this_frame : [..] Particle;     

path_being_traced_1 : Path;
path_being_traced_2 : Path;

paths : [..] Path;
paths_to_draw_this_frame : [..] Path;

tile_id_to_dwarf          : Table(s32, *Dwarf);
tile_ids_to_goblins       : Table(s32, *Goblin);
tile_ids_to_outposts      : Table(s32, *Outpost);
tile_ids_to_shamans       : Table(s32, *Shaman);
tile_ids_to_spider_queens : Table(s32, *SpiderQueen);
tile_ids_to_spiders       : Table(s32, *Spider);

alerts             : [..] Alert;
alerts_to_draw_this_frame : [..] Alert;

// TODO: remember screen dimension preferences
INITIAL_SCREEN_WIDTH  :: 1600;
INITIAL_SCREEN_HEIGHT :: 900;

// TODO: keep this here?.. or?..
music_vindkaldr_ambient_i_moon_snatcher: Music;
music_vindkaldr_ambient_i_the_fairy_that_disappeared: Music;

sound_digging: Sound;
sound_shaman_reveal: Sound;
sound_spider_queen_reveal: Sound;

world_render_texture: RenderTexture2D;
lightmap_render_texture: RenderTexture2D;

Chunk :: struct {
    rect: Rectangle;
    // TODO: fixed size
    tile_indices: [..] s64;
}
// TODO: move this somewhere?
chunks : [CHUNK_COUNT] *Chunk;

main :: () {
    // SetConfigFlags(.FLAG_WINDOW_RESIZABLE | .FLAG_FULLSCREEN_MODE);
    SetConfigFlags(.FLAG_WINDOW_RESIZABLE);

    InitWindow(INITIAL_SCREEN_WIDTH, INITIAL_SCREEN_HEIGHT, "Dwarfs?! Clone");
    defer CloseWindow();

    InitAudioDevice();
    defer CloseAudioDevice();

    music_vindkaldr_ambient_i_moon_snatcher = LoadMusicStream(MUSIC_VINDKALDR_AMBIENT_I_MOON_SNATCHER_FILE_PATH);
    music_vindkaldr_ambient_i_the_fairy_that_disappeared = LoadMusicStream(MUSIC_VINDKALDR_AMBIENT_I_THE_FAIRY_THAT_DISAPPEARED_FILE_PATH);
    
    context.metagame.music_currently_playing = music_vindkaldr_ambient_i_moon_snatcher;
    #if PLAY_MUSIC PlayMusicStream(context.metagame.music_currently_playing);

    sound_digging = LoadSound(SOUND_DIGGING_FILE_PATH);
    sounds[SoundEffectType.DIGGING] = sound_digging;
    sound_effect_currently_playing_counts[SoundEffectType.DIGGING] = 0;
    sound_effect_maximums[SoundEffectType.DIGGING] = xx SoundEffectTypeMaxCurrentlyPlaying.DIGGING;

    sound_shaman_reveal = LoadSound(SOUND_SHAMAN_REVEAL_FILE_PATH);
    sounds[SoundEffectType.SHAMAN_REVEAL] = sound_shaman_reveal;
    sound_effect_currently_playing_counts[SoundEffectType.SHAMAN_REVEAL] = 0;
    sound_effect_maximums[SoundEffectType.SHAMAN_REVEAL] = xx SoundEffectTypeMaxCurrentlyPlaying.SHAMAN_REVEAL;

    sound_spider_queen_reveal = LoadSound(SOUND_SPIDER_QUEEN_REVEAL_FILE_PATH);
    sounds[SoundEffectType.SPIDER_QUEEN_REVEAL] = sound_spider_queen_reveal;
    sound_effect_currently_playing_counts[SoundEffectType.SPIDER_QUEEN_REVEAL] = 0;
    sound_effect_maximums[SoundEffectType.SPIDER_QUEEN_REVEAL] = xx SoundEffectTypeMaxCurrentlyPlaying.SPIDER_QUEEN_REVEAL;

    // HideCursor(); // TODO: render a custom one from a texture.
    SetTargetFPS(144);
    SetExitKey(.KEY_NULL);

    base_path := path_strip_filename(get_path_of_running_executable());
    data_folder = join(base_path, "data");

    init_textures();

    // Initialize font
    {
        font := GetFontDefault();
        font.baseSize = 3;
        GuiSetFont(font);
    }

    while !context.metagame.should_quit_game {
        UpdateMusicStream(context.metagame.music_currently_playing);

        if #complete context.metagame.thing_running == {
            case .MAIN_MENU;
                update_and_draw_frame_main_menu();
            case .ROUND;
                if context.metagame.initialized {
                    update_and_draw_frame_round();
                } else {
                    initialize_round();
                }
            case .TUTORIAL_CONTROLS;
        }

        context.metagame.should_quit_game = context.metagame.should_quit_game || WindowShouldClose();
    }

    UnloadRenderTexture(world_render_texture);
    UnloadRenderTexture(lightmap_render_texture);
}

// Functions



dwarf_tile_ids_to_target_set :: (dwarf: *Dwarf, tile_ids_to_target: [] s32) -> bool {
    assert(tile_ids_to_target.count > 0);

    // Check if the dwarf is even able to move to this new tile. If they can't, they're gonna
    // have to wait.
    can_move_to_proposed_tile := is_tile_id_walkable_or_mineable_for_entity(tile_ids_to_target[0], dwarf.id);
    if !can_move_to_proposed_tile {
        dwarf_transition_state(dwarf, .DECIDING);
        return false;
    }

    array_reset(*dwarf.tile_ids_on_path);
    array_copy(*dwarf.tile_ids_on_path, tile_ids_to_target);
    table_set(*tile_id_to_dwarf, tile_ids_to_target[0], dwarf);
    entity_set_direction_to_face_next_target(dwarf);
    return true;
}

dwarf_tile_set :: (dwarf: *Dwarf, tile_id: s32) -> able_to_move_there: bool {
    // Check if the dwarf is even able to move to this new tile. If they can't, they're gonna
    // have to wait.
    can_move_to_proposed_tile := is_tile_id_walkable_or_mineable_for_entity(tile_id, dwarf.id);
    if !can_move_to_proposed_tile {
        dwarf_transition_state(dwarf, .DECIDING);
        return false;
    }

    array_reset(*dwarf.tile_ids_on_path);
    array_add(*dwarf.tile_ids_on_path, tile_id);
    table_set(*tile_id_to_dwarf, tile_id, dwarf);
    entity_set_direction_to_face_next_target(dwarf);
    return true;
}

spider_queen_attack :: (spider_queen: SpiderQueen) {
    dwarves_to_damage: [..] *Dwarf;
    tile_ids_to_damage := spider_queen_get_tile_ids_to_damage(spider_queen, spider_queen.direction);
    for tile_id: tile_ids_to_damage {
        dwarf_to_damage_found, dwarf_to_damage := table_find(*tile_id_to_dwarf, tile_id);
        if dwarf_to_damage_found then array_add(*dwarves_to_damage, dwarf_to_damage);
    }

    for dwarf: dwarves_to_damage {
        // Hit check
        rng := random_get_within_range(0, 1);
        swing_connected := rng <= SPIDER_QUEEN_HIT_CHANCE;

        if swing_connected {
            // TODO: damage particles

            // TODO: generic entity damage function
            dwarf.hp -= SPIDER_QUEEN_ATTACK_DAMAGE_PER_SWING;

            if dwarf.hp <= 0 {
                entity_kill_by_id(dwarf.id, Dwarf);

                // TODO: summon spider queen summon
                // spider_queen_transition_state(spider_queen, .SUMMONING);
            }
        } else {
            particle_create_miss_text(Vector2.{ dwarf.pos.x, dwarf.pos.y + TILEMAP_GENERAL_WORLD_HEIGHT * 0.5 });
        }
    }
}

spider_queen_get_tile_ids_to_damage :: (spider_queen: SpiderQueen, direction: Direction) -> [..] s32 {
    assert_soft(direction_is_cardinal(direction), "Expected a cardinal direction, but got %", spider_queen.direction);

    spider_queen_tile_id := entity_get_canonical_tile_id(spider_queen);
    tile_ids_to_damage: [..] s32;
    tile_ids_to_damage.allocator = temp;

    if direction == {
        case .NORTH;
            tile_id_to_damage_1 := spider_queen_tile_id - cast(s32) context.world_cols;
            array_add(*tile_ids_to_damage, tile_id_to_damage_1 + 0);
            array_add(*tile_ids_to_damage, tile_id_to_damage_1 + 1);
            array_add(*tile_ids_to_damage, tile_id_to_damage_1 + 2);
            array_add(*tile_ids_to_damage, tile_id_to_damage_1 + 3);
            array_add(*tile_ids_to_damage, tile_id_to_damage_1 + 0 - cast(s32) context.world_cols);
            array_add(*tile_ids_to_damage, tile_id_to_damage_1 + 1 - cast(s32) context.world_cols);
            array_add(*tile_ids_to_damage, tile_id_to_damage_1 + 2 - cast(s32) context.world_cols);
            array_add(*tile_ids_to_damage, tile_id_to_damage_1 + 3 - cast(s32) context.world_cols);

        case .SOUTH;
            tile_id_to_damage_1 := spider_queen_tile_id + (3 * cast(s32) context.world_cols);
            array_add(*tile_ids_to_damage, tile_id_to_damage_1 + 0);
            array_add(*tile_ids_to_damage, tile_id_to_damage_1 + 1);
            array_add(*tile_ids_to_damage, tile_id_to_damage_1 + 2);
            array_add(*tile_ids_to_damage, tile_id_to_damage_1 + 3);
            array_add(*tile_ids_to_damage, tile_id_to_damage_1 + 0 + cast(s32) context.world_cols);
            array_add(*tile_ids_to_damage, tile_id_to_damage_1 + 1 + cast(s32) context.world_cols);
            array_add(*tile_ids_to_damage, tile_id_to_damage_1 + 2 + cast(s32) context.world_cols);
            array_add(*tile_ids_to_damage, tile_id_to_damage_1 + 3 + cast(s32) context.world_cols);

        case .EAST;
            tile_id_to_damage_1 := spider_queen_tile_id + 4;
            array_add(*tile_ids_to_damage, tile_id_to_damage_1 + 0);
            array_add(*tile_ids_to_damage, tile_id_to_damage_1 + 1);
            array_add(*tile_ids_to_damage, tile_id_to_damage_1 + 0 + cast(s32) context.world_cols);
            array_add(*tile_ids_to_damage, tile_id_to_damage_1 + 1 + cast(s32) context.world_cols);
            array_add(*tile_ids_to_damage, tile_id_to_damage_1 + 0 + 2 * cast(s32) context.world_cols);
            array_add(*tile_ids_to_damage, tile_id_to_damage_1 + 1 + 2 * cast(s32) context.world_cols);

        case .WEST;
            tile_id_to_damage_1 := spider_queen_tile_id - 1;
            array_add(*tile_ids_to_damage, tile_id_to_damage_1 - 0);
            array_add(*tile_ids_to_damage, tile_id_to_damage_1 - 1);
            array_add(*tile_ids_to_damage, tile_id_to_damage_1 - 0 + cast(s32) context.world_cols);
            array_add(*tile_ids_to_damage, tile_id_to_damage_1 - 1 + cast(s32) context.world_cols);
            array_add(*tile_ids_to_damage, tile_id_to_damage_1 - 0 + 2 * cast(s32) context.world_cols);
            array_add(*tile_ids_to_damage, tile_id_to_damage_1 - 1 + 2 * cast(s32) context.world_cols);
    }

    return tile_ids_to_damage;
}

get_chunk_by_tile_id :: (tile_id: s32) -> *Chunk {
    assert(tile_id > 0);
    assert(tile_id <= context.world_rows * context.world_cols);

    // Convert 1-based tile ID to zero-based index.
    tile_index := tile_id - 1;

    // Get tile coordinates in the world.
    tile_col := tile_index % context.world_cols;
    tile_row := tile_index / context.world_cols;

    // Get chunk coordinates.
    chunk_col := tile_col / CHUNK_SIZE_TILE_COUNT;
    chunk_row := tile_row / CHUNK_SIZE_TILE_COUNT;

    // Convert chunk coordinates to a 1D array index.
    chunks_per_row := (context.world_cols + CHUNK_SIZE_TILE_COUNT - 1) / CHUNK_SIZE_TILE_COUNT;
    chunk_index := chunk_row * chunks_per_row + chunk_col;

    assert(chunk_index >= 0 && chunk_index < CHUNK_COUNT);

    return chunks[chunk_index];
}

get_light_radius :: (base_radius: float, flame_flicker_sample_index: s64) -> float32 {
    return base_radius + FLAME_FLICKER_SAMPLES[flame_flicker_sample_index];
}

initialize_round :: () {
    reset_memory();

    GAME_TIME_REMAINING_MS    :: 900_000; // 15 minutes
    GAME_STARTING_GOLD_HARD   :: 0;
    GAME_STARTING_GOLD_MEDIUM :: 150;
    GAME_STARTING_GOLD_EASY   :: 250;

    if #complete context.metagame.level == {
        case .NORMAL;
            context.world_rows = WORLD_COLS_HUGE;
            context.world_cols = WORLD_ROWS_HUGE;
            context.camera_zoom_min = 0.07428;
        case .TUTORIAL_CONTROLS;
            context.world_rows = WORLD_COLS_TUTORIAL_CONTROLS;
            context.world_cols = WORLD_ROWS_TUTORIAL_CONTROLS;
            context.camera_zoom_min = 1.728;
    }

    // Set world dimension caches
    context.world_cols_mask  = context.world_cols - 1;
    context.world_rows_mask  = context.world_rows - 1;
    context.world_cols_shift = integer_log2(xx context.world_cols);
    context.world_cols_recip = 1.0 / context.world_cols;
    context.world_rows_recip = 1.0 / context.world_rows;

    // Initialize chunks
    chunks_per_row := context.world_cols / CHUNK_SIZE_TILE_COUNT;
    for * chunk: chunks {
        chunk.* = New(Chunk);
        chunk.*.rect = Rectangle.{
            xx ((it_index % chunks_per_row) * CHUNK_SIZE_F),
            xx ((it_index / chunks_per_row) * CHUNK_SIZE_F),
            CHUNK_SIZE_F,
            CHUNK_SIZE_F,
        };
    }

    // Set temp allocator for various things.
    {
        tiles_to_draw_this_frame.allocator    = temp;
        dwarves_to_draw_this_frame.allocator  = temp;
        goblins_to_draw_this_frame.allocator  = temp;
        paths_to_draw_this_frame.allocator    = temp;
        alerts_to_draw_this_frame.allocator   = temp;
        outposts_to_draw_this_frame.allocator = temp;
        tile_id_to_dwarf.allocator            = temp;
        tile_ids_to_goblins.allocator         = temp;
        tile_ids_to_outposts.allocator        = temp;
        tile_ids_to_shamans.allocator         = temp;
        tile_ids_to_spider_queens.allocator   = temp;
        tile_ids_to_spiders.allocator         = temp;

        tile_indices_to_draw_this_frame_iron_ore.allocator = temp;
    }

    // TODO: parametrize
    // TODO: reset on round reset
    random_seed(123456789);

    // TODO: Defaults to fall back on
    // TODO: Put in a config file, but keep as jai, and then parse and #insert or something?
    // Initialize controls
    controls: Controls;
    {
        controls.select.bindings[0] = ControlBinding.{ type = MouseButton, value = cast(s32) MouseButton.MOUSE_BUTTON_LEFT };

        controls.clear_selection.id   = read_then_increment(*control_id_counter);
        controls.clear_selection.name = "Clear selection";
        controls.clear_selection.control_mode = .NORMAL;
        controls.clear_selection.rebindable_by_user = true;
        controls.clear_selection.bindings[0] = ControlBinding.{ type = MouseButton, value = cast(s32) MouseButton.MOUSE_BUTTON_RIGHT };

        controls.toggle_outpost_mode.id   = read_then_increment(*control_id_counter);
        controls.toggle_outpost_mode.name = "Build outpost mode";
        // TODO: This text needs to change dynamically ("Cost: % (Next will cost %)")
        controls.toggle_outpost_mode.tooltip_text = "Outposts increase your max amount of warriors, and allow you to spawn additional miners. Must be built on a path. Cost more each time you build one.";
        controls.toggle_outpost_mode.control_mode = .ADD_OUTPOST;
        controls.toggle_outpost_mode.rebindable_by_user = true;
        controls.toggle_outpost_mode.bindings[0] = ControlBinding.{ type = KeyboardKey, value = cast(s32) KeyboardKey.KEY_B };

        controls.add_iron.id   = read_then_increment(*control_id_counter);
        controls.add_iron.name = "DEBUG: Add iron deposit";
        controls.add_iron.rebindable_by_user = false;
        controls.add_iron.bindings[0] = ControlBinding.{ type = KeyboardKey, value = cast(s32) KeyboardKey.KEY_I };

        controls.select_as_place_miner_dwarf.id   = read_then_increment(*control_id_counter);
        controls.select_as_place_miner_dwarf.name = "DEBUG: Add miner dwarf";
        controls.select_as_place_miner_dwarf.rebindable_by_user = false;
        controls.select_as_place_miner_dwarf.bindings[0] = ControlBinding.{ type = KeyboardKey, value = cast(s32) KeyboardKey.KEY_D };

        controls.select_as_place_warrior_dwarf.id   = read_then_increment(*control_id_counter);
        controls.select_as_place_warrior_dwarf.name = "DEBUG: Add warrior dwarf";
        controls.select_as_place_warrior_dwarf.rebindable_by_user = false;
        controls.select_as_place_warrior_dwarf.bindings[0] = ControlBinding.{ type = KeyboardKey, value = cast(s32) KeyboardKey.KEY_A };

        controls.toggle_dynamite_mode.id   = read_then_increment(*control_id_counter);
        controls.toggle_dynamite_mode.name = "Place dynamite mode";
        controls.toggle_dynamite_mode.tooltip_text = "Blows up a dwarf when stepped on, creating a hole. Holes stop water and lava flows permanently.";
        controls.toggle_dynamite_mode.control_mode = .ADD_DYNAMITE;
        controls.toggle_dynamite_mode.rebindable_by_user = true;
        controls.toggle_dynamite_mode.bindings[0] = ControlBinding.{ type = KeyboardKey, value = cast(s32) KeyboardKey.KEY_E };

        controls.select_as_place_goblin.id   = read_then_increment(*control_id_counter);
        controls.select_as_place_goblin.name = "DEBUG: Place goblin";
        controls.select_as_place_goblin.rebindable_by_user = false;
        controls.select_as_place_goblin.bindings[0] = ControlBinding.{ type = KeyboardKey, value = cast(s32) KeyboardKey.KEY_T };
        
        controls.toggle_obsidian_mode.id   = read_then_increment(*control_id_counter);
        controls.toggle_obsidian_mode.name = "Obsidian mode";
        controls.toggle_obsidian_mode.tooltip_text = "Turns soil into solid obsidian, making it impenetrable to almost anything.";
        controls.toggle_obsidian_mode.control_mode = .ADD_OBSIDIAN;
        controls.toggle_obsidian_mode.rebindable_by_user = true;
        controls.toggle_obsidian_mode.bindings[0] = ControlBinding.{ type = KeyboardKey, value = cast(s32) KeyboardKey.KEY_Q           };
        controls.toggle_obsidian_mode.bindings[1] = ControlBinding.{ type = KeyboardKey, value = cast(s32) KeyboardKey.KEY_LEFT_SHIFT  };
        controls.toggle_obsidian_mode.bindings[2] = ControlBinding.{ type = KeyboardKey, value = cast(s32) KeyboardKey.KEY_RIGHT_SHIFT };
        
        controls.toggle_wall_mode.id   = read_then_increment(*control_id_counter);
        controls.toggle_wall_mode.name = "Build wall mode";
        controls.toggle_wall_mode.tooltip_text = "Place a wall that permanently stops water, slows down lava, and blocks warriors and certain enemies. Miners, some enemies, and lava can destroy walls.";
        controls.toggle_wall_mode.control_mode = .ADD_WALL;
        controls.toggle_wall_mode.rebindable_by_user = true;
        controls.toggle_wall_mode.bindings[0] = ControlBinding.{ type = KeyboardKey, value = cast(s32) KeyboardKey.KEY_W };
        
        controls.drag_camera.id   = read_then_increment(*control_id_counter);
        controls.drag_camera.name = "Drag camera";
        controls.drag_camera.rebindable_by_user = true;
        controls.drag_camera.bindings[0] = ControlBinding.{ type = MouseButton, value = cast(s32) MouseButton.MOUSE_BUTTON_RIGHT  };
        controls.drag_camera.bindings[1] = ControlBinding.{ type = MouseButton, value = cast(s32) MouseButton.MOUSE_BUTTON_MIDDLE };
        
        controls.move_camera_up.id   = read_then_increment(*control_id_counter);
        controls.move_camera_up.name = "Move camera up";
        controls.move_camera_up.rebindable_by_user = true;
        controls.move_camera_up.bindings[0] = ControlBinding.{ type = KeyboardKey, value = cast(s32) KeyboardKey.KEY_UP };
        
        controls.move_camera_down.id   = read_then_increment(*control_id_counter);
        controls.move_camera_down.name = "Move camera down";
        controls.move_camera_down.rebindable_by_user = true; 
        controls.move_camera_down.bindings[0] = ControlBinding.{ type = KeyboardKey, value = cast(s32) KeyboardKey.KEY_DOWN };
        
        controls.move_camera_left.id   = read_then_increment(*control_id_counter);
        controls.move_camera_left.name = "Move camera left";
        controls.move_camera_left.rebindable_by_user = true; 
        controls.move_camera_left.bindings[0] = ControlBinding.{ type = KeyboardKey, value = cast(s32) KeyboardKey.KEY_LEFT };
        
        controls.move_camera_right.id   = read_then_increment(*control_id_counter);
        controls.move_camera_right.name = "Move camera right";
        controls.move_camera_right.rebindable_by_user = true; 
        controls.move_camera_right.bindings[0] = ControlBinding.{ type = KeyboardKey, value = cast(s32) KeyboardKey.KEY_RIGHT };
        
        controls.toggle_remove_mode.id   = read_then_increment(*control_id_counter);
        controls.toggle_remove_mode.name = "Remove mode";
        controls.toggle_remove_mode.control_mode = .REMOVE;
        controls.toggle_remove_mode.tooltip_text = "While active, you can select a created object to destroy it, like dynamite and path arrows.";
        controls.toggle_remove_mode.rebindable_by_user = true; 
        controls.toggle_remove_mode.bindings[0] = ControlBinding.{ type = KeyboardKey, value = cast(s32) KeyboardKey.KEY_R };

        controls.panic_pause.id   = read_then_increment(*control_id_counter);
        controls.panic_pause.name = "Panic pause";
        controls.panic_pause.tooltip_text = "Forces time to a halt for a short duration, but has a decently-long cooldown.";
        controls.panic_pause.rebindable_by_user = true;
        controls.panic_pause.bindings[0] = ControlBinding.{ type = KeyboardKey, value = cast(s32) KeyboardKey.KEY_SPACE };

        controls.fast_forward.id   = read_then_increment(*control_id_counter);
        controls.fast_forward.name = "Fast forward";
        controls.fast_forward.tooltip_text = "Speeds up the action, takes on resources to do, and has no cooldown.";
        controls.fast_forward.rebindable_by_user = true;
        controls.fast_forward.bindings[0] = ControlBinding.{ type = KeyboardKey, value = cast(s32) KeyboardKey.KEY_S };
    }

    // Initialize game
    context.game_state = GameState.{
        water_flow_cooldown_ms = WATER_FLOW_COOLDOWN_MS,
        lava_flow_cooldown_ms  = LAVA_FLOW_COOLDOWN_MS,
        time_remaining_ms      = GAME_TIME_REMAINING_MS,
        gold                   = GAME_STARTING_GOLD_EASY,
        control_mode           = .NORMAL,
        alert_banner_text      = "",
    };

    context.metagame.state            = .RUNNING;
    context.metagame.thing_running    = .ROUND;
    context.metagame.initialized      = true;
    context.metagame.should_quit_game = false;
    context.metagame.debug_mode       = false;
    context.metagame.pause_state      = .MENU;
    context.metagame.game_over_state  = .MENU;
    context.metagame.main_menu_screen = .ROOT;
    context.metagame.controls         = controls;
    context.metagame.music_currently_playing = music_vindkaldr_ambient_i_the_fairy_that_disappeared;
    context.metagame.deduck_music_ms  = MUSIC_DEDUCK_MS;
    #if PLAY_MUSIC StopMusicStream(context.metagame.music_currently_playing);
    #if PLAY_MUSIC PlayMusicStream(context.metagame.music_currently_playing);

    GENERATE_CAVES_ENABLED :: true;

    if #complete context.metagame.level == {
        case .NORMAL;
            // Initialize iron
            GENERATE_IRON_ENABLED :: true;
            #if GENERATE_IRON_ENABLED {
                IRON_SPAWN_CHANCE_NUMERATOR   :: 5;
                IRON_SPAWN_CHANCE_DENOMINATOR :: 1000;
                IRON_VEIN_SIZE_MIN :: 8;
                IRON_VEIN_SIZE_MAX :: 15;

                for col: 0..context.world_cols-1 {
                    for row: 0..context.world_rows-1 {
                        tile_id := (row * context.world_cols) + col + 1;

                        iron_spawn_dice_roll := cast(int) random_get_within_range(IRON_SPAWN_CHANCE_NUMERATOR, IRON_SPAWN_CHANCE_DENOMINATOR);
                        if iron_spawn_dice_roll <= IRON_SPAWN_CHANCE_NUMERATOR {
                            spawn_iron(xx tile_id);
                        }
                    }
                }
            }

            // Initialize caves
            #if GENERATE_CAVES_ENABLED {
                CAVE_PERLIN_NOISE_FREQUENCY :: 256; // How many rows / columns
                CAVE_PERLIN_NOISE_AMPLITUDE :: 2;
                CAVE_PERLIN_NOISE_OCTAVES   :: 1;
                CAVE_PERLIN_NOISE_MAX_THRESHOLD :: 0.95;

                cave_noise := perlin_noise_2d(xx context.world_cols, CAVE_PERLIN_NOISE_FREQUENCY, CAVE_PERLIN_NOISE_AMPLITUDE, CAVE_PERLIN_NOISE_OCTAVES);

                for i: 0..(context.world_cols * context.world_cols)-1 {
                    normalized := (cave_noise[i] + 1.0) / 2.0;
                    // Clamp just in case floating point math slightly overshoots
                    cave_noise[i] = clamp(normalized, 0.0, 1.0);
                }

                for col: 0..context.world_cols-1 {
                    for row: 0..context.world_rows-1 {
                        tile_id := (row * context.world_cols) + col + 1;
                        noise_index := row * context.world_cols + col;
                        tile_should_be_part_of_cave := cave_noise[noise_index] >= CAVE_PERLIN_NOISE_MAX_THRESHOLD;

                        if tile_should_be_part_of_cave {
                            set_tile_as_type(xx tile_id, .CAVE, false, false);
                        }
                    }
                }
            }

            home_base := create_outpost(
                Vector2.{
                    context.world_cols * TILEMAP_GENERAL_WORLD_WIDTH  * 0.5,
                    context.world_rows * TILEMAP_GENERAL_WORLD_HEIGHT * 0.5,
                },
                true,
            );
            
            // Initialize dwarves
            GENERATE_DWARVES_ENABLED :: true;
            #if GENERATE_DWARVES_ENABLED {
                dx, dy : float;
                neighbor_pos: Vector2;
                assert(outposts.count > 0);
                
                for 1..DWARF_MINER_START_COUNT {
                    // Initialize miner dwarves
                    dx = TILE_DIRECTION_DELTAS[xx Direction.NORTH][0];
                    dy = TILE_DIRECTION_DELTAS[xx Direction.NORTH][1];
                    neighbor_pos = Vector2.{ home_base.pos.x + dx, home_base.pos.y + dy };
                    
                    create_dwarf(neighbor_pos, .MINER);
                }
                
                for 1..DWARF_WARRIOR_START_COUNT {
                    // Initialize warrior dwarf
                    dx = TILE_DIRECTION_DELTAS[xx Direction.EAST][0];
                    dy = TILE_DIRECTION_DELTAS[xx Direction.EAST][1];
                    neighbor_pos = Vector2.{ home_base.pos.x + dx, home_base.pos.y + dy };
                    
                    create_dwarf(neighbor_pos, .WARRIOR);
                }
            }
            
            // Initialize camera
            context.camera.target = outposts[0].pos;
            
            case .TUTORIAL_CONTROLS;
            // Initialize camera
            context.camera.target = Vector2.{
                context.world_cols * TILEMAP_GENERAL_WORLD_WIDTH  * 0.5,
                context.world_rows * TILEMAP_GENERAL_WORLD_HEIGHT * 0.5,
            };
        }
        
        context.camera.offset   = Vector2.{ GetScreenWidth() * 0.5, GetScreenHeight() * 0.5 };
        context.camera.rotation = 0.0;
        context.camera.zoom     = 2.0;
    }
    
    update_and_draw_frame_main_menu :: () {
        BeginDrawing();
        defer EndDrawing();
        
    ClearBackground(BEIGE);

    if #complete context.metagame.main_menu_screen == {
        case .ROOT;
            // Button shared sizing stuff
            main_menu_button_width  := GetScreenWidth()  * 0.15;
            main_menu_button_height := GetScreenHeight() * 0.10;
            main_menu_button_margin :: 20;
            main_menu_button_gap    :: 10;

            MAIN_MENU_BUTTON_COUNT :: 4;

            get_main_button_rectangle :: (button_gap: int, button_y: float, button_width: float, button_height: float) -> Rectangle {
                return Rectangle.{
                    GetScreenWidth() * 0.5 - button_width * 0.5,
                    button_y,
                    button_width,
                    button_height
                };
            }

            main_menu_button_y := GetScreenHeight() * 0.5 - (MAIN_MENU_BUTTON_COUNT * 0.5 * main_menu_button_height) - (MAIN_MENU_BUTTON_COUNT * 0.5 - 0.5) * main_menu_button_gap;

            // Start new round button
            {
                defer main_menu_button_y += main_menu_button_height + main_menu_button_gap;

                start_new_button := get_main_button_rectangle(main_menu_button_gap, main_menu_button_y, main_menu_button_width, main_menu_button_height);

                clicked := GuiButton(start_new_button, "Start new round");

                if clicked {
                    context.metagame.thing_running = .ROUND;
                    context.metagame.initialized   = false;
                    context.metagame.level         = .NORMAL;
                }
            }

            // Tutorial button
            {
                defer main_menu_button_y += main_menu_button_height + main_menu_button_gap;

                tutorial_button := get_main_button_rectangle(main_menu_button_gap, main_menu_button_y, main_menu_button_width, main_menu_button_height);

                clicked := GuiButton(tutorial_button, "Tutorial");

                if clicked {
                    context.metagame.thing_running = .ROUND;
                    context.metagame.initialized   = false;
                    context.metagame.level         = .TUTORIAL_CONTROLS;
                }
            }

            // Settings
            {
                defer main_menu_button_y += main_menu_button_height + main_menu_button_gap;

                settings_button := get_main_button_rectangle(main_menu_button_gap, main_menu_button_y, main_menu_button_width, main_menu_button_height);

                clicked := GuiButton(settings_button, "Settings");

                if clicked {
                    // TODO
                }
            }

            // Quit to desktop button
            {
                defer main_menu_button_y += main_menu_button_height + main_menu_button_gap;

                quit_button := get_main_button_rectangle(main_menu_button_gap, main_menu_button_y, main_menu_button_width, main_menu_button_height);

                clicked := GuiButton(quit_button, "Quit");

                if clicked then context.metagame.should_quit_game = true;
            }
        case .SETTINGS;
        case .TUTORIAL;
    }
}

update_and_draw_frame_round :: () {
    // for chunk: chunks {
    //     print("chunk %: ", it_index);
    //     for chunk.tile_ids {
    //         print("%, ", it);
    //     }
    //     print("\n");
    // }

    // PERF: can this be keep_memory?
    table_reset(*tile_id_to_dwarf);
    table_reset(*tile_ids_to_goblins);
    table_reset(*tile_ids_to_outposts);
    table_reset(*tile_ids_to_shamans);
    table_reset(*tile_ids_to_spider_queens);
    table_reset(*tile_ids_to_spiders);
    reset_temporary_storage();

    DT_MULTIPLIER_FAST_FORWARD :: 5;
    context.dt_seconds_raw = GetFrameTime();
    // Cap delta time to prevent teleporting or weird bullshit
    if context.dt_seconds_raw > 0.033 {
        context.dt_seconds = 0.033;
    } else {
        context.dt_seconds = context.dt_seconds_raw;
        if context.game_state.controls_state_this_frame.fast_forward {
            context.dt_seconds *= DT_MULTIPLIER_FAST_FORWARD;
        }
    }

    context.mouse_pos_in_ui    = GetMousePosition();
    context.mouse_pos_in_world = GetScreenToWorld2D(context.mouse_pos_in_ui, context.camera);
    context.mouse_wheel_move   = GetMouseWheelMove();

    context.window_start = GetScreenToWorld2D(Vector2.{ 0, 0 }, context.camera);
    context.window_end   = GetScreenToWorld2D(Vector2.{ cast(float) GetScreenWidth(), cast(float) GetScreenHeight()}, context.camera);

    context.dwarf_miner_count   = 0;
    context.dwarf_warrior_count = 0;

    // TODO: DRY this up into a single entity function or something
    //
    // Populate caches
    {
        for * dwarf: dwarves {
            table_set(*tile_id_to_dwarf, entity_get_canonical_tile_id(dwarf), dwarf);
        }
        
        for * goblin: goblins {
            // NOTE: this used to include the tile the goblin was coming from, because that
            // is the behavior I noticed in the real game, at least when it came to the ability for other goblins to move to adjacent
            // tile (i.e. goblins couldn't move to tiles that another goblin was either moving from or to). However, I believe this is
            // causing problems with dwarf pathing. I'm going to make it only count the tiles that the goblins are moving to, like it
            // does for dwarves, and see how it goes.
            table_set(*tile_ids_to_goblins, entity_get_canonical_tile_id(goblin), goblin);
        }

        // PERF: caching this might not even be faster
        for * outpost: outposts {
            outpost_tile_ids := entity_get_tile_ids(outpost);
            for tile_id: outpost_tile_ids {
                table_set(*tile_ids_to_outposts, tile_id, outpost);
            }
        }
        
        // PERF: caching this might not even be faster
        for * shaman: shamans {
            shaman_tile_ids := entity_get_tile_ids(shaman);
            for tile_id: shaman_tile_ids {
                table_set(*tile_ids_to_shamans, tile_id, shaman);
            }
        }

        // PERF: caching this might not even be faster
        for * spider_queen: spider_queens {
            spider_queen_tile_ids := entity_get_tile_ids(spider_queen);
            for tile_id: spider_queen_tile_ids {
                table_set(*tile_ids_to_spider_queens, tile_id, spider_queen);
            }
        }
        
        // PERF: caching this might not even be faster
        for * spider: spiders {
            spider_tile_ids := entity_get_tile_ids(spider);
            for tile_id: spider_tile_ids {
                table_set(*tile_ids_to_spiders, tile_id, spider);
            }
        }
    }

    //
    // Input
    //
    input :: () {
        // TODO: codify metagame controls/
        //
        // Metagame controls
        if IsKeyPressed(.KEY_ESCAPE) {
            if #complete context.metagame.state == {
                case .RUNNING;
                    context.metagame.state = .PAUSED;
                case .PAUSED;
                    if #complete context.metagame.pause_state == {
                        case .MENU;
                            context.metagame.state = .RUNNING;
                        case .OPTIONS;
                            // TODO: do this somewhat intelligently
                            //
                            // Set any bindings currently being set to not being set
                            for *context.metagame.controls.select.bindings                        it.is_being_rebound = false;
                            for *context.metagame.controls.clear_selection.bindings               it.is_being_rebound = false;
                            for *context.metagame.controls.toggle_outpost_mode.bindings           it.is_being_rebound = false;
                            for *context.metagame.controls.add_iron.bindings                      it.is_being_rebound = false;
                            for *context.metagame.controls.select_as_place_miner_dwarf.bindings   it.is_being_rebound = false;
                            for *context.metagame.controls.select_as_place_warrior_dwarf.bindings it.is_being_rebound = false;
                            for *context.metagame.controls.toggle_dynamite_mode.bindings          it.is_being_rebound = false;
                            for *context.metagame.controls.select_as_place_goblin.bindings        it.is_being_rebound = false;
                            for *context.metagame.controls.toggle_obsidian_mode.bindings          it.is_being_rebound = false;
                            for *context.metagame.controls.toggle_wall_mode.bindings              it.is_being_rebound = false;
                            for *context.metagame.controls.drag_as_create_path.bindings           it.is_being_rebound = false;
                            for *context.metagame.controls.drag_camera.bindings                   it.is_being_rebound = false;
                            for *context.metagame.controls.move_camera_up.bindings                it.is_being_rebound = false;
                            for *context.metagame.controls.move_camera_down.bindings              it.is_being_rebound = false;
                            for *context.metagame.controls.move_camera_left.bindings              it.is_being_rebound = false;
                            for *context.metagame.controls.move_camera_right.bindings             it.is_being_rebound = false;
                            for *context.metagame.controls.toggle_remove_mode.bindings            it.is_being_rebound = false;
                            for *context.metagame.controls.panic_pause.bindings                   it.is_being_rebound = false;
                            for *context.metagame.controls.fast_forward.bindings                  it.is_being_rebound = false;

                            context.metagame.pause_state = .MENU;
                    }
                case .GAME_OVER;
                    if #complete context.metagame.game_over_state == {
                        case .MENU; // Pressing escape does nothing in the game over menu
                        case .LOOK_AROUND; context.metagame.game_over_state = .MENU;
                    }
            }
        }

        if IsKeyPressed(.KEY_G) context.metagame.debug_mode = !context.metagame.debug_mode;

        // Update previous controls state
        context.game_state.controls_state_prev_frame = context.game_state.controls_state_this_frame;

        // Update controls this frame
        update_controls_this_frame :: () {
            context.game_state.controls_state_this_frame.select_is_pressed_once        = control_is_pressed(context.metagame.controls.select);
            context.game_state.controls_state_this_frame.select_is_held_down           = control_is_down(context.metagame.controls.select);
            context.game_state.controls_state_this_frame.toggle_outpost_mode           = control_is_pressed(context.metagame.controls.toggle_outpost_mode);
            context.game_state.controls_state_this_frame.toggle_dynamite_mode          = control_is_pressed(context.metagame.controls.toggle_dynamite_mode);
            context.game_state.controls_state_this_frame.toggle_obsidian_mode          = control_is_pressed(context.metagame.controls.toggle_obsidian_mode);
            context.game_state.controls_state_this_frame.toggle_wall_mode              = control_is_pressed(context.metagame.controls.toggle_wall_mode);
            context.game_state.controls_state_this_frame.toggle_remove_mode            = control_is_pressed(context.metagame.controls.toggle_remove_mode);
            context.game_state.controls_state_this_frame.add_iron                      = control_is_pressed(context.metagame.controls.add_iron);
            context.game_state.controls_state_this_frame.select_as_place_miner_dwarf   = control_is_down(context.metagame.controls.select_as_place_miner_dwarf);
            context.game_state.controls_state_this_frame.select_as_place_warrior_dwarf = control_is_down(context.metagame.controls.select_as_place_warrior_dwarf);
            context.game_state.controls_state_this_frame.select_as_place_goblin        = control_is_down(context.metagame.controls.select_as_place_goblin);
            
            // TODO: can't move camera if outpost menu open
            context.game_state.controls_state_this_frame.drag_camera_pressed           = control_is_pressed(context.metagame.controls.drag_camera);
            context.game_state.controls_state_this_frame.drag_camera_down              = control_is_down(context.metagame.controls.drag_camera);
            
            context.game_state.controls_state_this_frame.move_camera_up                = control_is_down(context.metagame.controls.move_camera_up);
            context.game_state.controls_state_this_frame.move_camera_down              = control_is_down(context.metagame.controls.move_camera_down);
            context.game_state.controls_state_this_frame.move_camera_left              = control_is_down(context.metagame.controls.move_camera_left);
            context.game_state.controls_state_this_frame.move_camera_right             = control_is_down(context.metagame.controls.move_camera_right);
            context.game_state.controls_state_this_frame.panic_pause                   = control_is_pressed(context.metagame.controls.panic_pause);
            context.game_state.controls_state_this_frame.fast_forward                  = control_is_down(context.metagame.controls.fast_forward);

            context.game_state.controls_state_this_frame.started_to_draw_path = (
                context.game_state.controls_state_this_frame.select_is_pressed_once         &&
                !context.game_state.controls_state_this_frame.select_as_place_miner_dwarf   &&
                !context.game_state.controls_state_this_frame.select_as_place_warrior_dwarf &&
                !context.game_state.controls_state_this_frame.select_as_place_goblin        &&
                context.game_state.control_mode == .NORMAL                                  &&
                !IsKeyDown(KeyboardKey.KEY_LEFT_CONTROL) // debug control to mine blocks
            );

            context.game_state.controls_state_this_frame.drawing_path = (
                context.game_state.controls_state_this_frame.select_is_held_down &&
                (context.game_state.controls_state_prev_frame.drawing_path || context.game_state.controls_state_prev_frame.started_to_draw_path)
            );

            // Close any open outpost menu (there can only be on open at a time, fyi), if select or move camera are down,
            // or a control mode is activated
            is_control_mode_toggled := (
                context.game_state.controls_state_this_frame.toggle_outpost_mode  ||
                context.game_state.controls_state_this_frame.toggle_dynamite_mode ||
                context.game_state.controls_state_this_frame.toggle_obsidian_mode ||
                context.game_state.controls_state_this_frame.toggle_wall_mode     ||
                context.game_state.controls_state_this_frame.toggle_remove_mode
            );

            context.game_state.controls_state_this_frame.close_outpost_menu = (
                context.game_state.controls_state_this_frame.select_is_pressed_once ||
                context.game_state.controls_state_this_frame.drag_camera_down       ||
                is_control_mode_toggled
            );

            context.game_state.camera_has_not_moved_since_camera_drag_initiated = !!Vector2Equals(context.game_state.camera_target_when_drag_initiated, context.camera.target);

            context.game_state.controls_state_this_frame.close_outpost_cannon_perimeter = (
                context.game_state.controls_state_prev_frame.drag_camera_down &&
                !context.game_state.controls_state_this_frame.drag_camera_down &&
                context.game_state.camera_has_not_moved_since_camera_drag_initiated
            );

            // TODO: selection_cleared
            context.game_state.controls_state_this_frame.selection_cleared = control_is_pressed(context.metagame.controls.clear_selection);
        }
        update_controls_this_frame();

        // TODO: should this go here?
        //
        // Update control mode
        {
            if context.game_state.controls_state_this_frame.selection_cleared {
                context.game_state.control_mode = .NORMAL;
            }

            if context.game_state.controls_state_this_frame.toggle_outpost_mode {
                context.game_state.control_mode = ifx context.game_state.control_mode == .ADD_OUTPOST then .NORMAL else .ADD_OUTPOST;
            }

            if context.game_state.controls_state_this_frame.toggle_dynamite_mode {
                context.game_state.control_mode = ifx context.game_state.control_mode == .ADD_DYNAMITE then .NORMAL else .ADD_DYNAMITE;
            }
            
            if context.game_state.controls_state_this_frame.toggle_obsidian_mode {
                context.game_state.control_mode = ifx context.game_state.control_mode == .ADD_OBSIDIAN then .NORMAL else .ADD_OBSIDIAN;
            }
        
            if context.game_state.controls_state_this_frame.toggle_wall_mode {
                context.game_state.control_mode = ifx context.game_state.control_mode == .ADD_WALL then .NORMAL else .ADD_WALL;
            }

            if context.game_state.controls_state_this_frame.toggle_remove_mode {
                context.game_state.control_mode = ifx context.game_state.control_mode == .REMOVE then .NORMAL else .REMOVE;
            }
        }

        //
        // TODO: should this go here? or just, like, collecting inputs or whatever... instead of updating state?
        //

        // Clear any open menus
        hovered_tile_rect := get_tile_rect_that_pos_is_within(get_world_width(), get_world_height(), TILEMAP_GENERAL_WORLD_WIDTH, TILEMAP_GENERAL_WORLD_HEIGHT, context.mouse_pos_in_world);
        found, hovered_tile_id := find_tile_id_by_pos(get_rect_pos(hovered_tile_rect));
        if found {
            selected_an_outpost, outpost := table_find(*tile_ids_to_outposts, hovered_tile_id);

            if selected_an_outpost {
                if context.game_state.controls_state_this_frame.select_is_pressed_once && !outpost.is_menu_open {
                    // Just because the menu is open does not mean it's enabled. This is because if it is enabled immediately
                    // then if you are hovering over one of the menu buttons and release the select control, then you actually
                    // click the button even though that was not your intention.
                    outpost.is_menu_open = true;
                    context.is_user_still_holding_select_down_from_opening_outpost_menu = true;
                    assert_soft(!outpost.is_menu_enabled, "Expected menu to be disabled");
                }
            } else {
                if context.game_state.controls_state_this_frame.close_outpost_menu {
                    for *outpost: outposts {
                        outpost_menu_rect_in_ui_space := get_outpost_menu_rect_in_ui_space(outpost);
                        clicked_on_outpost_menu := CheckCollisionPointRec(context.mouse_pos_in_ui, outpost_menu_rect_in_ui_space);

                        if !clicked_on_outpost_menu && outpost.is_menu_open {
                            outpost.is_menu_open = false;
                            outpost.is_menu_enabled = false;
                            break;
                        }
                    }
                }
            }
        }

        if context.game_state.controls_state_prev_frame.select_is_held_down && !context.game_state.controls_state_this_frame.select_is_held_down {
            context.is_user_still_holding_select_down_from_opening_outpost_menu = false;
        }

        if context.game_state.controls_state_this_frame.close_outpost_cannon_perimeter {
            for *outpost: outposts close_outpost_cannon_shooting_mode(outpost);
        }
    }
    input();

    //
    // Update
    //
    update :: () {
        // Update viewport
        update_viewport :: () {
            if IsWindowResized() {
                UnloadRenderTexture(world_render_texture);
                UnloadRenderTexture(lightmap_render_texture);
            
                world_render_texture    = LoadRenderTexture(GetScreenWidth(), GetScreenHeight());
                lightmap_render_texture = LoadRenderTexture(GetScreenWidth(), GetScreenHeight());

                SetTextureFilter(world_render_texture.texture, .TEXTURE_FILTER_POINT);
            }
        }
        update_viewport();

        // Update music
        update_music :: () {
            UpdateMusicStream(context.metagame.music_currently_playing);
            if context.metagame.deduck_music_ms < MUSIC_DEDUCK_MS {
                context.metagame.deduck_music_ms += xx (context.dt_seconds * 1000);

                t : float = context.metagame.deduck_music_ms * 1000.0 / MUSIC_DEDUCK_MS;
                music_volume := lerp(MUSIC_DUCK_VOLUME, 1.0, smootherstep(t));

                SetMusicVolume(context.metagame.music_currently_playing, music_volume);
            }
        }
        update_music();

        // Sound effect sanity check
        for sound_effect_currently_playing_counts {
            assert_soft(it <= sound_effect_maximums[it_index], "Expected sound effect count for type % to be less than or equal to %, but found it to be %\n", it_index, sound_effect_maximums[it_index], it);
        }
        
        // Update sound effect pool
        for *sound_effect: sound_effects_currently_playing {
            if sound_effect.duration_remaining_ms > 0 {
                sound_effect.duration_remaining_ms -= xx (context.dt_seconds * 1000);
            } else {
                assert_soft(
                    sound_effect_currently_playing_counts[sound_effect.type] > 0,
                    "Tried to remove a sound effect count (%) from sound_effect_currently_playing_counts but found a count of %!\n",
                    sound_effect.type,
                    sound_effect_currently_playing_counts[sound_effect.type]
                );

                sound_effect_currently_playing_counts[sound_effect.type] -= 1;

                if sound_effect.duck_music {
                    context.metagame.deduck_music_ms = 0;
                }

                remove sound_effect;
            }
        }

        // Update unpausable things
        update_unpausable_things :: () {
            // Debug break tiles
            hovered_tile_rect := get_tile_rect_that_pos_is_within(get_world_width(), get_world_height(), TILEMAP_GENERAL_WORLD_WIDTH, TILEMAP_GENERAL_WORLD_HEIGHT, context.mouse_pos_in_world);
            if IsMouseButtonDown(MouseButton.MOUSE_BUTTON_LEFT) && IsKeyDown(KeyboardKey.KEY_LEFT_CONTROL) {
                tile_id := get_tile_id_by_pos(Vector2.{ hovered_tile_rect.x, hovered_tile_rect.y });
                set_tile_as_type(tile_id, .MINED, false, false);
                reveal_cave_if_necessary(tile_id, false, false);
            }

            // Update camera
            update_camera :: () {
                CAMERA_ZOOM_MULTIPLIER :: 1.2;
                CAMERA_ZOOM_MIN_DEBUG  :: 0.01;
                CAMERA_ZOOM_MAX        :: 13.0;

                camera_zoom_min := ifx context.metagame.debug_mode then CAMERA_ZOOM_MIN_DEBUG else context.camera_zoom_min;

                can_move_camera := context.metagame.debug_mode || context.metagame.state == .RUNNING || (context.metagame.state == .GAME_OVER && context.metagame.game_over_state == .LOOK_AROUND);

                if can_move_camera && context.game_state.controls_state_this_frame.move_camera_up    context.camera.target.y -= CAMERA_MOVE_SPEED_BASE;
                if can_move_camera && context.game_state.controls_state_this_frame.move_camera_down  context.camera.target.y += CAMERA_MOVE_SPEED_BASE;
                if can_move_camera && context.game_state.controls_state_this_frame.move_camera_left  context.camera.target.x -= CAMERA_MOVE_SPEED_BASE;
                if can_move_camera && context.game_state.controls_state_this_frame.move_camera_right context.camera.target.x += CAMERA_MOVE_SPEED_BASE;

                context.camera.offset = Vector2.{ GetScreenWidth() / 2.0, GetScreenHeight() / 2.0 };

                camera_move_speed := CAMERA_MOVE_SPEED_BASE / 2 * context.camera.zoom;
                if context.game_state.controls_state_this_frame.drag_camera_pressed {
                    context.game_state.mouse_drag_began_at_pos = context.mouse_pos_in_world;
                    context.game_state.camera_target_when_drag_initiated = context.camera.target;
                }

                if context.game_state.controls_state_this_frame.drag_camera_down && can_move_camera {
                    world_delta := Vector2Subtract(context.game_state.mouse_drag_began_at_pos, context.mouse_pos_in_world);
                    
                    // Apply that difference to the camera target.
                    // This effectively "pulls" the world back so the mouse stays where it began.
                    context.camera.target = Vector2Add(context.camera.target, world_delta);
                }

                // Make sure the camera zooms in towards the mouse pos
                if context.mouse_wheel_move != 0 {
                    // Grab the world space position of the mouse before the zoom
                    mouse_world_pos_before := GetScreenToWorld2D(GetMousePosition(), context.camera);

                    // Apply the zoom
                    zoom_factor := pow(CAMERA_ZOOM_MULTIPLIER, context.mouse_wheel_move);
                    context.camera.zoom *= zoom_factor;
                    context.camera.zoom  = clamp(context.camera.zoom, camera_zoom_min, CAMERA_ZOOM_MAX);

                    // Grab the world space position of the mouse AFTER the zoom
                    // (Raylib uses the new camera.zoom but the old camera.target here)
                    mouse_world_pos_after := GetScreenToWorld2D(GetMousePosition(), context.camera);

                    // Calculate the shift caused by the zoom, and move the target to cancel it out
                    zoom_delta := Vector2Subtract(mouse_world_pos_before, mouse_world_pos_after);
                    context.camera.target = Vector2Add(context.camera.target, zoom_delta);
                }
            }
            update_camera();

            // Update timers
            update_timers :: () {
                if context.game_state.panic_pause_timer_ms > 0 {
                    context.game_state.panic_pause_timer_ms -= xx (context.dt_seconds * 1000);
                }

                if context.game_state.home_base_under_attack_cooldown_ms > 0 {
                    context.game_state.home_base_under_attack_cooldown_ms -= xx (context.dt_seconds * 1000);
                }
            }
            update_timers();
        }
        update_unpausable_things();

        // Update time remaining for game
        if context.metagame.state == .RUNNING {
            context.game_state.time_remaining_ms -= xx (context.dt_seconds_raw * 1000);

            if context.game_state.time_remaining_ms <= 0 {
                context.game_state.time_remaining_ms = 0;
                context.metagame.state = .GAME_OVER;
            }
        }

        // Update things which, when paused, stop updating.
        update_pausable_things :: () {
            // Update user action
            {
                if context.game_state.controls_state_this_frame.panic_pause {
                    panic_pause_is_cooling_down := context.game_state.panic_pause_timer_ms > 0;

                    if !panic_pause_is_cooling_down {
                        context.game_state.panic_pause_timer_ms = PANIC_PAUSE_COOLDOWN_MS;
                    }
                }

                if #complete context.game_state.control_mode == {
                    case .NORMAL;
                        if context.game_state.controls_state_this_frame.select_as_place_miner_dwarf {
                            if context.game_state.controls_state_this_frame.select_is_pressed_once {
                                if context.metagame.debug_mode {
                                    tile_id := get_tile_id_by_pos(context.mouse_pos_in_world);
                                    create_dwarf(get_tile_pos_by_id(tile_id), .MINER);
                                }
                            }
                        }
                        else if context.game_state.controls_state_this_frame.select_as_place_warrior_dwarf {
                            if context.game_state.controls_state_this_frame.select_is_pressed_once {
                                if context.metagame.debug_mode {
                                    tile_id := get_tile_id_by_pos(context.mouse_pos_in_world);
                                    create_dwarf(get_tile_pos_by_id(tile_id), .WARRIOR);
                                }
                            }
                        }
                        else if context.game_state.controls_state_this_frame.select_as_place_goblin {
                            if context.game_state.controls_state_this_frame.select_is_pressed_once {
                                tile_id := get_tile_id_by_pos(context.mouse_pos_in_world);
                                create_goblin(get_tile_pos_by_id(tile_id));
                            }
                        }
                        else {
                            // When a dwarf is currently selected from last frame
                            if context.game_state.selected_dwarf_id > 0 {
                                // If select is let go this frame, deselect the dwarf.
                                if context.game_state.controls_state_prev_frame.select_is_held_down && !context.game_state.controls_state_this_frame.select_is_held_down {
                                    found, selected_dwarf_index := table_find(*dwarf_id_to_index, context.game_state.selected_dwarf_id);

                                    if found {
                                        kill_particle_by_id(context.game_state.selected_dwarf_particle_id);

                                        dwarf_transition_state(*dwarves[selected_dwarf_index], .DECIDING);
                                        dwarves[selected_dwarf_index].ignore_goblins_for = 2;

                                        context.game_state.selected_dwarf_id = 0;
                                    } else {
                                        print("WARN: could not find dwarf % that was supposedly selected. This is a no-op, and it should really only happen when a dwarf that was selected gets killed. If this is not what happened, something is probably terribly wrong.\n", context.game_state.selected_dwarf_id);
                                    }
                                }
                            } else {
                                if context.game_state.controls_state_this_frame.select_is_pressed_once {
                                    for dwarf: dwarves {
                                        if CheckCollisionPointRec(context.mouse_pos_in_world, get_world_rect_from_pos(dwarf.pos)) {
                                            context.game_state.selected_dwarf_id = dwarf.id;
                                            break;
                                        }
                                    }
                                }

                                // If we found a dwarf this frame, pin down selected dwarf.
                                if context.game_state.selected_dwarf_id > 0 && context.game_state.controls_state_this_frame.select_is_held_down {
                                    found, selected_dwarf_index := table_find(*dwarf_id_to_index, context.game_state.selected_dwarf_id);
                                    assert(found);

                                    particle := particle_create_dwarf_selected(dwarves[selected_dwarf_index].pos, dwarves[selected_dwarf_index].id);
                                    context.game_state.selected_dwarf_particle_id = particle.id;

                                    // Teleport dwarf to tile we are hovering over and keep it there
                                    tile_rect := get_tile_rect_that_pos_is_within(get_world_width(), get_world_height(), TILEMAP_GENERAL_WORLD_WIDTH, TILEMAP_GENERAL_WORLD_HEIGHT, context.mouse_pos_in_world);
                                    dwarves[selected_dwarf_index].pos = get_rect_pos(tile_rect);
                                    
                                    // Stop the dwarf from moving so you can think while dragging a path
                                    dwarf_transition_state(*dwarves[selected_dwarf_index], .IDLE);

                                    // Remove its current pathing
                                    array_reset(*(dwarves[selected_dwarf_index].tile_ids_on_path));
                                }
                            }

                            if context.game_state.controls_state_this_frame.started_to_draw_path {
                                mouse_pos_when_path_creation_started = context.mouse_pos_in_world;
                            }

                            if context.game_state.controls_state_this_frame.drawing_path {
                                // Draw out the path that is currently being traced, if it is more than 1 tile long.
                                potential_path_being_traced_1, potential_path_being_traced_2 := get_paths(mouse_pos_when_path_creation_started, context.mouse_pos_in_world);

                                if !context.metagame.debug_mode {
                                    potential_path_cost := get_path_cost(potential_path_being_traced_1) + get_path_cost(potential_path_being_traced_2);

                                    unaffordable_tile_count := cast(int) ceil((cast(float) (potential_path_cost - context.game_state.gold)) / cast(float)GOLD_COST_PATH_STEP);

                                    for 0..unaffordable_tile_count {
                                        if potential_path_being_traced_2.tile_count > 0 {
                                            potential_path_being_traced_2.tile_count -= 1;
                                        } else if potential_path_being_traced_1.tile_count > 0 {
                                            potential_path_being_traced_1.tile_count -= 1;
                                        } else {
                                            break;
                                        }
                                    }
                                }

                                if potential_path_being_traced_1.tile_count > 0 {
                                    path_being_traced_1 = potential_path_being_traced_1;
                                } else {
                                    path_being_traced_1 = Path.{};
                                }
                                if potential_path_being_traced_2.tile_count > 0 {
                                    path_being_traced_2 = potential_path_being_traced_2;
                                } else {
                                    path_being_traced_2 = Path.{};
                                }
                            }
                            // If we were drawing a path, but just let go, then create the path as a real thing.
                            else if context.game_state.controls_state_prev_frame.drawing_path {
                                // Destroy any arrows these paths might be overlapping, except for the final tile of the path
                                // we are drawing.
                                {
                                    if path_being_traced_1.start_tile_id > 0 {
                                        path_1_tile_ids := get_tile_ids_on_path(path_being_traced_1);
                                        for path_1_tile_id: path_1_tile_ids {
                                            // The last tile id of a path does not destroy path arrows
                                            if it_index == path_1_tile_ids.count-1 continue;

                                            for path: paths {
                                                if path_1_tile_id == path.start_tile_id {
                                                    array_unordered_remove_by_index(*paths, xx it_index);
                                                }
                                            }
                                        }
                                    }

                                    if path_being_traced_2.start_tile_id > 0 {
                                        path_2_tile_ids := get_tile_ids_on_path(path_being_traced_2);
                                        for path_2_tile_id: path_2_tile_ids {
                                            // The last tile id of a path does not destroy path arrows
                                            if it_index == path_2_tile_ids.count-1 continue;

                                            for path: paths {
                                                if path_2_tile_id == path.start_tile_id {
                                                    array_unordered_remove_by_index(*paths, xx it_index);
                                                }
                                            }
                                        }
                                    }
                                }

                                if path_being_traced_1.start_tile_id > 0 array_add(*paths, path_being_traced_1);
                                if path_being_traced_2.start_tile_id > 0 array_add(*paths, path_being_traced_2);

                                // Debit the gold cost and draw particle
                                {
                                    gold_cost := get_path_cost(path_being_traced_1) + get_path_cost(path_being_traced_2);

                                    if !context.metagame.debug_mode {
                                        context.game_state.gold -= gold_cost;
                                    }

                                    if gold_cost > 0 {
                                        tile_rect := get_tile_rect_that_pos_is_within(
                                            get_world_width(),
                                            get_world_height(),
                                            TILEMAP_GENERAL_WORLD_WIDTH,
                                            TILEMAP_GENERAL_WORLD_HEIGHT,
                                            context.mouse_pos_in_world
                                        );
                                        tile_pos := Vector2.{ tile_rect.x + TILEMAP_GENERAL_WORLD_WIDTH * 0.5, tile_rect.y };

                                        particle_create_gold_cost(tile_pos, -1 * gold_cost, false);
                                    }
                                }
                            }
                        }
                    case .ADD_OUTPOST;
                        if context.game_state.controls_state_this_frame.select_is_pressed_once {
                            if context.metagame.debug_mode || context.game_state.gold >= GOLD_COST_OUTPOST {
                                hovered_tile_id := get_tile_id_by_pos(context.mouse_pos_in_world);
                                is_valid_placement, _, top_left_tile_id := get_outpost_placement(hovered_tile_id);
                            
                                if is_valid_placement {
                                    // The position of the outpost shown to the player is with its entrance where their mouse is.
                                    // In other words, not the top left of the outpost, so we need to shift the position up and
                                    // to the right a bit.
                                    outpost_step_1_tile_id    := get_neighbor_tile_id_by_direction(hovered_tile_id, .NORTH_WEST);
                                    top_left_tile_id_outpost  := get_neighbor_tile_id_by_direction(outpost_step_1_tile_id, .NORTH);
                                    top_left_tile_pos_outpost := get_tile_pos_by_id(top_left_tile_id_outpost); 

                                    create_outpost(top_left_tile_pos_outpost, false);

                                    // Debit the gold cost.
                                    if !context.metagame.debug_mode context.game_state.gold -= GOLD_COST_OUTPOST;
                                    particle_create_gold_cost(top_left_tile_pos_outpost, -1 * GOLD_COST_OUTPOST, false);
 
                                    // Reset control mode.
                                    context.game_state.control_mode = .NORMAL;
                                }
                            }
                        }
                    case .ADD_DYNAMITE;
                        if context.game_state.controls_state_this_frame.select_is_pressed_once {
                            if context.metagame.debug_mode || context.game_state.gold >= GOLD_COST_DYNAMITE {
                                // Try to add dynamite to the selected tile
                                tile_id         := get_tile_id_by_pos(context.mouse_pos_in_world);
                                tile_is_mined   := is_tile_fully_mined(tile_id);
                                tile_is_encased := is_tile_encased(tile_id);

                                if tile_is_mined && !tile_is_encased {
                                    // Place down the dynamite.
                                    set_tile_property(tile_id, .HAS_DYNAMITE);

                                    // Debit the gold cost.
                                    if !context.metagame.debug_mode context.game_state.gold -= GOLD_COST_DYNAMITE;
                                    particle_create_gold_cost(context.mouse_pos_in_world, -1 * GOLD_COST_DYNAMITE, false);

                                    // Reset control mode.
                                    context.game_state.control_mode = .NORMAL;
                                }
                            }
                        }
                    case .ADD_OBSIDIAN;
                        if context.game_state.controls_state_this_frame.select_is_held_down {
                            if context.metagame.debug_mode || context.game_state.gold >= GOLD_COST_OBSIDIAN {
                                // Try to turn the selected tile into obsidian
                                tile_id := get_tile_id_by_pos(context.mouse_pos_in_world);

                                tile_is_iron            := is_tile_iron(tile_id);
                                tile_is_mined           := is_tile_fully_mined(tile_id);
                                tile_is_mineable        := tile_is_iron || !tile_is_mined;

                                tile_is_unrevealed_cave := is_tile_cave(tile_id);
                                tile_is_water_still     := is_tile_water_still(tile_id);
                                tile_is_water_flowing   := is_tile_water_flowing(tile_id);
                                tile_is_lava_still      := is_tile_lava_still(tile_id);
                                tile_is_lava_flowing    := is_tile_lava_flowing(tile_id);
                                tile_is_empty           := tile_is_unrevealed_cave || tile_is_water_still || tile_is_water_flowing || tile_is_lava_still || tile_is_lava_flowing;

                                tile_is_obsidian        := is_tile_obsidian(tile_id);
                                tile_is_wall            := is_tile_wall(tile_id);
                                tile_is_placed_object   := tile_is_obsidian || tile_is_wall;

                                tile_is_encased         := is_tile_encased(tile_id);

                                if tile_is_mineable && !tile_is_empty && !tile_is_placed_object && !tile_is_encased {
                                    // Place down the obsidian.
                                    set_tile_as_type(tile_id, .OBSIDIAN, false, false);

                                    remove_warning_marker_on_tile_id :: (tile_id: s32) {
                                        tile := get_tile_by_id(tile_id);
                                        if tile == null return;

                                        unset_tile_property(tile, .WATER_WARNING);
                                        unset_tile_property(tile, .LAVA_WARNING);
                                    }

                                    remove_alert_marker_on_tile_id :: (tile_id: s32) {
                                        tile := get_tile_by_id(tile_id);
                                        if tile == null return;

                                        unset_tile_property(tile, .WATER_ALERT);
                                        unset_tile_property(tile, .LAVA_ALERT);
                                    }

                                    remove_warning_and_alert_markers_that_are_no_longer_valid :: (tile_id: s32) {
                                        // The tile that the obsidian / hole was placed on definitely doesn't need to count
                                        // as a warning or alert anymore;
                                        remove_warning_marker_on_tile_id(tile_id);
                                        remove_alert_marker_on_tile_id(tile_id);

                                        // Update warnings in the surrounding area
                                        for direction_level_1: DIRECTIONS_CARDINAL {
                                            neighbor_tile_id_level_1 := get_neighbor_tile_id_by_direction(tile_id, direction_level_1);

                                            found_alert_cardinal_neighbor := false;

                                            for direction_level_2: DIRECTIONS_CARDINAL {
                                                neighbor_tile_id_level_2 := get_neighbor_tile_id_by_direction(neighbor_tile_id_level_1, direction_level_2);

                                                is_alert_lava  := is_tile_alert_lava(neighbor_tile_id_level_2);
                                                is_alert_water := is_tile_alert_water(neighbor_tile_id_level_2);
                                                
                                                if is_alert_lava || is_alert_water {
                                                    found_alert_cardinal_neighbor = true;
                                                    break;
                                                }
                                            }

                                            if !found_alert_cardinal_neighbor then remove_warning_marker_on_tile_id(neighbor_tile_id_level_1);
                                        }
                                    }

                                    remove_warning_and_alert_markers_that_are_no_longer_valid(tile_id);

                                    // Encase any lava or water if we've made a full loop.
                                    handle_encasement(tile_id);

                                    // Debit the gold cost.
                                    if !context.metagame.debug_mode then context.game_state.gold -= GOLD_COST_OBSIDIAN;
                                    particle_create_gold_cost(context.mouse_pos_in_world, -1 * GOLD_COST_OBSIDIAN, false);
                                }
                            }
                        }
                    case .ADD_WALL;
                        if context.game_state.controls_state_this_frame.select_is_held_down {
                            if context.metagame.debug_mode || context.game_state.gold >= GOLD_COST_WALL {
                                // Try to turn the selected tile into a wall
                                tile_id := get_tile_id_by_pos(context.mouse_pos_in_world);
                                tile_is_fully_mined := is_tile_fully_mined(tile_id);
                                entities_on_tile := get_entities_on_tile(tile_id, false);

                                can_place_wall_on_desired_tile := (
                                    tile_is_fully_mined     &&
                                    entities_on_tile.count == 0
                                );

                                if tile_is_fully_mined && can_place_wall_on_desired_tile { 
                                    // Place down the wall.
                                    set_tile_as_type(tile_id, .WALL, false, false);

                                    // Debit the gold cost.
                                    if !context.metagame.debug_mode context.game_state.gold -= GOLD_COST_WALL;
                                    particle_create_gold_cost(context.mouse_pos_in_world, -1 * GOLD_COST_WALL, false);
                                }
                            }
                        }
                    case .REMOVE;
                        if context.game_state.controls_state_this_frame.select_is_held_down {
                            tile_id := get_tile_id_by_pos(context.mouse_pos_in_world);

                            for path: paths {
                                if tile_id == path.start_tile_id {
                                    array_unordered_remove_by_index(*paths, it_index);
                                }
                            }
                        }
                }
            }

            // Update things which, during a panic pause, stop updating.
            update_panic_pausable_things :: () {
                // Update dwarves
                update_dwarves :: () {
                    // PERF: just go backwards over array and do unordered removal
                    dwarf_ids_to_kill_this_frame : [..] s32;

                    for *dwarf, dwarf_index: dwarves {
                        dwarf.flame_flicker_sample_index += 1;
                        dwarf.flame_flicker_sample_index %= FLAME_FLICKER_SAMPLES.count;

                        is_dwarf_done_updating := false;

                        dwarf_center  := get_rect_center(get_world_rect_from_pos(dwarf.pos));
                        dwarf_tile_id := get_tile_id_by_pos(dwarf_center);
                        dwarf_tile    := get_tile_by_id(dwarf_tile_id);

                        // Kill dwarf if touching liquid
                        // if is_tile_liquid(dwarf_tile) {
                        //     array_add(*dwarf_ids_to_kill_this_frame, dwarf.id);
                        //     is_dwarf_done_updating = true;
                        // }
                        // NOTE: It's possible that we need to add the dwarf to the ids to kill this frame, not just
                        // kill them outright like entity_kill_if_touching liquid does. If shit is weird, check this
                        // out.
                        if entity_kill_if_touching_liquid(dwarf_index, dwarf_tile, Dwarf) continue;

                        entity_direction_update(dwarf);

                        if dwarf.spawn_grace_period_ms > 0 then dwarf.spawn_grace_period_ms -= xx (context.dt_seconds * 1000);

                        if #complete dwarf.state == {
                            // You've just landed on a tile, now figure out what to do next
                            case .DECIDING;
                                is_dwarf_done_deciding := false;

                                // By default, we're going to expect that this dwarf decides what to do this frame
                                // (i.e. moves out of the deciding state). However, there are some cases where a dwarf
                                // can remain in the deciding state - like if he is somehow completely unable to move.
                                dwarf_can_remain_undecided := false;

                                // If you've touched treasure, pick it up
                                if dwarf.dwarf_type == .MINER && is_tile_treasure(dwarf_tile_id) {
                                    // Credit the gold.
                                    context.game_state.gold += GOLD_FROM_TREASURE;
                                    particle_create_gold_cost(dwarf_center, GOLD_FROM_TREASURE, true);

                                    // Remove the treasure
                                    tile := get_tile_by_id(dwarf_tile_id);
                                    assert(tile != null);
                                    unset_tile_property(tile, .HAS_TREASURE);

                                    // Look for more treasure
                                    found, _, tile_ids_to_new_treasure := detect_tile_within_radius(dwarf_tile_id, 10, is_tile_treasure, true, dwarf.id);
                                    if found {
                                        entity_set_direction_to_face_next_target(dwarf);
                                        dwarf_tile_ids_to_target_set(dwarf, tile_ids_to_new_treasure);

                                        dwarf_transition_state(dwarf, .DECIDING);
                                    }
                                }

                                // If you've landed on dynamite, blow yourself up
                                if is_tile_dynamite(dwarf_tile_id) {
                                    // Mark this dwarf for death
                                    array_add(*dwarf_ids_to_kill_this_frame, dwarf.id);

                                    // Mark the dynamite as to be destroyed
                                    tile := get_tile_by_id(dwarf_tile_id);
                                    assert(tile != null);
                                    unset_tile_property(tile, .HAS_DYNAMITE);

                                    // Create a hole
                                    set_tile_as_type(dwarf_tile_id, .HOLE, false, false);
                                    handle_encasement(dwarf_tile_id);

                                    // TODO: animation, I guess?

                                    is_dwarf_done_deciding = true;
                                    dwarf_can_remain_undecided = true;
                                }

                                // Regardless of the type of dwarf, if there's an enemy right on your ass, defend yourself unless you're
                                // under strict orders to stand down.
                                if !is_dwarf_done_deciding {
                                    if dwarf.ignore_goblins_for == 0 {
                                        // TODO: how can I dry this up?
                                        detected_goblin, goblin, direction_of_goblin := detect_neighbor_cardinal(dwarf_tile_id, Goblin);
                                        detected_shaman, shaman, direction_of_shaman := detect_neighbor_cardinal(dwarf_tile_id, Shaman);
                                        detected_spider_queen, spider_queen, direction_of_spider_queen := detect_neighbor_cardinal(dwarf_tile_id, SpiderQueen);
                                        detected_spider, spider, direction_of_spider := detect_neighbor_cardinal(dwarf_tile_id, Spider);
                                        detected := detected_goblin || detected_shaman || detected_spider_queen || detected_spider;
                                        
                                        if detected {
                                            if detected_goblin {
                                                print("detected goblin!\n");
                                                dwarf.entity_id_attacking = goblin.id;
                                                dwarf.direction = direction_of_goblin;
                                            }
                                            else if detected_shaman {
                                                dwarf.entity_id_attacking = shaman.id;
                                                dwarf.direction = direction_of_shaman;
                                            }
                                            else if detected_spider_queen {
                                                dwarf.entity_id_attacking = spider_queen.id;
                                                dwarf.direction = direction_of_spider_queen;
                                            }
                                            else if detected_spider {
                                                dwarf.entity_id_attacking = spider.id;
                                                dwarf.direction = direction_of_spider;
                                            }
                                            else {
                                                assert_soft(false, "Dwarf % thought it detected an enemy entity, but actually didn't?", dwarf.id);
                                            }

                                            particle_create_dwarf_aggro(dwarf.pos, dwarf.id);
                                            dwarf_transition_state(dwarf, .ATTACKING);
                                            is_dwarf_done_deciding = true;
                                        }
                                    } else {
                                        dwarf.ignore_goblins_for -= 1;
                                    }
                                }

                                // TODO: faster mine speed while on path
                                //
                                // Check if the dwarf is on a path arrow. If he is, then his new mission is to follow it.
                                if !is_dwarf_done_deciding {
                                    for path: paths {
                                        if dwarf_tile_id == path.start_tile_id {
                                            tile_ids_on_path := get_tile_ids_on_path(path);
                                            assert_soft(tile_ids_on_path.count > 0, "Dwarf % was trying to follow arrow but it went nowhere?\n", dwarf.id);

                                            // Don't include the start tile, because then we softlock.
                                            tile_ids_on_path.data  += 1;
                                            tile_ids_on_path.count -= 1;

                                            ok := dwarf_tile_ids_to_target_set(dwarf, tile_ids_on_path);
                                            if ok {
                                                dwarf.is_moving_quickly = true;
                                                is_dwarf_done_deciding = true;
                                                dwarf_can_remain_undecided = false;
                                            }

                                            break;
                                        }
                                    }
                                }

                                // Dwarf warrior decisions
                                if !is_dwarf_done_deciding {
                                    // PERF: is this too expensive to do every frame?
                                    //
                                    // If the dwarf is a warrior, actively seek out enemies
                                    if dwarf.dwarf_type == .WARRIOR {
                                        nearby_goblin_status := deal_with_nearby_enemies(dwarf);

                                        if nearby_goblin_status == .NEARBY_ENEMY_NOT_FOUND {
                                            is_dwarf_on_patrol := dwarf_warrior_patrol(dwarf);
                                            is_dwarf_done_deciding = is_dwarf_on_patrol;
                                        }
                                    }
                                }

                                if !is_dwarf_done_deciding {
                                    // If the dwarf has no targets, give him a new one
                                    if dwarf.tile_ids_on_path.count == 0 {
                                        dwarf.is_moving_quickly = false;

                                        result := try_to_set_dwarf_random_new_target(dwarf, false);

                                        // If there are no directions for this dwarf to go this frame,
                                        // just do nothing and then check again the next frame.
                                        if result == .NO_DIRECTION_FOUND {
                                            dwarf_can_remain_undecided = true;
                                            is_dwarf_done_deciding     = true;
                                        }
                                    }
                                }

                                if dwarf.tile_ids_on_path.count > 0 {
                                    tile_id_next_in_dwarfs_path := dwarf.tile_ids_on_path[0];

                                    // Set dwarf to face the direction of the new target
                                    if is_tile_id_neighbor_of_tile_id_cardinal(tile_id_next_in_dwarfs_path, dwarf_tile_id) {
                                        dwarf.direction = get_direction_of_cardinal_neighbor(dwarf_tile_id, tile_id_next_in_dwarfs_path);
                                    }

                                    // If it's walkable, proceed
                                    if is_tile_id_walkable_for_entity(tile_id_next_in_dwarfs_path, dwarf.id) {
                                        dwarf_transition_state(dwarf, .MOVING);
                                    }
                                    // If it's unmined, then they'll have to mine it
                                    else if is_tile_mineable(tile_id_next_in_dwarfs_path) {
                                        dwarf_transition_state(dwarf, .MINING);
                                        dwarf.tile_id_mining = tile_id_next_in_dwarfs_path;

                                        // Set up the world state to accomodate the fact that the dwarf is about to mine this tile.
                                        // Plus, do some sanity checks to make sure that everything looks good.
                                        {
                                            // Add the tile the dwarf is about to mine to the global table of actively mined tiles and,
                                            // in doing so, set its health.
                                            new_health: s32;
                                            if      is_tile_dirt(tile_id_next_in_dwarfs_path) new_health = xx DIRT_HEALTH;
                                            else if is_tile_iron(tile_id_next_in_dwarfs_path) new_health = xx IRON_HEALTH;
                                            else if is_tile_wall(tile_id_next_in_dwarfs_path) new_health = xx WALL_HEALTH;
                                            else if (
                                                is_tile_water_still(dwarf.tile_id_mining) ||
                                                is_tile_water_flowing(dwarf.tile_id_mining) ||
                                                is_tile_lava_still(dwarf.tile_id_mining) ||
                                                is_tile_lava_flowing(dwarf.tile_id_mining)
                                            ) {
                                                // If you try to mine liquid, you're fucking banned
                                                array_add(*dwarf_ids_to_kill_this_frame, dwarf.id);
                                                is_dwarf_done_deciding = true;
                                            }
                                            else {
                                                print_vars(get_tile_by_id(tile_id_next_in_dwarfs_path));
                                                assert_soft(false, "Dwarf % tryna mine some weird ass shit (tile id %)", dwarf.id, tile_id_next_in_dwarfs_path);
                                            }

                                            tile := get_tile_by_id(tile_id_next_in_dwarfs_path);
                                            if tile then tile.health = xx new_health;
                                        }
                                    }
                                    // If it's unwalkable and unmineable, they're going to have to wait. This can happen if they're
                                    // trying to move to a tile that a dwarf is already occupying.
                                    else {
                                        dwarf_can_remain_undecided = true;
                                        dwarf.is_moving_quickly    = false;
                                    }
                                }

                                assert_soft(dwarf.state != .DECIDING || dwarf_can_remain_undecided, "Dwarf % got to end of DECIDING state without making a decision", dwarf.id);

                            case .MOVING;
                                assert_soft(dwarf.tile_ids_on_path.count > 0, "Dwarf % wanted to move, but has nowhere to go", dwarf.id);

                                target_tile_id  := dwarf.tile_ids_on_path[0];
                                target_tile_pos := get_tile_pos_by_id(target_tile_id);

                                if dwarf.spawn_grace_period_ms <= 0 && !is_tile_id_walkable_for_entity(target_tile_id, dwarf.id) {
                                    assert_soft(false, "Dwarf % is trying to move into the invalid tile %\n", dwarf.id, target_tile_id);
                                }

                                // Calculate the squared distance (use squared distances so we can avoid a sqrtf).
                                dx := target_tile_pos.x - dwarf.pos.x;
                                dy := target_tile_pos.y - dwarf.pos.y;
                                distance_squared := (dx * dx) + (dy * dy);

                                // Calculate the squared step size
                                speed := ifx dwarf.is_moving_quickly then DWARF_MOVE_SPEED_FAST else DWARF_MOVE_SPEED;
                                step_size := speed * context.dt_seconds;
                                step_size_squared := step_size * step_size;

                                dwarf_pretty_much_reached_target := distance_squared <= step_size_squared;

                                if dwarf_pretty_much_reached_target {
                                    // Teleport dwarf to the target tile to remove any floating point weirdness.
                                    dwarf.pos = target_tile_pos;

                                    // Remove the target from the tile ids on path
                                    array_ordered_remove_by_index(*(dwarf.tile_ids_on_path), 0);

                                    // Figure out what to do next
                                    dwarf_transition_state(dwarf, .DECIDING);
                                } else {
                                    move_one_step_towards_its_next_target_cardinal(dwarf, speed);
                                    // Remain in the .MOVING state, since we didn't reach the target yet
                                }

                            case .MINING;
                                assert_soft(dwarf.tile_id_mining > 0, "Dwarf % tryna mine but he got no gotdamn tile to mine!!!!!!!", dwarf.id);

                                tile_to_mine := get_tile_by_id(dwarf.tile_id_mining);
                                if tile_to_mine == null {
                                    set_tile_as_type(dwarf.tile_id_mining, .TOUCHED_DIRT, false, false);
                                    tile_to_mine = get_tile_by_id(dwarf.tile_id_mining);
                                }

                                // It's possible for the tile the dwarf is mining to suddenly be changed, like into obsidian.
                                // In this case, the dwarf should abandon the idea of mining its current tile.
                                if tile_to_mine.health <= 0 || !is_tile_mineable(dwarf.tile_id_mining) {
                                    array_reset(*(dwarf.tile_ids_on_path));
                                    dwarf_transition_state(dwarf, .DECIDING);
                                } else {
                                    if did_dwarf_do_action_this_animation_frame(dwarf) {
                                        dwarf.did_anim_action = true;

                                        // create some particles
                                        direction_to_spawn_particles : Direction;
                                        if dwarf.tile_id_mining == dwarf_tile_id - context.world_cols {
                                            direction_to_spawn_particles = .NORTH;
                                        } else if dwarf.tile_id_mining == dwarf_tile_id + context.world_cols {
                                            direction_to_spawn_particles = .SOUTH;
                                        } else if dwarf.tile_id_mining == dwarf_tile_id + 1 {
                                            direction_to_spawn_particles = .EAST;
                                        } else if dwarf.tile_id_mining == dwarf_tile_id - 1 {
                                            direction_to_spawn_particles = .WEST;
                                        }

                                        particle_create_mine_chip(dwarf_center, 5, direction_to_spawn_particles);

                                        try_to_play_sound(SoundEffectType.DIGGING, false);

                                        // Decrease the tile health by the dwarf mining damage
                                        new_health := tile_to_mine.health - dwarf_get_dig_damage(dwarf);

                                        if new_health <= 0 {
                                            just_mined_iron := is_tile_iron(dwarf.tile_id_mining);
                                            
                                            should_get_gold_from_mining_tile   := dwarf.dwarf_type == .MINER;
                                            should_get_points_from_mining_tile := dwarf.dwarf_type == .MINER;
                                            set_tile_as_type(dwarf.tile_id_mining, .MINED, should_get_points_from_mining_tile, should_get_gold_from_mining_tile);

                                            // If we just cracked into a cave, we'll need to reveal the cave and do anything
                                            // that cave type needs (e.g. spawn water, lava, monsters, etc.).
                                            revealed_cave, cave_type := reveal_cave_if_necessary(dwarf.tile_id_mining, true, false);

                                            // Dwarf miners have some follow up tasks they have to do in certain scenarios, like finding
                                            // the next tile in an iron deposit or finding and picking up all of the treasure in a treasure
                                            // cave.
                                            if dwarf.dwarf_type == .MINER {
                                                if just_mined_iron {
                                                    found_next_iron_in_deposit, _, tile_ids_to_next_iron_tile :=
                                                        detect_tile_within_radius(dwarf_tile_id, 3, is_tile_iron, false, dwarf.id);
                                                    if found_next_iron_in_deposit {
                                                        dwarf_tile_ids_to_target_set(dwarf, tile_ids_to_next_iron_tile);
                                                    }
                                                }

                                                if revealed_cave && cave_type == .TREASURE {
                                                    found, _, tile_ids_to_next_treasure_tile := detect_tile_within_radius(dwarf.tile_id_mining, 10, is_tile_treasure, true, dwarf.id);
                                                    if found {
                                                        // Teleport dwarf to the center of the tile he's standing on before changing his pathing.
                                                        // Without doing this, the dwarf can end up being misaligned.
                                                        dwarf.pos = dwarf_tile.pos;

                                                        dwarf_tile_ids_to_target_set(dwarf, tile_ids_to_next_treasure_tile);
                                                    }
                                                }
                                            }

                                            dwarf_transition_state(dwarf, .DECIDING);
                                        }

                                        tile_to_mine.health = xx new_health;
                                    }
                                }

                            case .ATTACKING;
                                // TODO: dry this up
                                //
                                // Make sure the entity is still alive, it's possible that other dwarves have killed it this frame.
                                goblin_found, goblin_index := table_find(*goblin_id_to_index, dwarf.entity_id_attacking);
                                shaman_found, shaman_index := table_find(*shaman_id_to_index, dwarf.entity_id_attacking);
                                spider_queen_found, spider_queen_index := table_find(*spider_queen_id_to_index, dwarf.entity_id_attacking);
                                spider_found, spider_index := table_find(*spider_id_to_index, dwarf.entity_id_attacking);
                                found := goblin_found || shaman_found || spider_queen_found || spider_found;

                                if found {
                                    // TODO: extract this
                                    entity : *Entity;
                                    if goblin_found then entity = cast(*Entity) *(goblins[goblin_index]);
                                    else if shaman_found then entity = cast(*Entity) *(shamans[shaman_index]);
                                    else if spider_queen_found then entity = cast(*Entity) *(spider_queens[spider_queen_index]);
                                    else if spider_found then entity = cast(*Entity) *(spiders[spider_index]);
                                    else assert_soft(false, "Dwarf % thought it detected an enemy, but actually didn't?", dwarf.id);

                                    entity_canonical_tile_id := entity_get_canonical_tile_id(entity);
                                    entity_tile_ids := entity_get_tile_ids(entity);

                                    if is_entity_cardinal_neighbor_of_other_entity(dwarf, entity) {
                                        assert_soft(dwarf.entity_id_attacking == entity.id, "Dwarf % thinks he's attacking entity % but really found entity %", dwarf.id, dwarf.entity_id_attacking, entity.id);

                                        if did_dwarf_do_action_this_animation_frame(dwarf) {
                                            dwarf.did_anim_action = true;

                                            // Hit check
                                            rng := random_get_within_range(0, 1);
                                            swing_connected := rng <= dwarf_get_hit_chance(dwarf);

                                            if swing_connected {
                                                damage := dwarf_get_attack_damage(dwarf);
                                                entity_center := Vector2.{
                                                    entity.pos.x + TILEMAP_GENERAL_WORLD_WIDTH  * 0.5,
                                                    entity.pos.y + TILEMAP_GENERAL_WORLD_HEIGHT * 0.5,
                                                };
                                                particle_create_damage(entity_center, damage, dwarf.direction);

                                                entity.hp -= damage;

                                                if entity.hp <= 0 {
                                                    // TODO: probably some nice way of collapsing this
                                                    if      goblin_found       then entity_kill_by_id(entity.id, Goblin);
                                                    else if shaman_found       then entity_kill_by_id(entity.id, Shaman);
                                                    else if spider_queen_found then entity_kill_by_id(entity.id, SpiderQueen);
                                                    else if spider_found       then entity_kill_by_id(entity.id, Spider);
                                                    dwarf_transition_state(dwarf, .DECIDING);
                                                }
                                            } else {
                                                particle_create_miss_text(Vector2.{ entity.pos.x, entity.pos.y + TILEMAP_GENERAL_WORLD_HEIGHT * 0.5 });
                                            }
                                        }
                                    } else {
                                        dwarf_transition_state(dwarf, .DECIDING);
                                    }
                                } else {
                                    dwarf_transition_state(dwarf, .DECIDING);
                                }
                            case .FIRED_BY_CANNON;
                                assert_soft(dwarf.dwarf_type == .WARRIOR, "Expected on dwarf warriors to ever be fired by a cannon, but dwarf % is a % and is in the FIRED_BY_CANNON state", dwarf.id, dwarf.dwarf_type);
                                assert_soft(dwarf.tile_id_cannon_fired_at > 0, "Dwarf % was fired by cannon but has no tile id marked as being shot at", dwarf.id);

                                // TODO: keep track of active animation so we don't have to search for it like this
                                //
                                // Make them rotate while in the air
                                for *anim: dwarf.animations {
                                    if anim.active then anim.rotation += 10;
                                }

                                target_tile_id  := dwarf.tile_id_cannon_fired_at;
                                target_tile_pos := get_tile_pos_by_id(target_tile_id);

                                dx := target_tile_pos.x - dwarf.pos.x;
                                dy := target_tile_pos.y - dwarf.pos.y;
                                distance_squared := (dx * dx) + (dy * dy);

                                speed := DWARF_FIRED_BY_CANNON_SPEED;
                                step_size := speed * context.dt_seconds;
                                step_size_squared := step_size * step_size;

                                dwarf_pretty_much_reached_target := distance_squared <= step_size_squared;

                                if dwarf_pretty_much_reached_target {
                                    // Teleport dwarf to the target tile to remove any floating point weirdness.
                                    dwarf.pos = target_tile_pos;

                                    // Remove the tile id fired at
                                    dwarf.tile_id_cannon_fired_at = 0;

                                    // Figure out what to do next
                                    dwarf_transition_state(dwarf, .DECIDING);
                                } else {
                                    dist := sqrt(distance_squared);
                                    dwarf.pos.x += (dx / dist) * step_size;
                                    dwarf.pos.y += (dy / dist) * step_size;
                                }

                            case .IDLE;
                        }

                        // TODO: maintain active animation index so we don't need to search for it
                        //
                        // Update animations
                        for *anim: dwarf.animations {
                            if !anim.active continue;

                            reset_anim := sprite_update(anim, context.dt_seconds);
                            if reset_anim then dwarf.did_anim_action = false;
                        }
                    }

                    for dwarf_ids_to_kill_this_frame entity_kill_by_id(it, Dwarf);
                }
                update_dwarves();

                // Update goblins
                update_goblins :: () {
                    goblin_index := goblins.count - 1;
                    while goblin_index >= 0 {
                        defer goblin_index -= 1;
                        goblin := *(goblins[goblin_index]);

                        goblin_tile_id := entity_get_canonical_tile_id(goblin);
                        goblin_tile    := get_tile_by_id(goblin_tile_id);

                        if entity_kill_if_touching_liquid(goblin_index, goblin_tile, Goblin) continue;

                        entity_direction_update(goblin);
                        
                        if #complete goblin.state == {
                            case .DECIDING;
                                is_goblin_done_deciding := false;
                                goblin_can_remain_undecided := false;

                                assert_soft(xx Vector2Equals(goblin.pos, goblin_tile.pos), "Goblin % was not precisely on its tile while deciding what to do next.", goblin.id);

                                // If there are any cardinal neighbor dwarves, turn and attack them.
                                if !is_goblin_done_deciding {
                                    detected, dwarf, direction_of_dwarf := find_cardinal_neighbor_entity(goblin_tile_id, Dwarf);
                                    if detected {
                                        goblin.direction = direction_of_dwarf;
                                        goblin_transition_state(goblin, .ATTACKING);
                                        goblin.entity_id_attacking = dwarf.id;

                                        is_goblin_done_deciding = true;
                                    }
                                }

                                // If there are any cardinal neighbor outposts, turn and fight them.
                                if !is_goblin_done_deciding {
                                    detected, outpost := find_cardinal_neighbor_entity(goblin_tile_id, Outpost);

                                    if detected {
                                        // TODO: set goblin direction
                                        goblin_transition_state(goblin, .ATTACKING);
                                        goblin.entity_id_attacking = outpost.id;

                                        is_goblin_done_deciding = true;
                                    }
                                }

                                // If there are any dwarves within line of sight, move towards the tile they're spotted on.
                                if !is_goblin_done_deciding {
                                    detected, _, tile_ids_path := find_line_of_sight_entity(goblin_tile_id, Dwarf, GOBLIN_LINE_OF_SIGHT_TILE_COUNT);

                                    if detected {
                                        print_vars("detected!\n");
                                        set_tile_ids_on_path(goblin, *tile_ids_path);
                                        is_goblin_done_deciding = true;
                                    }
                                }

                                // If there are any dwarves within 3 tiles, move towards them.
                                if !is_goblin_done_deciding {
                                    detected, dwarf, tile_ids_path := detect_entity_within_radius(Dwarf, goblin_tile_id, 3, true, goblin.id);

                                    if detected {
                                        if goblin_tile_id != get_tile_id_by_pos(dwarf.pos) {
                                            set_tile_ids_on_path(goblin, *tile_ids_path);
                                        }
                                        is_goblin_done_deciding = true;
                                    }
                                }

                                // If there are any outposts within line of sight, move towards the tile they're spotted on.
                                if !is_goblin_done_deciding {
                                    detected, _, tile_ids_path := find_line_of_sight_entity(goblin_tile_id, Outpost, GOBLIN_LINE_OF_SIGHT_TILE_COUNT);
                                    
                                    if detected {
                                        set_tile_ids_on_path(goblin, *tile_ids_path);
                                        is_goblin_done_deciding = true;
                                    }
                                }

                                // If there are any outposts within 10 tiles, move towards them.
                                if !is_goblin_done_deciding {
                                    detected, outpost, tile_ids_path := detect_entity_within_radius(Outpost, goblin_tile_id, 10, true, goblin.id);

                                    if detected {
                                        if goblin_tile_id != get_tile_id_by_pos(outpost.pos) {
                                            set_tile_ids_on_path(goblin, *tile_ids_path);
                                        }
                                        is_goblin_done_deciding = true;
                                    }
                                }

                                if goblin.state == .DECIDING {
                                    if can_entity_make_progress(goblin) {
                                        goblin.direction = get_direction_of_cardinal_neighbor(goblin_tile_id, goblin.tile_ids_on_path[0]);
                                        goblin_transition_state(goblin, .MOVING);
                                    } else {
                                        result := try_to_set_goblin_random_new_target(goblin);
                                        if result == .DIRECTION_FOUND {
                                            goblin.direction = get_direction_of_cardinal_neighbor(goblin_tile_id, goblin.tile_ids_on_path[0]);
                                            goblin_transition_state(goblin, .MOVING);
                                        } else {
                                            goblin_can_remain_undecided = true;
                                        }
                                    }
                                }

                                assert_soft(goblin.state != .DECIDING || goblin_can_remain_undecided, "Goblin % got to end of DECIDING state without making a decision\n", goblin.id);

                            case .MOVING;
                                assert_soft(goblin.tile_ids_on_path.count > 0, "Goblin % was moving somewhere but has no target\n", goblin.id);

                                target_tile_id  := goblin.tile_ids_on_path[0];
                                target_tile_pos := get_tile_pos_by_id(target_tile_id);

                                tile_id_next_in_goblin_path := goblin.tile_ids_on_path[0];

                                goblin_pretty_much_reached_target := values_are_close(goblin.pos, target_tile_pos, 1);
                                if goblin_pretty_much_reached_target {
                                    // Teleport goblin to the target tile to remove any floating point weirdness.
                                    goblin.pos = target_tile_pos;

                                    // Remove the target from the tile ids on path
                                    // PERF: These would be a lot faster if we just stored the paths backwards so we didn't
                                    // need to do an ordered remove here.
                                    array_ordered_remove_by_index(*goblin.tile_ids_on_path, 0);

                                    // Figure out what to do next
                                    goblin_transition_state(goblin, .DECIDING);
                                } else {
                                    move_one_step_towards_its_next_target_cardinal(goblin, GOBLIN_MOVE_SPEED);
                                }

                            case .ATTACKING;
                                assert_soft(goblin.entity_id_attacking > 0, "Goblin % is in attack state but has no target\n", goblin.id);

                                // TODO: this blows, fix this!!!!!!!!!!!!!
                                //
                                // Make sure the entity is still alive, it's possible that other goblins have killed it this frame.
                                found: bool;
                                entity_index: s64;
                                entity: *Entity;
                                is_dwarf := false; // TODO: fix this!!!!!!!!!!!!!!!

                                found, entity_index = table_find(*dwarf_id_to_index, goblin.entity_id_attacking);
                                if found {
                                    is_dwarf = true;
                                    entity = *dwarves[entity_index];
                                } else {
                                    found, entity_index = table_find(*outpost_id_to_index, goblin.entity_id_attacking);
                                    if found {
                                        entity = *outposts[entity_index];

                                        // If this goblin is attacking the home base
                                        if entity_index == 0 && context.game_state.home_base_under_attack_cooldown_ms <= 0 {
                                            create_alert(.HOME_BASE_UNDER_ATTACK, entity.pos);
                                            context.game_state.home_base_under_attack_cooldown_ms = HOME_BASE_UNDER_ATTACK_COOLDOWN_MS;
                                        }
                                        // TODO: create alert for generic outpost under attack?
                                    }
                                }

                                if found {
                                    assert_soft(goblin.entity_id_attacking == entity.id, "Goblin % thinks he's attacking entity % but really found entity %", goblin.id, goblin.entity_id_attacking, entity.id);

                                    // Turn the goblin sprite to face whatever way it should be
                                    // if goblin.is_facing_left  && entity.pos.x > goblin_tile.pos.x then goblin.is_facing_left = false;
                                    // if !goblin.is_facing_left && entity.pos.x < goblin_tile.pos.x then goblin.is_facing_left = true;

                                    stop_trying_to_attack := false;
                                    // If attacking a dwarf, make sure it's still in reach
                                    if is_dwarf {
                                        detected, dwarf, direction := find_cardinal_neighbor_entity(goblin_tile_id, Dwarf);

                                        if !detected {
                                            goblin_transition_state(goblin, .DECIDING);
                                            goblin.entity_id_attacking = 0;
                                            stop_trying_to_attack = true;
                                        }
                                    }

                                    if !stop_trying_to_attack {
                                        // TODO: probably want a function for this
                                        anim_index   : s64 = xx GoblinAnimation.ATTACK;
                                        action_frame := GOBLIN_ANIMATION_ATTACK_FRAME_ACTION;

                                        frame := sprite_animation_get_current_frame(goblin.animations[anim_index]);

                                        if frame == action_frame && !goblin.did_anim_action {
                                            goblin.did_anim_action = true;

                                            // Hit check
                                            rng := random_get_within_range(0, 1);
                                            swing_connected := rng <= GOBLIN_HIT_CHANCE;

                                            if swing_connected {
                                                tarentity_get_canonical_tile_id := entity_get_canonical_tile_id(entity);

                                                entity_center := Vector2.{
                                                    entity.pos.x + TILEMAP_GENERAL_WORLD_WIDTH  * 0.5,
                                                    entity.pos.y + TILEMAP_GENERAL_WORLD_HEIGHT * 0.5,
                                                };
                                                particle_create_damage(entity_center, GOBLIN_ATTACK_DAMAGE_PER_SWING, goblin.direction);

                                                entity.hp -= GOBLIN_ATTACK_DAMAGE_PER_SWING;

                                                if entity.hp <= 0 {
                                                    if is_dwarf entity_kill_by_id(entity.id, Dwarf);
                                                    else        entity_kill_by_id(entity.id, Outpost);

                                                    goblin_transition_state(goblin, .DECIDING);
                                                    goblin.entity_id_attacking = 0;
                                                }
                                            } else {
                                                particle_create_miss_text(Vector2.{ entity.pos.x, entity.pos.y + TILEMAP_GENERAL_WORLD_HEIGHT * 0.5 });
                                            }
                                        }
                                    }
                                } else {
                                    goblin_transition_state(goblin, .DECIDING);
                                    goblin.entity_id_attacking = 0;
                                }
                            case .IDLE;
                        }

                        // TODO: maintain active animation index so we don't need to search for it
                        //
                        // Update animations
                        for *anim: goblin.animations {
                            if !anim.active continue;

                            reset_anim := sprite_update(anim, context.dt_seconds);
                            if reset_anim then goblin.did_anim_action = false;
                        }
                    }
                }
                update_goblins();

                // Update outposts
                update_outposts :: () {
                    for *outpost: outposts {
                        if entity_kill_if_touching_liquid(it_index, Outpost) continue;

                        if outpost.build_completion_percentage < 1.0 {
                            outpost.build_completion_percentage += 0.25 * context.dt_seconds;
                        } else {
                            outpost.build_completion_percentage = 1.0;

                            // Home base always spawns miners
                            if outpost.is_home_base || outpost.is_spawning_miners {
                                if outpost.spawn_dwarf_cooldown_ms <= 0 {
                                    gold_cost := ifx outpost.is_home_base then 0 else 50;

                                    if context.game_state.gold >= gold_cost {
                                        create_dwarf(Vector2.{ outpost.pos.x, outpost.pos.y }, .MINER, gold_cost);
                                    }

                                    outpost.spawn_dwarf_cooldown_ms = DWARF_MINER_SPAWN_MS;
                                } else {
                                    outpost.spawn_dwarf_cooldown_ms -= xx (context.dt_seconds * 1000);
                                }
                            } else {
                                outpost.spawn_dwarf_cooldown_ms = DWARF_MINER_SPAWN_MS;
                            }
                        }

                        // Enable the outpost menu next frame when the user is no longer holding down select 
                        if outpost.is_menu_open {
                            if context.enable_outpost_menu {
                                outpost.is_menu_enabled = true;
                                context.enable_outpost_menu = false;
                            }
                            else if !outpost.is_menu_enabled && !context.is_user_still_holding_select_down_from_opening_outpost_menu {
                                context.enable_outpost_menu = true;
                            }
                        }

                        // TODO: this isn't exactly updating the outpost... should this go here?
                        if outpost.cannon_perimeter_particle_ids.count > 0 && outpost.dwarf_warrior_ids.count > 0 {
                            if context.game_state.controls_state_this_frame.select_is_pressed_once {
                                hovered_tile_rect := get_tile_rect_that_pos_is_within(get_world_width(), get_world_height(), TILEMAP_GENERAL_WORLD_WIDTH, TILEMAP_GENERAL_WORLD_HEIGHT, context.mouse_pos_in_world);
                                hovered_tile_pos := get_rect_pos(hovered_tile_rect);

                                dx := hovered_tile_pos.x - context.mouse_pos_in_world.x;
                                dy := hovered_tile_pos.y - context.mouse_pos_in_world.y;
                                distance_squared := (dx * dx) + (dy * dy);
                                ACCEPTABLE_DISTANCE_SQUARED :: (TILEMAP_GENERAL_WORLD_WIDTH * 50) * (TILEMAP_GENERAL_WORLD_WIDTH * 50);
                                hovering_over_tile_in_cannon_range := distance_squared <= ACCEPTABLE_DISTANCE_SQUARED;

                                if hovering_over_tile_in_cannon_range {
                                    // These are "unassigned" because we're going to mutate this array as we assign dwarves to be shot onto them.
                                    // The spots are doled out until either there are no unassigned spots left, or there are no dwarves left to
                                    // be shot.
                                    unassigned_landing_tile_ids := get_cannon_landing_tile_ids(get_tile_id_by_pos(hovered_tile_pos));
                                    unassigned_dwarf_warriors_available := get_dwarf_warriors_assigned_to_outpost_that_are_present_at_outpost(outpost);

                                    if unassigned_landing_tile_ids.count > 0 && unassigned_dwarf_warriors_available.count > 0 {
                                        close_outpost_cannon_shooting_mode(outpost);
                                    }

                                    while unassigned_dwarf_warriors_available.count > 0 && unassigned_landing_tile_ids.count > 0 {
                                        tile_id_index := random_int_within_range(0, unassigned_landing_tile_ids.count - 1);
                                        tile_id_to_assign := unassigned_landing_tile_ids[tile_id_index];
                                        dwarf_to_fire := unassigned_dwarf_warriors_available[0];

                                        dwarf_to_fire.tile_id_cannon_fired_at = tile_id_to_assign;
                                        dwarf_to_fire.state = .FIRED_BY_CANNON;
                                        
                                        array_unordered_remove_by_index(*unassigned_landing_tile_ids, tile_id_index);
                                        array_unordered_remove_by_index(*unassigned_dwarf_warriors_available, 0);
                                    }
                                }
                            }
                        }
                    }
                }
                update_outposts();

                // Update shamans
                update_shamans :: () {
                    for *shaman: shamans {
                        is_shaman_done_updating := false;

                        shaman_tile_id := get_tile_id_by_pos(shaman.pos);
                        shaman_tile    := get_tile_by_id(shaman_tile_id);

                        if entity_kill_if_touching_liquid(it_index, shaman_tile, Shaman) continue;

                        // Regardless of state, if there are dwarves neighboring you, turn and attack them,
                        // with the one exception of revealing.
                        if shaman.state != .REVEALING {
                            tile_id_deltas_to_check_for_dwarves_relative_to_shaman_tile := Vector2.[
                                // NORTH
                                Vector2.{  0, xx (-1 * context.world_cols) },
                                Vector2.{  1, xx (-1 * context.world_cols) },
                                // SOUTH
                                Vector2.{  1, xx ( 2 * context.world_cols) },
                                Vector2.{  0, xx ( 2 * context.world_cols) },
                                // EAST
                                Vector2.{  2, xx ( 0 * context.world_cols) },
                                Vector2.{  2, xx ( 1 * context.world_cols) },
                                // WEST
                                Vector2.{ -1, xx ( 0 * context.world_cols) },
                                Vector2.{ -1, xx ( 1 * context.world_cols) },
                            ];

                            found_dwarves_to_attack := false;

                            for tile_id_deltas_to_check_for_dwarves_relative_to_shaman_tile {
                                neighbor_tile_id := shaman_tile_id + cast(s32) it.x + cast(s32) it.y;
                                neighbor_has_dwarf := table_find(*tile_id_to_dwarf, neighbor_tile_id);
                                if neighbor_has_dwarf {
                                    found_dwarves_to_attack = true;

                                    if it_index == 0 || it_index == 1 then shaman.direction = .NORTH;
                                    if it_index == 2 || it_index == 3 then shaman.direction = .SOUTH;
                                    if it_index == 4 || it_index == 5 then shaman.direction = .EAST;
                                    if it_index == 6 || it_index == 7 then shaman.direction = .WEST;

                                    shaman_transition_state(shaman, .ATTACKING);
                                }
                            }
                            // // If no dwarves nearby, then spawn goblins on cooldown
                            // if !found_dwarves_to_attack then shaman_transition_state(shaman, .SUMMONING);
                        
                            // Turn the shaman sprite to face whatever way it should be
                            // if shaman.direction == {
                            //     case .NORTH; // no op
                            //     case .SOUTH; // no op

                            //     case .EAST; shaman.is_facing_left = false;
                            //     case .WEST; shaman.is_facing_left = true;
                            // }
                        }

                        if #complete shaman.state == {
                            case .ATTACKING; {
                                if shaman.attack_cooldown_ms > 0 {
                                    shaman.attack_cooldown_ms -= xx (context.dt_seconds * 1000);
                                } else {
                                    shaman.attack_cooldown_ms = SHAMAN_ATTACK_COOLDOWN_MS;
                                    entity_set_attack_animation_based_on_direction(shaman);
                                }
                            }
                            case .SUMMONING; {
                                if shaman.summon_cooldown_ms > 0 {
                                    shaman.summon_cooldown_ms -= xx (context.dt_seconds * 1000);
                                } else {
                                    shaman.summon_cooldown_ms = SHAMAN_SUMMON_COOLDOWN_MS;

                                    available_tile_ids := get_available_tiles_for_plague(shaman_tile_id, 5);
                                    if available_tile_ids.count > 0 {
                                        random_index := random_int_within_range(0, available_tile_ids.count - 1);
                                        shaman.tile_id_to_spawn_plague_on = available_tile_ids[random_index];
                                        entity_set_active_animation(shaman, xx ShamanAnimation.SUMMON);
                                    }
                                }
                            }

                            case .REVEALING;
                            case .IDLE;
                        }

                        // TODO: maintain active animation index so we don't need to search for it
                        //
                        // Update animations
                        for *anim: shaman.animations {
                            if !anim.active continue;

                            tile_id_to_damage_1: s32;
                            tile_id_to_damage_2: s32;

                            animation_will_play_last_frame_this_frame := sprite_update(anim, context.dt_seconds);

                            if it_index == xx ShamanAnimation.REVEAL {
                                if animation_will_play_last_frame_this_frame {
                                    shaman_transition_state(shaman, .SUMMONING);
                                    entity_set_active_animation(shaman, xx ShamanAnimation.IDLE);
                                }
                            }
                            else if it_index == xx ShamanAnimation.SUMMON {
                                if sprite_animation_get_current_frame(anim) == SHAMAN_ANIMATION_SUMMON_FRAME_ACTION && !shaman.did_anim_action {
                                    shaman.did_anim_action = true;
                                    tile_pos_to_spawn_plague_on := get_tile_pos_by_id(shaman.tile_id_to_spawn_plague_on);
                                    create_goblin(tile_pos_to_spawn_plague_on);
                                }

                                if animation_will_play_last_frame_this_frame {
                                    entity_set_active_animation(shaman, xx ShamanAnimation.IDLE);
                                }
                            }
                            else if it_index == xx ShamanAnimation.ATTACK_UP {
                                if sprite_animation_get_current_frame(anim) == SHAMAN_ANIMATION_ATTACK_UP_FRAME_ACTION && !shaman.did_anim_action {
                                    shaman.did_anim_action = true;
                                    tile_id_to_damage_1 = shaman_tile_id - cast(s32) context.world_cols;
                                    tile_id_to_damage_2 = tile_id_to_damage_1 + 1;
                                }
                            }
                            else if it_index == xx ShamanAnimation.ATTACK_SIDE {
                                if shaman.direction == {
                                    case .EAST;
                                        if sprite_animation_get_current_frame(anim) == SHAMAN_ANIMATION_ATTACK_SIDE_FRAME_ACTION && !shaman.did_anim_action {
                                            shaman.did_anim_action = true;
                                            tile_id_to_damage_1 = shaman_tile_id + 2;
                                            tile_id_to_damage_2 = tile_id_to_damage_1 + cast(s32) context.world_cols;
                                        }
                                        
                                    case .WEST;
                                        if sprite_animation_get_current_frame(anim) == SHAMAN_ANIMATION_ATTACK_SIDE_FRAME_ACTION && !shaman.did_anim_action {
                                            shaman.did_anim_action = true;
                                            tile_id_to_damage_1 = shaman_tile_id - 1;
                                            tile_id_to_damage_2 = tile_id_to_damage_1 + cast(s32) context.world_cols;
                                        }
                                }
                            }
                            else if it_index == xx ShamanAnimation.ATTACK_DOWN {
                                if sprite_animation_get_current_frame(anim) == SHAMAN_ANIMATION_ATTACK_DOWN_FRAME_ACTION && !shaman.did_anim_action {
                                    shaman.did_anim_action = true;
                                    tile_id_to_damage_1 = shaman_tile_id + cast(s32) (2 * context.world_cols);
                                    tile_id_to_damage_2 = tile_id_to_damage_1 + 1;
                                }
                            }

                            if it_index == xx ShamanAnimation.ATTACK_UP || it_index == xx ShamanAnimation.ATTACK_DOWN || it_index == xx ShamanAnimation.ATTACK_SIDE {
                                dwarf_to_damage_1_found, dwarf_to_damage_1 := table_find(*tile_id_to_dwarf, tile_id_to_damage_1);
                                dwarf_to_damage_2_found, dwarf_to_damage_2 := table_find(*tile_id_to_dwarf, tile_id_to_damage_2);

                                // TODO: function
                                if dwarf_to_damage_1_found {
                                    // Hit check
                                    rng := random_get_within_range(0, 1);
                                    swing_connected := rng <= SHAMAN_HIT_CHANCE;

                                    if swing_connected {
                                        tarentity_get_canonical_tile_id := entity_get_canonical_tile_id(dwarf_to_damage_1);

                                        // TODO: damage particles

                                        dwarf_to_damage_1.hp -= SHAMAN_ATTACK_DAMAGE_PER_SWING;

                                        if dwarf_to_damage_1.hp <= 0 {
                                            entity_kill_by_id(dwarf_to_damage_1.id, Dwarf);

                                            shaman_transition_state(shaman, .SUMMONING);
                                        }
                                    } else {
                                        particle_create_miss_text(Vector2.{ dwarf_to_damage_1.pos.x, dwarf_to_damage_1.pos.y + TILEMAP_GENERAL_WORLD_HEIGHT * 0.5 });
                                    }
                                }

                                // TODO: function
                                if dwarf_to_damage_2_found {
                                    // Hit check
                                    rng := random_get_within_range(0, 1);
                                    swing_connected := rng <= SHAMAN_HIT_CHANCE;

                                    if swing_connected {
                                        tarentity_get_canonical_tile_id := entity_get_canonical_tile_id(dwarf_to_damage_2);

                                        entity_center := Vector2.{
                                            dwarf_to_damage_2.pos.x + TILEMAP_GENERAL_WORLD_WIDTH  * 0.5,
                                            dwarf_to_damage_2.pos.y + TILEMAP_GENERAL_WORLD_HEIGHT * 0.5,
                                        };
                                        particle_create_damage(entity_center, SHAMAN_ATTACK_DAMAGE_PER_SWING, shaman.direction);

                                        dwarf_to_damage_2.hp -= SHAMAN_ATTACK_DAMAGE_PER_SWING;

                                        if dwarf_to_damage_2.hp <= 0 {
                                            entity_kill_by_id(dwarf_to_damage_2.id, Dwarf);

                                            shaman_transition_state(shaman, .SUMMONING);
                                        }
                                    } else {
                                        particle_create_miss_text(Vector2.{ dwarf_to_damage_2.pos.x, dwarf_to_damage_2.pos.y + TILEMAP_GENERAL_WORLD_HEIGHT * 0.5 });
                                    }
                                }

                                if animation_will_play_last_frame_this_frame {
                                    entity_set_active_animation(shaman, xx ShamanAnimation.IDLE);
                                }
                            }

                            if animation_will_play_last_frame_this_frame {
                                shaman.did_anim_action = false;
                            }
                        }
                    }
                }
                update_shamans();

                // Update spider queens
                update_spider_queens :: () {
                    for *spider_queen: spider_queens {
                        is_spider_queen_done_updating := false;

                        spider_queen_tile_id := get_tile_id_by_pos(spider_queen.pos);
                        spider_queen_tile    := get_tile_by_id(spider_queen_tile_id);

                        if entity_kill_if_touching_liquid(it_index, spider_queen_tile, SpiderQueen) then continue;

                        tile_ids_to_check_for_dwarves_north := spider_queen_get_tile_ids_to_damage(spider_queen, .NORTH);
                        tile_ids_to_check_for_dwarves_south := spider_queen_get_tile_ids_to_damage(spider_queen, .SOUTH);
                        tile_ids_to_check_for_dwarves_east  := spider_queen_get_tile_ids_to_damage(spider_queen, .EAST);
                        tile_ids_to_check_for_dwarves_west  := spider_queen_get_tile_ids_to_damage(spider_queen, .WEST);

                        // Regardless of state, if there are dwarves neighboring you, turn and attack them,
                        // with the one exception of revealing.
                        if spider_queen.state != .REVEALING {
                            found_dwarves_to_attack := false;

                            for tile_id: tile_ids_to_check_for_dwarves_north {
                                neighbor_has_dwarf := table_find(*tile_id_to_dwarf, tile_id);
                                if neighbor_has_dwarf {
                                    found_dwarves_to_attack = true;
                                    spider_queen.direction = .NORTH;
                                }
                            }
                            for tile_id: tile_ids_to_check_for_dwarves_south {
                                neighbor_has_dwarf := table_find(*tile_id_to_dwarf, tile_id);
                                if neighbor_has_dwarf {
                                    found_dwarves_to_attack = true;
                                    spider_queen.direction = .SOUTH;
                                }
                            }
                            for tile_id: tile_ids_to_check_for_dwarves_east {
                                neighbor_has_dwarf := table_find(*tile_id_to_dwarf, tile_id);
                                if neighbor_has_dwarf {
                                    found_dwarves_to_attack = true;
                                    spider_queen.direction = .EAST;
                                }
                            }
                            for tile_id: tile_ids_to_check_for_dwarves_west {
                                neighbor_has_dwarf := table_find(*tile_id_to_dwarf, tile_id);
                                if neighbor_has_dwarf {
                                    found_dwarves_to_attack = true;
                                    spider_queen.direction = .WEST;
                                }
                            }

                            if found_dwarves_to_attack then spider_queen_transition_state(spider_queen, .ATTACKING);
                        }

                        if #complete spider_queen.state == {
                            case .ATTACKING; {
                                if spider_queen.attack_cooldown_ms <= 0 {
                                    spider_queen.attack_cooldown_ms = SPIDER_QUEEN_ATTACK_COOLDOWN_MS;
                                    entity_set_attack_animation_based_on_direction(spider_queen);
                                }
                            }
                            case .SUMMONING; {
                                if spider_queen.summon_cooldown_ms <= 0 {
                                    available_tile_ids := get_available_tiles_for_plague(spider_queen_tile_id, 10);
                                    if available_tile_ids.count > 0 {
                                        random_index := random_int_within_range(0, available_tile_ids.count - 1);
                                        spider_queen.tile_id_to_spawn_plague_on = available_tile_ids[random_index];

                                        spider_queen.summon_cooldown_ms = SPIDER_QUEEN_SUMMON_COOLDOWN_MS;
                                        entity_set_active_animation(spider_queen, xx SpiderQueenAnimation.TOOT);
                                    }
                                }
                            }
                            
                            case .IDLE; {
                                if spider_queen.summon_cooldown_ms <= 0 then spider_queen_transition_state(spider_queen, .SUMMONING);
                            }

                            case .REVEALING;
                            case .WEBBING;
                        }
                        
                        // TODO: macro or something for these could be cool
                        //
                        // Update timers
                        if spider_queen.attack_cooldown_ms > 0 then spider_queen.attack_cooldown_ms -= xx (context.dt_seconds * 1000);
                        if spider_queen.summon_cooldown_ms > 0 then spider_queen.summon_cooldown_ms -= xx (context.dt_seconds * 1000);

                        entity_direction_update(spider_queen);

                        // TODO: maintain active animation index so we don't need to search for it
                        //
                        // Update animations
                        for *anim: spider_queen.animations {
                            if !anim.active continue;

                            animation_will_play_last_frame_this_frame := sprite_update(anim, context.dt_seconds);
                            attack_action_frame := -1;

                            if it_index == xx SpiderQueenAnimation.REVEAL {
                                if animation_will_play_last_frame_this_frame {
                                    spider_queen_transition_state(spider_queen, .IDLE);
                                    entity_set_active_animation(spider_queen, xx SpiderQueenAnimation.IDLE);
                                }
                            }
                            else if it_index == xx SpiderQueenAnimation.TOOT {
                                if sprite_animation_get_current_frame(anim) == SPIDER_QUEEN_ANIMATION_SUMMON_FRAME_ACTION && !spider_queen.did_anim_action {
                                    spider_queen.did_anim_action = true;
                                    tile_pos_to_spawn_plague_on := get_tile_pos_by_id(spider_queen.tile_id_to_spawn_plague_on);
                                    create_spider(tile_pos_to_spawn_plague_on);
                                }
                                
                                if animation_will_play_last_frame_this_frame {
                                    spider_queen_transition_state(spider_queen, .IDLE);
                                }
                            }
                            else if (it_index == xx SpiderQueenAnimation.ATTACK_UP) {
                                attack_action_frame = SPIDER_QUEEN_ANIMATION_ATTACK_UP_FRAME_ACTION;
                            }
                            else if (it_index == xx SpiderQueenAnimation.ATTACK_SIDE) {
                                attack_action_frame = SPIDER_QUEEN_ANIMATION_ATTACK_SIDE_FRAME_ACTION;
                            }
                            else if (it_index == xx SpiderQueenAnimation.ATTACK_DOWN) {
                                attack_action_frame = SPIDER_QUEEN_ANIMATION_ATTACK_DOWN_FRAME_ACTION;
                            }

                            if sprite_animation_get_current_frame(anim) == attack_action_frame && !spider_queen.did_anim_action {
                                spider_queen.did_anim_action = true;
                                spider_queen_attack(spider_queen);
                            }

                            if animation_will_play_last_frame_this_frame {
                                spider_queen_transition_state(spider_queen, SpiderQueenState.IDLE);
                                spider_queen.did_anim_action = false;
                            }
                        }
                    }
                }
                update_spider_queens();

                update_spiders :: () {
                    for *spider: spiders {
                        is_spider_done_updating := false;

                        spider_tile_id := entity_get_canonical_tile_id(spider);
                        spider_tile    := get_tile_by_id(spider_tile_id);

                        if entity_kill_if_touching_liquid(it_index, spider_tile, Spider) then continue;
                        entity_direction_update(spider);

                        if !is_spider_done_updating {
                            // if #complete goblin.state == {
                            //     case .DECIDING;
                            //         is_goblin_done_deciding := false;
                            //         goblin_can_remain_undecided := false;

                            //         assert_soft(xx Vector2Equals(goblin.pos, goblin_tile.pos), "Goblin % was not precisely on its tile while deciding what to do next.", goblin.id);

                            //         // If there are any cardinal neighbor dwarves, turn and attack them.
                            //         if !is_goblin_done_deciding {
                            //             detected, dwarf, direction_of_dwarf := find_cardinal_neighbor_entity(goblin_tile_id, Dwarf);
                            //             if detected {
                            //                 goblin.direction = direction_of_dwarf;
                            //                 goblin_transition_state(goblin, .ATTACKING);
                            //                 goblin.entity_id_attacking = dwarf.id;

                            //                 is_goblin_done_deciding = true;
                            //             }
                            //         }

                            //         // If there are any cardinal neighbor outposts, turn and fight them.
                            //         if !is_goblin_done_deciding {
                            //             detected, outpost := find_cardinal_neighbor_entity(goblin_tile_id, Outpost);

                            //             if detected {
                            //                 // TODO: set goblin direction
                            //                 goblin_transition_state(goblin, .ATTACKING);
                            //                 goblin.entity_id_attacking = outpost.id;

                            //                 is_goblin_done_deciding = true;
                            //             }
                            //         }

                            //         // If there are any dwarves within line of sight, move towards the tile they're spotted on.
                            //         if !is_goblin_done_deciding {
                            //             detected, _, tile_ids_path := find_line_of_sight_entity(goblin_tile_id, Dwarf, GOBLIN_LINE_OF_SIGHT_TILE_COUNT);

                            //             if detected {
                            //                 set_tile_ids_on_path(goblin, *tile_ids_path);
                            //                 is_goblin_done_deciding = true;
                            //             }
                            //         }

                            //         // If there are any dwarves within 3 tiles, move towards them.
                            //         if !is_goblin_done_deciding {
                            //             detected, dwarf, tile_ids_path := detect_entity_within_radius(Dwarf, goblin_tile_id, 3, true, goblin.id);

                            //             if detected {
                            //                 if goblin_tile_id != get_tile_id_by_pos(dwarf.pos) {
                            //                     set_tile_ids_on_path(goblin, *tile_ids_path);
                            //                 }
                            //                 is_goblin_done_deciding = true;
                            //             }
                            //         }

                            //         // If there are any outposts within line of sight, move towards the tile they're spotted on.
                            //         if !is_goblin_done_deciding {
                            //             detected, _, tile_ids_path := find_line_of_sight_entity(goblin_tile_id, Outpost, GOBLIN_LINE_OF_SIGHT_TILE_COUNT);
                                        
                            //             if detected {
                            //                 set_tile_ids_on_path(goblin, *tile_ids_path);
                            //                 is_goblin_done_deciding = true;
                            //             }
                            //         }

                            //         // If there are any outposts within 10 tiles, move towards them.
                            //         if !is_goblin_done_deciding {
                            //             detected, outpost, tile_ids_path := detect_entity_within_radius(Outpost, goblin_tile_id, 10, true, goblin.id);

                            //             if detected {
                            //                 if goblin_tile_id != get_tile_id_by_pos(outpost.pos) {
                            //                     set_tile_ids_on_path(goblin, *tile_ids_path);
                            //                 }
                            //                 is_goblin_done_deciding = true;
                            //             }
                            //         }

                            //         if goblin.state == .DECIDING {
                            //             if can_entity_make_progress(goblin) {
                            //                 goblin.direction = get_direction_of_cardinal_neighbor(goblin_tile_id, goblin.tile_ids_on_path[0]);
                            //                 goblin_transition_state(goblin, .MOVING);
                            //             } else {
                            //                 result := try_to_set_goblin_random_new_target(goblin);
                            //                 if result == .DIRECTION_FOUND {
                            //                     goblin.direction = get_direction_of_cardinal_neighbor(goblin_tile_id, goblin.tile_ids_on_path[0]);
                            //                     goblin_transition_state(goblin, .MOVING);
                            //                 } else {
                            //                     goblin_can_remain_undecided = true;
                            //                 }
                            //             }
                            //         }

                            //         assert_soft(goblin.state != .DECIDING || goblin_can_remain_undecided, "Goblin % got to end of DECIDING state without making a decision\n", goblin.id);

                            //     case .MOVING;
                            //         assert_soft(goblin.tile_ids_on_path.count > 0, "Goblin % was moving somewhere but has no target\n", goblin.id);

                            //         target_tile_id  := goblin.tile_ids_on_path[0];
                            //         target_tile_pos := get_tile_pos_by_id(target_tile_id);

                            //         tile_id_next_in_goblin_path := goblin.tile_ids_on_path[0];

                            //         goblin_pretty_much_reached_target := values_are_close(goblin.pos, target_tile_pos, 1);
                            //         if goblin_pretty_much_reached_target {
                            //             // Teleport goblin to the target tile to remove any floating point weirdness.
                            //             goblin.pos = target_tile_pos;

                            //             // Remove the target from the tile ids on path
                            //             // PERF: These would be a lot faster if we just stored the paths backwards so we didn't
                            //             // need to do an ordered remove here.
                            //             array_ordered_remove_by_index(*goblin.tile_ids_on_path, 0);

                            //             // Figure out what to do next
                            //             goblin_transition_state(goblin, .DECIDING);
                            //         } else {
                            //             move_one_step_towards_its_next_target_cardinal(goblin, GOBLIN_MOVE_SPEED);
                            //         }

                            //     case .ATTACKING;
                            //         assert_soft(goblin.entity_id_attacking > 0, "Goblin % is in attack state but has no target\n", goblin.id);

                            //         // TODO: this blows, fix this!!!!!!!!!!!!!
                            //         //
                            //         // Make sure the entity is still alive, it's possible that other goblins have killed it this frame.
                            //         found: bool;
                            //         entity_index: s64;
                            //         entity: *Entity;
                            //         is_dwarf := false; // TODO: fix this!!!!!!!!!!!!!!!

                            //         found, entity_index = table_find(*dwarf_id_to_index, goblin.entity_id_attacking);
                            //         if found {
                            //             is_dwarf = true;
                            //             entity = *dwarves[entity_index];
                            //         } else {
                            //             found, entity_index = table_find(*outpost_id_to_index, goblin.entity_id_attacking);
                            //             if found {
                            //                 entity = *outposts[entity_index];

                            //                 // If this goblin is attacking the home base
                            //                 if entity_index == 0 && context.game_state.home_base_under_attack_cooldown_ms <= 0 {
                            //                     create_alert(.HOME_BASE_UNDER_ATTACK, entity.pos);
                            //                     context.game_state.home_base_under_attack_cooldown_ms = HOME_BASE_UNDER_ATTACK_COOLDOWN_MS;
                            //                 }
                            //                 // TODO: create alert for generic outpost under attack?
                            //             }
                            //         }

                            //         if found {
                            //             assert_soft(goblin.entity_id_attacking == entity.id, "Goblin % thinks he's attacking entity % but really found entity %", goblin.id, goblin.entity_id_attacking, entity.id);

                            //             // Turn the goblin sprite to face whatever way it should be
                            //             if goblin.is_facing_left  && entity.pos.x > goblin_tile.pos.x then goblin.is_facing_left = false;
                            //             if !goblin.is_facing_left && entity.pos.x < goblin_tile.pos.x then goblin.is_facing_left = true;

                            //             stop_trying_to_attack := false;
                            //             // If attacking a dwarf, make sure it's still in reach
                            //             if is_dwarf {
                            //                 detected, dwarf, direction := find_cardinal_neighbor_entity(goblin_tile_id, Dwarf);

                            //                 if !detected {
                            //                     goblin_transition_state(goblin, .DECIDING);
                            //                     goblin.entity_id_attacking = 0;
                            //                     stop_trying_to_attack = true;
                            //                 }
                            //             }

                            //             if !stop_trying_to_attack {
                            //                 // TODO: probably want a function for this
                            //                 anim_index   : s64 = xx GoblinAnimation.ATTACK;
                            //                 action_frame := GOBLIN_ANIMATION_ATTACK_FRAME_ACTION;

                            //                 frame := sprite_animation_get_current_frame(goblin.animations[anim_index]);

                            //                 if frame == action_frame && !goblin.did_anim_action {
                            //                     goblin.did_anim_action = true;

                            //                     // Hit check
                            //                     rng := random_get_within_range(0, 1);
                            //                     swing_connected := rng <= GOBLIN_HIT_CHANCE;

                            //                     if swing_connected {
                            //                         tarentity_get_canonical_tile_id := entity_get_canonical_tile_id(entity);

                            //                         entity_center := Vector2.{
                            //                             entity.pos.x + TILEMAP_GENERAL_WORLD_WIDTH  * 0.5,
                            //                             entity.pos.y + TILEMAP_GENERAL_WORLD_HEIGHT * 0.5,
                            //                         };
                            //                         particle_create_damage(entity_center, GOBLIN_ATTACK_DAMAGE_PER_SWING, goblin.direction);

                            //                         entity.hp -= GOBLIN_ATTACK_DAMAGE_PER_SWING;

                            //                         if entity.hp <= 0 {
                            //                             if is_dwarf kill_dwarf_by_id(entity.id);
                            //                             else        kill_outpost_by_id(entity.id);

                            //                             goblin_transition_state(goblin, .DECIDING);
                            //                             goblin.entity_id_attacking = 0;
                            //                         }
                            //                     } else {
                            //                         particle_create_miss_text(Vector2.{ entity.pos.x, entity.pos.y + TILEMAP_GENERAL_WORLD_HEIGHT * 0.5 });
                            //                     }
                            //                 }
                            //             }
                            //         } else {
                            //             goblin_transition_state(goblin, .DECIDING);
                            //             goblin.entity_id_attacking = 0;
                            //         }
                            //     case .IDLE;
                            // }
                        }

                        // Update timers
                        if spider.attack_cooldown_ms > 0 then spider.attack_cooldown_ms -= xx (context.dt_seconds * 1000);

                        for *anim: spider.animations {
                            if !anim.active continue;

                            animation_will_play_last_frame_this_frame := sprite_update(anim, context.dt_seconds);
                            attack_action_frame := -1;

                            if (it_index == xx SpiderAnimation.ATTACK_UP) {
                                attack_action_frame = SPIDER_ANIMATION_ATTACK_UP_FRAME_ACTION;
                            }
                            else if (it_index == xx SpiderAnimation.ATTACK_SIDE) {
                                attack_action_frame = SPIDER_ANIMATION_ATTACK_SIDE_FRAME_ACTION;
                            }
                            else if (it_index == xx SpiderAnimation.ATTACK_DOWN) {
                                attack_action_frame = SPIDER_ANIMATION_ATTACK_DOWN_FRAME_ACTION;
                            }

                            if sprite_animation_get_current_frame(anim) == attack_action_frame && !spider.did_anim_action {
                                spider.did_anim_action = true;
                                // TODO: spider attack
                            }

                            if animation_will_play_last_frame_this_frame {
                                // TODO: why was this here? seems wrong? should probably remove from spider queen
                                // spider_transition_state(spider, SpiderQueenState.IDLE);
                                spider.did_anim_action = false;
                            }
                        }
                    }
                }
                update_spiders();

                // Update liquid timers
                should_spread_lava_this_frame := context.game_state.lava_flow_cooldown_ms <= 0;
                if should_spread_lava_this_frame {
                    context.game_state.lava_flow_cooldown_ms = LAVA_FLOW_COOLDOWN_MS;
                } else {
                    context.game_state.lava_flow_cooldown_ms -= xx (context.dt_seconds * 1000);
                }

                // Update liquid tiles
                update_liquid_tiles :: (should_spread_lava_this_frame: bool) {
                    for tile_index_water_still: tile_indices_water_still {
                        tile := context.tiles[tile_index_water_still];
                        // inflict_non_dwarf_liquid_consequences(tile.id);
                        
                        reset_animation := sprite_update(*tile.animated_sprite, context.dt_seconds);
                        
                        if reset_animation {
                            try_to_set_cardinal_neighbors_as_flowing_tile_type(tile.id, .WATER_FLOWING);
                        }
                    }
                    
                    for tile_index_water_flowing: tile_indices_water_flowing {
                        tile := *context.tiles[tile_index_water_flowing];

                        inflict_non_dwarf_liquid_consequences(tile.id);

                        tile.animated_sprite.rotation = determine_rotation_of_liquid_flowing_sprite(tile.id, .WATER);

                        reset_animation := sprite_update(*tile.animated_sprite, context.dt_seconds);

                        if reset_animation {
                            try_to_set_cardinal_neighbors_as_flowing_tile_type(tile.id, .WATER_FLOWING);

                            if are_all_neighbors_unable_to_be_spread_to(tile.id) {
                                set_tile_as_water_still(tile);
                            }
                        }
                    }

                    for tile_index_lava_still: tile_indices_lava_still {
                        tile := context.tiles[tile_index_lava_still];

                        inflict_non_dwarf_liquid_consequences(tile.id);

                        reset_animation := sprite_update(*tile.animated_sprite, context.dt_seconds);
                        
                        if should_spread_lava_this_frame {
                            try_to_set_cardinal_neighbors_as_flowing_tile_type(tile.id, .LAVA_FLOWING);
                        }
                    }

                    for tile_index_lava_flowing: tile_indices_lava_flowing {
                        tile := *context.tiles[tile_index_lava_flowing];

                        inflict_non_dwarf_liquid_consequences(tile.id);

                        tile.animated_sprite.rotation = determine_rotation_of_liquid_flowing_sprite(tile.id, .LAVA);

                        reset_animation := sprite_update(*tile.animated_sprite, context.dt_seconds);

                        if reset_animation {
                            try_to_set_cardinal_neighbors_as_flowing_tile_type(tile.id, .LAVA_FLOWING);

                            if are_all_neighbors_unable_to_be_spread_to(tile.id) {
                                set_tile_as_lava_still(tile);
                            }
                        }
                    }
                }
                UPDATE_LIQUID_TILES :: true;
                #if UPDATE_LIQUID_TILES then update_liquid_tiles(should_spread_lava_this_frame);

                update_iron :: () {
                    // PERF: only visible iron
                    if is_lod_close() {
                        for tile_index: tile_indices_iron_ore {
                            tile := *context.tiles[tile_index];
                            if tile.iron_twinkle_cooldown_ms <= 0 {
                                tile.iron_twinkle_cooldown_ms = IRON_TWINKLE_COOLDOWN_MS;
                                particle_pos := Vector2.{
                                    tile.pos.x + random_get_within_range(TILEMAP_GENERAL_WORLD_WIDTH * 0.25, TILEMAP_GENERAL_WORLD_WIDTH * 0.75),
                                    tile.pos.y + random_get_within_range(TILEMAP_GENERAL_WORLD_HEIGHT * 0.25, TILEMAP_GENERAL_WORLD_HEIGHT * 0.75),
                                };
                                particle_create_iron_twinkle(particle_pos);
                            } else {
                                tile.iron_twinkle_cooldown_ms -= xx (context.dt_seconds * 1000);
                            }
                        }
                    }

                    if context.game_state.controls_state_this_frame.add_iron {
                        iron_rect := get_tile_rect_that_pos_is_within(get_world_width(), get_world_height(), TILEMAP_GENERAL_WORLD_WIDTH, TILEMAP_GENERAL_WORLD_HEIGHT, context.mouse_pos_in_world);
                        tile_pos  := Vector2.{ iron_rect.x, iron_rect.y };
                        tile_id   := get_tile_id_by_pos(tile_pos);
                        spawn_iron(tile_id);
                    }
                }
                update_iron();

                // Update particles
                update_particles :: () {
                    particle_ids_to_kill_this_frame: [..] s32;
                    particle_ids_to_kill_this_frame.allocator = temp;

                    for *particle: particles {
                        if particle.auto_remove {
                            // Update timer
                            particle.time_left_ms -= xx (context.dt_seconds * 1000);

                            // Mark particle for death if it's out of time
                            if particle.time_left_ms <= 0 {
                                array_add(*particle_ids_to_kill_this_frame, particle.id);
                                continue;
                            }
                        }

                        if particle.fade {
                            if particle.time_left_ms > particle.time_left_max {
                                particle.opacity = 1;
                            } else {
                                particle.opacity = particle.step_function((cast(float32) particle.time_left_ms) / particle.time_left_max);
                            }

                            if particle.opacity < 0 particle.opacity = 0;
                        } else {
                            particle.opacity = 1;
                        }

                        if particle.entity_id_to_follow > 0 {
                            found, entity := entity_get_by_id(particle.entity_kind_to_follow, particle.entity_id_to_follow);
                            if (found) {
                                particle.position.x = entity.pos.x + particle.entity_to_follow_pos_delta.x;
                                particle.position.y = entity.pos.y + particle.entity_to_follow_pos_delta.y;
                            } else {
                                print("WARN: Particle % was trying to reference entity % (kind %) that it's supposed to follow, but didn't find it. Destroying particle.\n", particle.id, particle.entity_id_to_follow, particle.entity_kind_to_follow);
                                array_add(*particle_ids_to_kill_this_frame, particle.id);
                            }
                        }
                        else if particle.follow_mouse {
                            particle.position = context.mouse_pos_in_world;
                        }
                        // Update orbital position
                        else if particle.orbital_period > 0 {
                            // PERF: Is this stupid to divide like this? Should I just store the increment?
                            angle_increment := 360 / particle.orbital_period;
                            particle.orbital_angle += angle_increment * context.dt_seconds;
                            if particle.orbital_angle > 360.0 then particle.orbital_angle -= 360.0; // Poor man's modulus...

                            particle.position.x = particle.orbital_center.x + particle.orbital_radius * cos(particle.orbital_angle);
                            particle.position.y = particle.orbital_center.y + particle.orbital_radius * sin(particle.orbital_angle);
                        }
                        else {
                            particle.position.x += particle.velocity.x * context.dt_seconds;
                            particle.position.y += particle.velocity.y * context.dt_seconds;
                            
                            particle.velocity.x += particle.acceleration.x;
                            particle.velocity.y += particle.acceleration.y;
                        }

                        // Update particle rotation
                        particle.rotation += particle.rotational_velocity * context.dt_seconds;
                    }

                    for particle_ids_to_kill_this_frame kill_particle_by_id(it);
                }
                UPDATE_PARTICLES :: true;
                #if UPDATE_PARTICLES update_particles();
            }
            panic_pause_is_active := context.game_state.panic_pause_timer_ms > 0 && context.game_state.panic_pause_timer_ms >= PANIC_PAUSE_COOLDOWN_MS - PANIC_PAUSE_DURATION_MS;
            if !panic_pause_is_active then update_panic_pausable_things();

            // Update alerts
            update_alerts :: () {
                alert_indices_to_remove_this_frame : [..] s64;
                alert_indices_to_remove_this_frame.allocator = temp;

                for *alert, i: alerts {
                    if alert.seen {
                        if alert.time_left_ms > 0 {
                            alert.time_left_ms -= xx (context.dt_seconds * 1000);
                        } else {
                            array_add(*alert_indices_to_remove_this_frame, i);
                        }
                    } else {
                        if (
                            alert.pos.x + TILEMAP_GENERAL_WORLD_WIDTH  * 0.5 > context.window_start.x &&
                            alert.pos.x - TILEMAP_GENERAL_WORLD_WIDTH  * 0.5 < context.window_end.x   &&
                            alert.pos.y - TILEMAP_GENERAL_WORLD_HEIGHT * 0.5 < context.window_end.y   &&
                            alert.pos.y + TILEMAP_GENERAL_WORLD_HEIGHT * 0.5 > context.window_start.y
                        ) {
                            alert.seen = true;
                        }
                    }
                }

                for alert_indices_to_remove_this_frame {
                    array_unordered_remove_by_index(*alerts, it);
                }
            }
            update_alerts();

            // Update alert banner text
            if context.game_state.alert_banner_text_ms > 0 {
                context.game_state.alert_banner_text_ms -=  xx (context.dt_seconds * 1000);
            } else {
                context.game_state.alert_banner_text_ms =  0;
                context.game_state.alert_banner_text = "";
            }
        }
        if context.metagame.state == .RUNNING then update_pausable_things();
    }
    update();

    //
    // Draw
    //
    draw :: () {
        derive_things_to_draw();

        BeginDrawing();

        // Render world
        BeginTextureMode(world_render_texture);

            ClearBackground(BEIGE);

            draw_world :: () {
                BeginMode2D(context.camera);
                defer EndMode2D();

                // First, draw base layer of dirt which is just one giant quad
                draw_base_dirt_layer :: () {
                    dest := Rectangle.{ 
                        0,
                        0,
                        xx (TILEMAP_GENERAL_WORLD_WIDTH  * context.world_cols),
                        xx (TILEMAP_GENERAL_WORLD_HEIGHT * context.world_rows),
                    };

                    if is_lod_close() || is_lod_normal() {
                        // This accomplishes the tiling effect when we sample the source
                        // with such a big triangle.
                        source := Rectangle.{ 
                            0, 
                            0, 
                            xx (TILEMAP_GENERAL_WORLD_WIDTH  * context.world_cols),
                            xx (TILEMAP_GENERAL_WORLD_HEIGHT * context.world_rows),
                        };

                        DrawTexturePro(dirt_texture, source, dest, Vector2.{0,0}, 0.0, WHITE);
                    } else {
                        DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_DIRT, dest, Vector2.{0,0}, 0.0, WHITE);
                    }
                }
                draw_base_dirt_layer();

                // Draw tiles
                draw_tiles :: () {
                    // Draw tiles base layer
                    draw_tiles_base_layer :: () {
                        for *tile: tiles_to_draw_this_frame {
                            tint := ifx tile_has_property(tile, .ENCASED) then DARKBROWN else WHITE;
                            tile_dest := get_world_rect_from_pos(tile.pos);

                            if is_lod_far() {
                                if #complete tile.type == {
                                    case .UNTOUCHED_DIRT; // Nothing to draw, we tile dirt on one texture in the background
                                    case .IRON;           // Iron is not on the base layer
                                    
                                    case .TOUCHED_DIRT; {
                                        DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_DIRT_GENERAL, tile_dest, Vector2.{0,0}, 0.0, tint);
                                    }

                                    case .MINED; {
                                        source := Rectangle.{
                                            xx (3 * TILEMAP_GENERAL_TILE_WIDTH),
                                            1 * TILEMAP_GENERAL_TILE_HEIGHT,
                                            TILEMAP_GENERAL_TILE_WIDTH,
                                            TILEMAP_GENERAL_TILE_HEIGHT,
                                        };

                                        DrawTexturePro(tilemap_texture_general, source, tile_dest, Vector2.{0,0}, 0.0, tint);
                                    }
                                    case .CAVE; {
                                        CAVE_SPRITE_SOURCE_ROW :: 2;
                                        CAVE_SPRITE_SOURCE_COL :: 9;

                                        source := Rectangle.{
                                            xx (CAVE_SPRITE_SOURCE_COL * TILEMAP_GENERAL_TILE_WIDTH),
                                            xx (CAVE_SPRITE_SOURCE_ROW * TILEMAP_GENERAL_TILE_HEIGHT),
                                            TILEMAP_GENERAL_TILE_WIDTH,
                                            TILEMAP_GENERAL_TILE_HEIGHT,
                                        };

                                        DrawTexturePro(tilemap_texture_general, source, tile_dest, Vector2.{0,0}, 0.0, tint);
                                    }
                                    case .OBSIDIAN; {
                                        DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_OBSIDIAN, tile_dest, Vector2.{0,0}, 0.0, tint);
                                    }
                                    case .WALL; {
                                        DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_WALL, tile_dest, Vector2.{0,0}, 0.0, tint);
                                    }
                                    case .HOLE; {
                                        DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_HOLE, tile_dest, Vector2.{0,0}, 0.0, tint);
                                    }
                                }
                            }
                            // Normal / close distance
                            else {
                                if #complete tile.type == {
                                    case .UNTOUCHED_DIRT; // Nothing to draw, we tile dirt on one texture in the background
                                    // TODO: maybe draw cracks based on health
                                    case .TOUCHED_DIRT; {
                                        DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_DIRT_GENERAL, tile_dest, Vector2.{0,0}, 0.0, tint);
                                    }
                                    case .MINED; {
                                        tile_column := tile.id % 3;
        
                                        source := Rectangle.{
                                            xx (tile_column * TILEMAP_GENERAL_TILE_WIDTH),
                                            1 * TILEMAP_GENERAL_TILE_HEIGHT,
                                            TILEMAP_GENERAL_TILE_WIDTH,
                                            TILEMAP_GENERAL_TILE_HEIGHT,
                                        };

                                        DrawTexturePro(tilemap_texture_general, source, tile_dest, Vector2.{0,0}, 0.0, tint);
                                    }
                                    case .CAVE; {
                                        CAVE_SPRITE_SOURCE_ROW :: 2;
                                        CAVE_SPRITE_SOURCE_COL :: 9;

                                        source := Rectangle.{
                                            xx (CAVE_SPRITE_SOURCE_COL * TILEMAP_GENERAL_TILE_WIDTH),
                                            xx (CAVE_SPRITE_SOURCE_ROW * TILEMAP_GENERAL_TILE_HEIGHT),
                                            TILEMAP_GENERAL_TILE_WIDTH,
                                            TILEMAP_GENERAL_TILE_HEIGHT,
                                        };

                                        DrawTexturePro(tilemap_texture_general, source, tile_dest, Vector2.{0,0}, 0.0, tint);
                                    }
                                    
                                    case .OBSIDIAN; {
                                        DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_OBSIDIAN, tile_dest, Vector2.{0,0}, 0.0, tint);
                                    }

                                    // Drawn on the top layer, so, nothing to do here while drawing the base layer.
                                    case .IRON;
                                    case .WALL;
                                    case .HOLE; 
                                }
                            }

                            // Draw tile properties (order matters here)
                            if tile.properties > 0 {
                                if is_lod_far() {
                                    if tile_has_property(tile, .OUTPOST_FLOOR) {
                                        DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_OUTPOST_FLOOR_FAR_LOD, tile_dest, Vector2.{0,0}, 0.0, tint);
                                    }

                                    if tile_has_property(tile, .HOME_BASE_FLOOR) {
                                        DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_HOME_BASE_FLOOR_FAR_LOD, tile_dest, Vector2.{0,0}, 0.0, tint);
                                    }

                                    if tile_has_property(tile, .WATER_STILL) {
                                        WATER_FAR_LOD_SPRITE_SOURCE_ROW :: 3;
                                        WATER_FAR_LOD_SPRITE_SOURCE_COL :: 9;

                                        source := Rectangle.{
                                            xx (WATER_FAR_LOD_SPRITE_SOURCE_COL * TILEMAP_GENERAL_TILE_WIDTH),
                                            xx (WATER_FAR_LOD_SPRITE_SOURCE_ROW * TILEMAP_GENERAL_TILE_HEIGHT),
                                            TILEMAP_GENERAL_TILE_WIDTH,
                                            TILEMAP_GENERAL_TILE_HEIGHT,
                                        };

                                        DrawTexturePro(tilemap_texture_general, source, tile_dest, Vector2.{0,0}, 0.0, tint);
                                    }

                                    if tile_has_property(tile, .WATER_FLOWING) {
                                        tile.animated_sprite.color = tint;

                                        sprite_draw( 
                                            tile.animated_sprite,
                                            tile.pos,
                                            TILEMAP_GENERAL_WORLD_WIDTH,
                                            TILEMAP_GENERAL_WORLD_HEIGHT,
                                            TILEMAP_GENERAL_TILE_WIDTH,
                                            TILEMAP_GENERAL_TILE_HEIGHT,
                                            false,
                                        );
                                    }

                                    if tile_has_property(tile, .LAVA_STILL) {
                                        LAVA_FAR_LOD_SPRITE_SOURCE_ROW :: 8;
                                        LAVA_FAR_LOD_SPRITE_SOURCE_COL :: 9;

                                        source := Rectangle.{
                                            xx (LAVA_FAR_LOD_SPRITE_SOURCE_COL * TILEMAP_GENERAL_TILE_WIDTH),
                                            xx (LAVA_FAR_LOD_SPRITE_SOURCE_ROW * TILEMAP_GENERAL_TILE_HEIGHT),
                                            TILEMAP_GENERAL_TILE_WIDTH,
                                            TILEMAP_GENERAL_TILE_HEIGHT,
                                        };

                                        DrawTexturePro(tilemap_texture_general, source, tile_dest, Vector2.{0,0}, 0.0, tint);
                                    }

                                    if tile_has_property(tile, .LAVA_FLOWING) {
                                        tile.animated_sprite.color = tint;

                                        sprite_draw(
                                            tile.animated_sprite,
                                            tile.pos,
                                            TILEMAP_GENERAL_WORLD_WIDTH,
                                            TILEMAP_GENERAL_WORLD_HEIGHT,
                                            TILEMAP_GENERAL_TILE_WIDTH,
                                            TILEMAP_GENERAL_TILE_HEIGHT,
                                            false,
                                        );
                                    }
                                } else {
                                    if tile_has_property(tile, .OUTPOST_FLOOR) {
                                        DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_OUTPOST_FLOOR, tile_dest, Vector2.{0,0}, 0.0, tint);
                                    }
                                    
                                    if tile_has_property(tile, .HOME_BASE_FLOOR) {
                                        neighbor_tile_north := get_neighbor_tile_id_by_direction(tile.id, .NORTH);
                                        neighbor_tile_south := get_neighbor_tile_id_by_direction(tile.id, .SOUTH);
                                        neighbor_tile_east  := get_neighbor_tile_id_by_direction(tile.id, .EAST);
                                        neighbor_tile_west  := get_neighbor_tile_id_by_direction(tile.id, .WEST);

                                        is_home_base_floor_north := is_tile_home_base_floor(neighbor_tile_north);
                                        is_home_base_floor_south := is_tile_home_base_floor(neighbor_tile_south);
                                        is_home_base_floor_east  := is_tile_home_base_floor(neighbor_tile_east);
                                        is_home_base_floor_west  := is_tile_home_base_floor(neighbor_tile_west);

                                        // Center
                                        if is_home_base_floor_north && is_home_base_floor_south && is_home_base_floor_east && is_home_base_floor_west {
                                            DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_HOME_BASE_FLOOR_CENTER, tile_dest, Vector2.{0,0}, 0.0, tint);
                                        }
                                        // North
                                        else if is_home_base_floor_south && is_home_base_floor_east && is_home_base_floor_west {
                                            DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_HOME_BASE_FLOOR_NORTH, tile_dest, Vector2.{0,0}, 0.0, tint);
                                        }
                                        // South
                                        else if is_home_base_floor_north && is_home_base_floor_east && is_home_base_floor_west {
                                            DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_HOME_BASE_FLOOR_SOUTH, tile_dest, Vector2.{0,0}, 0.0, tint);
                                        }
                                        // East
                                        else if is_home_base_floor_north && is_home_base_floor_south && is_home_base_floor_west {
                                            DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_HOME_BASE_FLOOR_EAST, tile_dest, Vector2.{0,0}, 0.0, tint);
                                        }
                                        // West
                                        else if is_home_base_floor_north && is_home_base_floor_south && is_home_base_floor_east {
                                            DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_HOME_BASE_FLOOR_WEST, tile_dest, Vector2.{0,0}, 0.0, tint);
                                        }
                                        // North west
                                        else if is_home_base_floor_south && is_home_base_floor_east {
                                            DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_HOME_BASE_FLOOR_NORTH_WEST, tile_dest, Vector2.{0,0}, 0.0, tint);
                                        }
                                        // North east
                                        else if is_home_base_floor_south && is_home_base_floor_west {
                                            DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_HOME_BASE_FLOOR_NORTH_EAST, tile_dest, Vector2.{0,0}, 0.0, tint);
                                        }
                                        // South west
                                        else if is_home_base_floor_north && is_home_base_floor_east {
                                            DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_HOME_BASE_FLOOR_SOUTH_WEST, tile_dest, Vector2.{0,0}, 0.0, tint);
                                        }
                                        // South east
                                        else if is_home_base_floor_north && is_home_base_floor_west {
                                            DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_HOME_BASE_FLOOR_SOUTH_EAST, tile_dest, Vector2.{0,0}, 0.0, tint);
                                        }
                                        else {
                                            assert_soft(false, "Encountered a home base floor tile % with some strange neighbors: %, %, %, %", tile.id, is_home_base_floor_north, is_home_base_floor_south, is_home_base_floor_east, is_home_base_floor_west);
                                        }   
                                    }

                                    if tile_has_property(tile, .WATER_STILL) {
                                        tile.animated_sprite.color = tint;

                                        sprite_draw(
                                            tile.animated_sprite,
                                            tile.pos,
                                            TILEMAP_GENERAL_WORLD_WIDTH,
                                            TILEMAP_GENERAL_WORLD_HEIGHT,
                                            TILEMAP_GENERAL_TILE_WIDTH,
                                            TILEMAP_GENERAL_TILE_HEIGHT,
                                            false,
                                        );
                                    }

                                    if tile_has_property(tile, .WATER_FLOWING) {
                                        tile.animated_sprite.color = tint;

                                        sprite_draw(
                                            tile.animated_sprite,
                                            tile.pos,
                                            TILEMAP_GENERAL_WORLD_WIDTH,
                                            TILEMAP_GENERAL_WORLD_HEIGHT,
                                            TILEMAP_GENERAL_TILE_WIDTH,
                                            TILEMAP_GENERAL_TILE_HEIGHT,
                                            false,
                                        );
                                    }

                                    if tile_has_property(tile, .LAVA_STILL) {
                                        source := Rectangle.{
                                            LAVA_SPRITE_SOURCE_COL * TILEMAP_GENERAL_TILE_WIDTH,
                                            LAVA_SPRITE_SOURCE_ROW * TILEMAP_GENERAL_TILE_HEIGHT,
                                            TILEMAP_GENERAL_TILE_WIDTH,
                                            TILEMAP_GENERAL_TILE_HEIGHT,
                                        };

                                        DrawTexturePro(tilemap_texture_general, source, tile_dest, Vector2.{0,0}, 0.0, tint);
                                    }

                                    if tile_has_property(tile, .LAVA_FLOWING) {
                                        tile.animated_sprite.color = tint;

                                        sprite_draw(
                                        tile.animated_sprite,
                                        tile.pos,
                                        TILEMAP_GENERAL_WORLD_WIDTH,
                                        TILEMAP_GENERAL_WORLD_HEIGHT,
                                        TILEMAP_GENERAL_TILE_WIDTH,
                                        TILEMAP_GENERAL_TILE_HEIGHT,
                                        false,
                                        );
                                    }
                                }

                                if tile_has_property(tile, .HAS_DYNAMITE) {
                                    DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_DYNAMITE, tile_dest, Vector2.{0,0}, 0.0, tint);
                                }

                                if tile_has_property(tile, .HAS_TREASURE) {
                                    DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_TREASURE, tile_dest, Vector2.{0,0}, 0.0, tint);
                                }

                                if context.metagame.debug_mode {
                                    real_pos := Vector2.{ tile.pos.x + TILEMAP_GENERAL_WORLD_WIDTH * 0.5, tile.pos.y + TILEMAP_GENERAL_WORLD_HEIGHT * 0.5 };

                                    if tile_has_property(tile, .WATER_WARNING) {
                                        DrawCircleV(real_pos, 4.0, WHITE);
                                        DrawCircleV(real_pos, 3.0, ORANGE);
                                    }

                                    if tile_has_property(tile, .LAVA_WARNING) {
                                        DrawCircleV(real_pos, 4.0, WHITE);
                                        DrawCircleV(real_pos, 3.0, ORANGE);
                                    }

                                    if tile_has_property(tile, .WATER_ALERT) {
                                        DrawCircleV(real_pos, 4.0, WHITE);
                                        DrawCircleV(real_pos, 3.0, RED);
                                    }

                                    if tile_has_property(tile, .LAVA_ALERT) {
                                        DrawCircleV(real_pos, 4.0, WHITE);
                                        DrawCircleV(real_pos, 3.0, RED);
                                    }
                                }
                            }
                        }
                    }
                    draw_tiles_base_layer();
                    
                    
                    DRAW_TRENCHES :: true;
                    #if DRAW_TRENCHES draw_trenches :: () {
                        if is_lod_close() || is_lod_normal() {
                            for tile: tiles_to_draw_this_frame {
                                if !does_tile_type_render_trenches(tile.type) continue;

                                if tile.trench_directions_sides > 0 then draw_trench_sides(tile);
                            }

                            for tile: tiles_to_draw_this_frame {
                                if !does_tile_type_render_trenches(tile.type) continue;

                                if tile.trench_directions_corners_mostly_crust  > 0 then draw_trench_corners_mostly_crust(tile);
                                if tile.trench_directions_corners_mostly_dirt   > 0 then draw_trench_corners_mostly_dirt(tile);
                                if tile.trench_directions_corners_special_crust > 0 then draw_trench_corners_special_crust(tile);
                            }
                        }
                    }
                    draw_trenches();

                    // Draw tiles top layer
                    draw_tiles_top_layer :: () {
                        for tile: tiles_to_draw_this_frame {
                            tile_dest := get_world_rect_from_pos(tile.pos);

                            if is_lod_far() {
                                if #complete tile.type == {
                                    case .UNTOUCHED_DIRT;
                                    case .TOUCHED_DIRT;
                                    case .MINED;
                                    case .CAVE;
                                    case .OBSIDIAN;
                                    case .HOLE; // TODO?
                                    case .WALL; // TODO?
                                    case .IRON; DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_IRON_ORE_FAR, tile_dest, Vector2.{0,0}, 0.0, WHITE);
                                }
                            }
                            // if is_lod_close() || is_lod_normal()
                            else  {
                                if #complete tile.type == {
                                    case .UNTOUCHED_DIRT;
                                    case .TOUCHED_DIRT;
                                    case .MINED;
                                    case .CAVE;
                                    case .OBSIDIAN;
                                    case .HOLE; {
                                        DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_HOLE, tile_dest, Vector2.{0,0}, 0.0, WHITE);
                                    }

                                    case .WALL; {
                                        DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_WALL, tile_dest, Vector2.{0,0}, 0.0, WHITE);
                                    }

                                    case .IRON; {
                                        DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_IRON_ORE_CLOSE, tile_dest, Vector2.{0,0}, 0.0, WHITE);
                                    }
                                }
                            }
                             
                        }
                    }
                    draw_tiles_top_layer();
                }
                DRAW_TILES :: true;
                #if DRAW_TILES then draw_tiles();

                // Draw outposts
                draw_outposts :: () {
                    for outpost: outposts_to_draw_this_frame {
                        dest := Rectangle.{
                            outpost.pos.x, outpost.pos.y, TILEMAP_GENERAL_WORLD_WIDTH * 3, TILEMAP_GENERAL_WORLD_HEIGHT * 3,
                        };

                        if outpost.is_home_base {
                            DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_HOME_BASE, dest, Vector2.{0,0}, 0.0, WHITE);
                        } else {
                            DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_OUTPOST, dest, Vector2.{0,0}, 0.0, Color.{ 255, 255, 255, xx (255 * outpost.build_completion_percentage) });
                        }
                    }
                }
                DRAW_OUTPOSTS :: true;
                #if DRAW_OUTPOSTS then draw_outposts();

                // Draw paths
                draw_paths :: () {
                    if context.game_state.controls_state_this_frame.drawing_path {
                        if path_being_traced_1.start_tile_id > 0 draw_path(path_being_traced_1);
                        if path_being_traced_2.start_tile_id > 0 draw_path(path_being_traced_2);
                    }

                    for path: paths_to_draw_this_frame draw_path(path);
                }
                draw_paths();

                // Draw the little rings / circles below units that make them visually contrasted relative to their surroundings.
                // This has to be drawn separately from the unit drawing loops like "draw_dwarves" and "draw_goblins" because of
                // z-ordering. Namely, the rings must be below all units to look correct. Even though logically units can only be
                // on one tile at a time, their sprites do overlap while going between tiles.
                draw_unit_rings :: () {
                    source_rect: Rectangle;

                    for dwarf: dwarves_to_draw_this_frame {
                        if is_lod_far() {
                            if #complete dwarf.dwarf_type == {
                                case .MINER;   source_rect = DWARF_MINER_DROP_SHADOW_FAR_SOURCE_RECT;
                                case .WARRIOR; source_rect = DWARF_WARRIOR_DROP_SHADOW_FAR_SOURCE_RECT;
                            }
                            dest := get_world_rect_from_pos(dwarf.pos);

                            DrawTexturePro(tilemap_texture_general, source_rect, dest, Vector2.{0,0}, 0.0, WHITE);
                        }
                        else if is_lod_normal() || is_lod_close() {
                            if is_lod_normal() {
                                if #complete dwarf.dwarf_type == {
                                    case .MINER;   source_rect = DWARF_MINER_DROP_SHADOW_FAR_SOURCE_RECT;
                                    case .WARRIOR; source_rect = DWARF_WARRIOR_DROP_SHADOW_FAR_SOURCE_RECT;
                                }
                                dest := get_world_rect_from_pos(dwarf.pos);
                                DrawTexturePro(tilemap_texture_general, source_rect, dest, Vector2.{0,0}, 0.0, WHITE);
                            } else {
                                if #complete dwarf.dwarf_type == {
                                    case .MINER;   source_rect = DWARF_MINER_DROP_SHADOW_CLOSE_SOURCE_RECT;
                                    case .WARRIOR; source_rect = DWARF_WARRIOR_DROP_SHADOW_CLOSE_SOURCE_RECT;
                                }
                                dest := get_world_rect_from_pos(dwarf.pos);
                                DrawTexturePro(tilemap_texture_general, source_rect, dest, Vector2.{0,0}, 0.0, WHITE);
                            }
                        }
                        else {
                            assert(false, "Weird lod");
                        }
                    }

                    for goblin: goblins_to_draw_this_frame {
                        if is_lod_far() {
                            source_rect := GOBLIN_DROP_SHADOW_FAR_SOURCE_RECT;
                            dest_rect   := get_world_rect_from_pos(goblin.pos);

                            DrawTexturePro(tilemap_texture_general, source_rect, dest_rect, Vector2.{0,0}, 0.0, WHITE);
                        }
                        else if is_lod_normal() {
                            source_rect := GOBLIN_DROP_SHADOW_FAR_SOURCE_RECT;
                            dest_rect   := get_world_rect_from_pos(goblin.pos);

                            DrawTexturePro(tilemap_texture_general, source_rect, dest_rect, Vector2.{0,0}, 0.0, WHITE);
                        }
                        else if is_lod_close() {
                            source_rect := GOBLIN_DROP_SHADOW_CLOSE_SOURCE_RECT;
                            dest_rect   := get_world_rect_from_pos(goblin.pos);
                            
                            DrawTexturePro(tilemap_texture_general, source_rect, dest_rect, Vector2.{0,0}, 0.0, WHITE);
                        }
                        else {
                            assert(false, "Got weird lod");
                        }
                    }
                }
                draw_unit_rings();

                // Draw dwarves
                draw_dwarves :: () {
                    for dwarf: dwarves_to_draw_this_frame {
                        source_rect : Rectangle;

                        if is_lod_normal() || is_lod_close() {
                            // PERF: would it be faster to store the active index?
                            found := false;
                            for anim: dwarf.animations {
                                if !anim.active continue;
                                found = true;

                                sprite_dest := Vector2.{
                                    dwarf.pos.x - TILEMAP_DWARF_MINER_TILE_PADDING_X,
                                    dwarf.pos.y - TILEMAP_DWARF_MINER_TILE_PADDING_Y,
                                };

                                sprite_draw( 
                                    anim,
                                    sprite_dest,
                                    xx ifx dwarf.dwarf_type == .MINER then TILEMAP_DWARF_MINER_WORLD_WIDTH  else TILEMAP_DWARF_WARRIOR_WORLD_WIDTH,
                                    xx ifx dwarf.dwarf_type == .MINER then TILEMAP_DWARF_MINER_WORLD_HEIGHT else TILEMAP_DWARF_WARRIOR_WORLD_HEIGHT,
                                    ifx dwarf.dwarf_type == .MINER then TILEMAP_DWARF_MINER_TILE_WIDTH  else TILEMAP_DWARF_WARRIOR_TILE_WIDTH,
                                    ifx dwarf.dwarf_type == .MINER then TILEMAP_DWARF_MINER_TILE_HEIGHT else TILEMAP_DWARF_WARRIOR_TILE_HEIGHT,
                                    dwarf.is_facing_left,
                                    0.5,
                                    0.666667,
                                );
                            }
                            assert_soft(found, "Dwarf % had no animation active\n", dwarf.id);
                        }

                        if context.metagame.debug_mode then draw_path_from_all_tile_ids(dwarf.tile_ids_on_path);
                    }
                }
                draw_dwarves();

                // Draw goblins
                draw_goblins :: () {
                    for goblin: goblins_to_draw_this_frame {
                        found := false;
                        for anim: goblin.animations {
                            if !anim.active continue;
                            found = true;

                            sprite_dest := Vector2.{
                                goblin.pos.x - TILEMAP_GOBLIN_TILE_PADDING_X,
                                goblin.pos.y - TILEMAP_GOBLIN_TILE_PADDING_Y,
                            };

                            sprite_draw(
                                anim,
                                sprite_dest,
                                xx TILEMAP_GOBLIN_WORLD_WIDTH,
                                xx TILEMAP_GOBLIN_WORLD_HEIGHT,
                                TILEMAP_GOBLIN_TILE_WIDTH,
                                TILEMAP_GOBLIN_TILE_HEIGHT,
                                goblin.is_facing_left,
                            );
                        }
                        assert_soft(found, "Goblin % had no animation active\n", goblin.id);
                    }
                }
                draw_goblins();

                // Draw shamans
                draw_shamans :: () {
                    for shaman: shamans_to_draw_this_frame {
                        found := false;
                        for anim: shaman.animations {
                            if !anim.active continue;
                            found = true;

                            sprite_dest := Vector2.{
                                shaman.pos.x - 2 * TILEMAP_SHAMAN_TILE_PADDING_X,
                                shaman.pos.y - 2 * TILEMAP_SHAMAN_TILE_PADDING_Y,
                            };

                            shaman_tile_id := get_tile_id_by_pos(shaman.pos);

                            tile_id_to_damage_1: s32;
                            tile_id_to_damage_2: s32;

                            if shaman.direction == {
                                case .NORTH;
                                    tile_id_to_damage_1 = shaman_tile_id - cast(s32) context.world_cols;
                                    tile_id_to_damage_2 = tile_id_to_damage_1 + 1;

                                case .SOUTH;
                                    tile_id_to_damage_1 = shaman_tile_id + cast(s32) (2 * context.world_cols);
                                    tile_id_to_damage_2 = tile_id_to_damage_1 + 1;

                                case .EAST;
                                    tile_id_to_damage_1 = shaman_tile_id + 2;
                                    tile_id_to_damage_2 = tile_id_to_damage_1 + cast(s32) context.world_cols;

                                case .WEST;
                                    tile_id_to_damage_1 = shaman_tile_id - 1;
                                    tile_id_to_damage_2 = tile_id_to_damage_1 + cast(s32) context.world_cols;
                            }

                            tile_pos_to_damage_1 := get_tile_pos_by_id(tile_id_to_damage_1);
                            tile_pos_to_damage_2 := get_tile_pos_by_id(tile_id_to_damage_2);

                            tile_center_pos_to_damage_1 := get_rect_center(get_world_rect_from_pos(tile_pos_to_damage_1));
                            tile_center_pos_to_damage_2 := get_rect_center(get_world_rect_from_pos(tile_pos_to_damage_2));

                            if context.metagame.debug_mode {
                                DrawCircleV(tile_center_pos_to_damage_1, 3.0, RED);
                                DrawCircleV(tile_center_pos_to_damage_2, 3.0, RED);
                            }

                            sprite_draw(
                                anim,
                                sprite_dest,
                                xx TILEMAP_SHAMAN_WORLD_WIDTH_SCALED,
                                xx TILEMAP_SHAMAN_WORLD_HEIGHT_SCALED,
                                TILEMAP_SHAMAN_TILE_WIDTH,
                                TILEMAP_SHAMAN_TILE_HEIGHT,
                                shaman.is_facing_left,

                            );
                        }
                        assert(found, "Shaman % had no animation active\n", shaman.id);
                    }
                }
                draw_shamans();

                // Draw spider queens
                draw_spider_queens :: () {
                    for spider_queen: spider_queens_to_draw_this_frame {
                        found := false;
                        for anim: spider_queen.animations {
                            if !anim.active continue;
                            found = true;

                            sprite_dest := Vector2.{
                                spider_queen.pos.x - TILEMAP_SPIDER_QUEEN_TILE_PADDING_X,
                                spider_queen.pos.y - TILEMAP_SPIDER_QUEEN_TILE_PADDING_Y,
                            };

                            tile_ids_to_damage := spider_queen_get_tile_ids_to_damage(spider_queen, spider_queen.direction);

                            tile_center_positions_to_damage: [..] Vector2;
                            for tile_ids_to_damage array_add(*tile_center_positions_to_damage,  get_rect_center(get_world_rect_from_pos(get_tile_pos_by_id(it))));
                            if context.metagame.debug_mode {
                                for tile_center_positions_to_damage DrawCircleV(it, 3.0, RED);
                            }

                            sprite_draw(
                                anim,
                                sprite_dest,
                                xx TILEMAP_SPIDER_QUEEN_WORLD_WIDTH_SCALED,
                                xx TILEMAP_SPIDER_QUEEN_WORLD_HEIGHT_SCALED,
                                TILEMAP_SPIDER_QUEEN_TILE_WIDTH,
                                TILEMAP_SPIDER_QUEEN_TILE_HEIGHT,
                                spider_queen.is_facing_left,

                            );
                        }
                        assert(found, "Spider queen % had no animation active\n", spider_queen.id);
                    }
                }
                draw_spider_queens();

                // Draw spiders
                draw_spiders :: () {
                    // TODO: I feel like this all needs to be DRY'd up
                    for spider: spiders_to_draw_this_frame {
                        found := false;
                        for anim: spider.animations {
                            if !anim.active continue;
                            found = true;

                            sprite_dest := Vector2.{
                                spider.pos.x - TILEMAP_SPIDER_TILE_PADDING_X,
                                spider.pos.y - TILEMAP_SPIDER_TILE_PADDING_Y,
                            };

                            sprite_draw(
                                anim,
                                sprite_dest,
                                xx TILEMAP_SPIDER_WORLD_WIDTH_SCALED,
                                xx TILEMAP_SPIDER_WORLD_HEIGHT_SCALED,
                                TILEMAP_SPIDER_TILE_WIDTH,
                                TILEMAP_SPIDER_TILE_HEIGHT,
                                spider.is_facing_left,

                            );
                        }
                        assert(found, "Spider % had no animation active\n", spider.id);
                    }
                }
                draw_spiders();

                // Draw hovered tile / onion skins
                draw_hovered_tile_or_onion_skins :: () {
                    hovered_tile_rect := get_tile_rect_that_pos_is_within(get_world_width(), get_world_height(), TILEMAP_GENERAL_WORLD_WIDTH, TILEMAP_GENERAL_WORLD_HEIGHT, context.mouse_pos_in_world);
                    hovered_tile_id := get_tile_id_by_pos(get_rect_pos(hovered_tile_rect));

                    if context.game_state.control_mode == .ADD_OUTPOST {
                        is_valid_placement, is_too_expensive, top_left_tile_id := get_outpost_placement(hovered_tile_id);
                        top_left_tile_pos_of_onion_skin := get_tile_pos_by_id(top_left_tile_id);

                        onion_skin_rect := Rectangle.{
                            top_left_tile_pos_of_onion_skin.x,
                            top_left_tile_pos_of_onion_skin.y,
                            TILEMAP_GENERAL_WORLD_WIDTH  * 7,
                            TILEMAP_GENERAL_WORLD_HEIGHT * 7,
                        };

                        // PERF: texture
                        DrawRectangleRec(onion_skin_rect, ifx is_valid_placement then TRANSPARENT_GREEN else TRANSPARENT_RED);

                        // Now that the onion skin is drawn, we want to also draw the outpost.
                        outpost_step_1_tile_id := get_neighbor_tile_id_by_direction(hovered_tile_id, .NORTH_WEST);
                        top_left_tile_id_outpost := get_neighbor_tile_id_by_direction(outpost_step_1_tile_id, .NORTH);
                        top_left_tile_pos_outpost := get_tile_pos_by_id(top_left_tile_id_outpost); 

                        outpost_dest_rect := Rectangle.{
                            top_left_tile_pos_outpost.x,
                            top_left_tile_pos_outpost.y,
                            TILEMAP_GENERAL_WORLD_WIDTH  * 3,
                            TILEMAP_GENERAL_WORLD_HEIGHT * 3,
                        };

                        DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_OUTPOST, outpost_dest_rect, Vector2.{0,0}, 0.0, TRANSPARENT_WHITE);

                        if !is_valid_placement && is_too_expensive {
                            top_left_tile_rect_outpost := get_world_rect_from_pos(top_left_tile_pos_outpost);
                            DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_TOO_EXPENSIVE, top_left_tile_rect_outpost, Vector2.{0,0}, 0.0, TRANSPARENT_WHITE);
                        }
                    } else {
                        hovering_over_shaman, shaman := table_find(*tile_ids_to_shamans, hovered_tile_id);
                        hovering_over_spider_queen, spider_queen := table_find(*tile_ids_to_spider_queens, hovered_tile_id);
                        hovering_over_outpost, outpost := table_find(*tile_ids_to_outposts, hovered_tile_id);

                        if hovering_over_outpost {
                            outpost_dest_rect := entity_get_rect(outpost);

                            DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_OUTLINE_3_BY_3, outpost_dest_rect, Vector2.{0,0}, 0.0, GREEN);
                        }
                        else if hovering_over_shaman {
                            shaman_dest_rect := entity_get_rect(shaman);

                            DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_OUTLINE_2_BY_2, shaman_dest_rect, Vector2.{0,0}, 0.0, RED);
                        }
                        else if hovering_over_spider_queen {
                            spider_queen_dest_rect := entity_get_rect(spider_queen);

                            DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_OUTLINE_4_BY_3, spider_queen_dest_rect, Vector2.{0,0}, 0.0, RED);
                        }
                        else {
                            // TODO: red over enemies and such
                            DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_OUTLINE_1_BY_1, hovered_tile_rect, Vector2.{0,0}, 0.0, GREEN);
                        }
                    }
                }
                draw_hovered_tile_or_onion_skins();

                // Draw particles
                draw_particles :: () {
                    for particles_to_draw_this_frame draw_particle(it);
                }
                DRAW_PARTICLES :: true;
                #if DRAW_PARTICLES then draw_particles();

                DRAW_CHUNK_OUTLINES :: true;
                #if DRAW_CHUNK_OUTLINES then {
                    if context.metagame.debug_mode {
                        for chunk: chunks {
                            DrawRectangleLinesEx(chunk.rect, 5.0, SKYBLUE);
                        }
                    }
                }
            }
            draw_world();

        EndTextureMode();

        // Render lightmap
        DRAW_LIGHT_MAP :: true;
        #if DRAW_LIGHT_MAP then {
        BeginTextureMode(lightmap_render_texture);

            ClearBackground(Color.{ 145, 148, 160, 255 });

            BeginMode2D(context.camera);

                // Add all entity lights together
                BeginBlendMode(.BLEND_ADDITIVE);

                    draw_tile_lights :: () {
                        // Draw iron ore lights
                        for tile_index: tile_indices_to_draw_this_frame_iron_ore {
                            tile := context.tiles[tile_index];
                            tile_rect   := get_world_rect_from_pos(tile.pos);
                            tile_center := get_rect_center(tile_rect);

                            // TODO: pulsating light
                            radius := 50.0;

                            draw_light_circle_gradient(tile_center, radius, Color.{ PURPLE.r, PURPLE.g, PURPLE.b, 128 });
                        }
                    }
                    DRAW_TILE_LIGHTS :: true;
                    #if DRAW_TILE_LIGHTS then draw_tile_lights();

                    // TODO: only do this for drawable entities
                    draw_entity_lights :: () {
                        for dwarf: dwarves {
                            center := Vector2.{
                                dwarf.pos.x + TILEMAP_GENERAL_TILE_WIDTH * 0.5,
                                dwarf.pos.y + TILEMAP_GENERAL_TILE_HEIGHT * 0.5,
                            };

                            radius := get_light_radius(100.0, dwarf.flame_flicker_sample_index);

                            draw_light_circles(center, radius, Color.{ 255, 255, 190, 170 });
                        }

                        for goblin: goblins {
                            center := Vector2.{
                                goblin.pos.x + TILEMAP_GENERAL_TILE_WIDTH * 0.5,
                                goblin.pos.y + TILEMAP_GENERAL_TILE_HEIGHT * 0.5,
                            };

                            draw_light_circle_gradient(
                                center,
                                100.0,
                                Color.{ 50, 240, 50, 255 }
                            );
                        }

                        for outpost: outposts {
                            center := Vector2.{
                                outpost.pos.x + TILEMAP_GENERAL_TILE_WIDTH * 1.5,
                                outpost.pos.y + TILEMAP_GENERAL_TILE_HEIGHT * 1.5,
                            };

                            draw_light_circle_gradient(
                                center,
                                320.0,
                                Color.{ 255, 175, 105, xx (160 * outpost.build_completion_percentage) }
                            );
                        }

                        for shaman: shamans {
                            center := Vector2.{
                                shaman.pos.x + TILEMAP_GENERAL_TILE_WIDTH * 1.0,
                                shaman.pos.y + TILEMAP_GENERAL_TILE_HEIGHT * 1.0,
                            };

                            draw_light_circle_gradient(
                                center,
                                210.0,
                                Color.{ 255, 45, 50, 255 }
                            );
                            draw_light_circle_gradient(
                                center,
                                210.0,
                                Color.{ 255, 45, 50, 255 }
                            );
                        }

                        for spider_queen: spider_queens {
                            center := Vector2.{
                                spider_queen.pos.x + TILEMAP_GENERAL_TILE_WIDTH * 1.0,
                                spider_queen.pos.y + TILEMAP_GENERAL_TILE_HEIGHT * 1.0,
                            };

                            draw_light_circle_gradient(
                                center,
                                210.0,
                                Color.{ 25, 45, 250, 255 }
                            );
                        }

                        for spider: spiders {
                            center := Vector2.{
                                spider.pos.x + TILEMAP_GENERAL_TILE_WIDTH * 1.0,
                                spider.pos.y + TILEMAP_GENERAL_TILE_HEIGHT * 1.0,
                            };

                            draw_light_circle_gradient(
                                center,
                                210.0,
                                Color.{ 25, 45, 250, 255 }
                            );
                        }
                    }
                    DRAW_ENTITY_LIGHTS :: true;
                    #if DRAW_ENTITY_LIGHTS then draw_entity_lights();

                EndBlendMode();

            EndMode2D();

        EndTextureMode();
        }

        // Combine the world and lightmap
        world_source := Rectangle.{
            0,
            0,
            xx world_render_texture.texture.width,
            xx -world_render_texture.texture.height,
        };

        DrawTextureRec(
            world_render_texture.texture,
            world_source,
            Vector2.{ 0, 0 },
            WHITE
        );

        #if DRAW_LIGHT_MAP then {
            lightmap_source := Rectangle.{
                0,
                0,
                xx (lightmap_render_texture.texture.width * 4),
                xx (-lightmap_render_texture.texture.height * 4),
            };
        
            // Multiply the world by the lightmap
            BeginBlendMode(.BLEND_MULTIPLIED);

                DrawTextureRec(
                    lightmap_render_texture.texture,
                    lightmap_source,
                    Vector2.{ 0, 0 },
                    WHITE
                );

            EndBlendMode();
        }

        // Draw UI
        draw_ui :: () {
            // Draw warnings
            for dwarf: dwarves {
                if dwarf.state == .FIRED_BY_CANNON continue;
                // Draw warnings onscreen
                draw_warnings_onscreen :: (dwarf: Dwarf) {
                    dwarf_tile_id := entity_get_canonical_tile_id(dwarf);

                    dest     := get_world_rect_from_pos(dwarf.pos);
                    dest_pos := Vector2.{ dest.x, dest.y };
                    radius   := 30.0;
                    center   := GetWorldToScreen2D(Vector2.{ dest_pos.x + TILEMAP_GENERAL_WORLD_WIDTH * 0.5, dest_pos.y + TILEMAP_GENERAL_WORLD_HEIGHT * 0.5 }, context.camera);

                    dwarf_is_getting_dangerously_close_to_water := is_tile_warning_water(dwarf_tile_id);
                    if dwarf_is_getting_dangerously_close_to_water {
                        DrawRing(center, radius, radius + 3.0, 0, 360, 0, ORANGE);
                    }
                    
                    dwarf_is_getting_dangerously_close_to_lava := is_tile_warning_lava(dwarf_tile_id);
                    if dwarf_is_getting_dangerously_close_to_lava {
                        DrawRing(center, radius, radius + 3.0, 0, 360, 0, ORANGE);
                    }
                }
                draw_warnings_onscreen(dwarf);

                // Draw warnings offscreen
                draw_warnings_offscreen :: (dwarf: Dwarf) {
                    dwarf_center  := get_rect_center(get_world_rect_from_pos(dwarf.pos));
                    dwarf_tile_id := get_tile_id_by_pos(dwarf_center);

                    // If the dwarf is on screen, then there's nothing to do.
                    if (
                        dwarf_center.x + TILEMAP_GENERAL_WORLD_WIDTH  * 0.5 > context.window_start.x &&
                        dwarf_center.x - TILEMAP_GENERAL_WORLD_WIDTH  * 0.5 < context.window_end.x   &&
                        dwarf_center.y - TILEMAP_GENERAL_WORLD_HEIGHT * 0.5 < context.window_end.y   &&
                        dwarf_center.y + TILEMAP_GENERAL_WORLD_HEIGHT * 0.5 > context.window_start.y
                    ) {
                        return;
                    }

                    draw_warning_rings_if_necessary(dwarf_center, .WATER);
                    draw_warning_rings_if_necessary(dwarf_center, .LAVA);
                }
                draw_warnings_onscreen(dwarf);
            }

            // Draw outpost menus
            for *outpost: outposts {
                if outpost.is_menu_open {
                    outpost_rect_in_ui_space := get_outpost_menu_rect_in_ui_space(outpost);

                    DrawTexturePro(
                        tilemap_texture_general,
                        TILEMAP_SOURCE_RECT_OUTPOST_MENU_3_BY_3,
                        outpost_rect_in_ui_space,
                        Vector2.{ 0, 0 },
                        0.0,
                        WHITE
                    );

                    // Draw outpost menu spawn miners button 
                    if !outpost.is_home_base {
                        outpost_menu_swawn_miners_button_rect := Rectangle.{
                            outpost_rect_in_ui_space.x + TILEMAP_GENERAL_WORLD_WIDTH * 3,
                            outpost_rect_in_ui_space.y,
                            TILEMAP_GENERAL_WORLD_WIDTH * 2,
                            TILEMAP_GENERAL_WORLD_HEIGHT * 2,
                        };

                        outpost_menu_spawn_miners_button_is_hovered := CheckCollisionPointRec(context.mouse_pos_in_ui, outpost_menu_swawn_miners_button_rect);
                        outpost_menu_spawn_miners_button_was_held_down := outpost_menu_spawn_miners_button_is_hovered && context.game_state.controls_state_prev_frame.select_is_held_down;
                        outpost_menu_spawn_miners_button_is_held_down := outpost_menu_spawn_miners_button_is_hovered && context.game_state.controls_state_this_frame.select_is_held_down;
                        outpost_menu_spawn_miners_button_is_selected := outpost_menu_spawn_miners_button_was_held_down && !outpost_menu_spawn_miners_button_is_held_down;

                        tint : Color;
                        if outpost.is_menu_enabled {
                            if outpost_menu_spawn_miners_button_is_held_down {
                                if outpost.is_spawning_miners {
                                    tint = GRAY;
                                } else {
                                    tint = BEIGE;
                                }  
                            }
                            else if outpost_menu_spawn_miners_button_is_hovered {
                                if outpost.is_spawning_miners {
                                    tint = GOLD;
                                } else {
                                    tint = LIGHTGRAY;
                                }
                            }
                            else {
                                if outpost.is_spawning_miners {
                                    tint = YELLOW;
                                } else {
                                    tint = WHITE;
                                }
                            }
                        } else {
                            tint = WHITE;
                        }

                        if outpost_menu_spawn_miners_button_is_selected && outpost.is_menu_enabled {
                            outpost.is_spawning_miners = !outpost.is_spawning_miners;
                        }

                        DrawTexturePro(
                            tilemap_texture_general,
                            TILEMAP_SOURCE_RECT_OUTPOST_MENU_SPAWN_MINERS,
                            outpost_menu_swawn_miners_button_rect,
                            Vector2.{ 0, 0 },
                            0.0,
                            tint
                        );
                    }

                    // Draw outpost menu spawn warrior button 
                    {
                        outpost_menu_swawn_warrior_button_rect := Rectangle.{
                            outpost_rect_in_ui_space.x,
                            outpost_rect_in_ui_space.y,
                            TILEMAP_GENERAL_WORLD_WIDTH * 2,
                            TILEMAP_GENERAL_WORLD_HEIGHT * 2,
                        };

                        outpost_menu_spawn_warrior_button_is_hovered := CheckCollisionPointRec(context.mouse_pos_in_ui, outpost_menu_swawn_warrior_button_rect);
                        outpost_menu_spawn_warrior_button_was_held_down := outpost_menu_spawn_warrior_button_is_hovered && context.game_state.controls_state_prev_frame.select_is_held_down;
                        outpost_menu_spawn_warrior_button_is_held_down := outpost_menu_spawn_warrior_button_is_hovered && context.game_state.controls_state_this_frame.select_is_held_down;
                        outpost_menu_spawn_warrior_button_is_selected := outpost_menu_spawn_warrior_button_was_held_down && !outpost_menu_spawn_warrior_button_is_held_down;

                        tint : Color;
                        if outpost.is_menu_enabled {
                            if outpost_menu_spawn_warrior_button_is_held_down {
                                tint = BEIGE;  
                            }
                            else if outpost_menu_spawn_warrior_button_is_hovered {
                                tint = LIGHTGRAY;
                            }
                            else {
                                tint = WHITE;
                            }
                        } else {
                            tint = WHITE;
                        }

                        // TODO: limit to 4 (or 8 for home base)
                        if outpost_menu_spawn_warrior_button_is_selected  && outpost.is_menu_enabled {
                            gold_cost := 50;
                            if (context.metagame.debug_mode || context.game_state.gold >= gold_cost) && outpost.dwarf_warrior_ids.count < 4 {
                                spawned_warrior := create_dwarf(outpost.pos, .WARRIOR, gold_cost);
                                array_add(*outpost.dwarf_warrior_ids, spawned_warrior.id);
                            }
                        }

                        DrawTexturePro(
                            tilemap_texture_general,
                            TILEMAP_SOURCE_RECT_OUTPOST_MENU_SPAWN_WARRIOR,
                            outpost_menu_swawn_warrior_button_rect,
                            Vector2.{ 0, 0 },
                            0.0,
                            tint
                        );
                    }

                    // Draw outpost menu cannon button 
                    if !outpost.is_home_base {
                        outpost_menu_cannon_button_rect := Rectangle.{
                            outpost_rect_in_ui_space.x,
                            outpost_rect_in_ui_space.y  + TILEMAP_GENERAL_WORLD_WIDTH * 3,
                            TILEMAP_GENERAL_WORLD_WIDTH * 2,
                            TILEMAP_GENERAL_WORLD_HEIGHT * 2,
                        };

                        outpost_menu_cannon_button_is_hovered  := CheckCollisionPointRec(context.mouse_pos_in_ui, outpost_menu_cannon_button_rect);
                        outpost_menu_cannon_button_is_selected := outpost_menu_cannon_button_is_hovered && context.game_state.controls_state_prev_frame.select_is_pressed_once;
                        outpost_menu_cannon_button_is_held_down  := outpost_menu_cannon_button_is_hovered && context.game_state.controls_state_this_frame.select_is_held_down;

                        tint : Color;
                        if outpost.is_menu_enabled {
                            if outpost_menu_cannon_button_is_hovered {
                                tint = LIGHTGRAY;
                            }
                            else {
                                tint = WHITE;
                            }
                        } else {
                            tint = WHITE;
                        }

                        if outpost_menu_cannon_button_is_selected && outpost.cannon_perimeter_particle_ids.count == 0 && outpost.is_menu_enabled {
                            angle_in_radians := 0.0;
                            RADIUS :: TILEMAP_GENERAL_TILE_WIDTH * 50;
                            ANGLE_NUDGE :: TAU * 0.005;

                            orbital_center := Vector2.{
                                outpost.pos.x + TILEMAP_GENERAL_TILE_WIDTH  * 1.5,
                                outpost.pos.y + TILEMAP_GENERAL_TILE_HEIGHT * 1.5,
                            };

                            // Spawn the particles for the perimeter outline
                            for 0..199 {
                                particle := particle_create_cannon_perimeter(angle_in_radians, orbital_center, RADIUS);
                                array_add(*outpost.cannon_perimeter_particle_ids, particle.id);
                                angle_in_radians += ANGLE_NUDGE;
                            }
                            
                            // Spawn the particle that follows the mouse around
                            mouse_particle := particle_create_cannon_perimeter_mouse();
                            array_add(*outpost.cannon_perimeter_particle_ids, mouse_particle.id);

                            outpost.is_menu_open = false;
                            outpost.is_menu_enabled = false;
                        }

                        DrawTexturePro(
                            tilemap_texture_general,
                            TILEMAP_SOURCE_RECT_OUTPOST_MENU_CANNON,
                            outpost_menu_cannon_button_rect,
                            Vector2.{ 0, 0 },
                            0.0,
                            tint
                        );
                    }
                }
            }

            // Draw alerts
            for alert: alerts {
                radius := 30.0;
                center := Vector2.{ alert.pos.x + TILEMAP_GENERAL_WORLD_WIDTH * 0.5, alert.pos.y + TILEMAP_GENERAL_WORLD_HEIGHT * 0.5 };

                if (
                    center.x + TILEMAP_GENERAL_WORLD_WIDTH  * 0.5 > context.window_start.x &&
                    center.x - TILEMAP_GENERAL_WORLD_WIDTH  * 0.5 < context.window_end.x   &&
                    center.y - TILEMAP_GENERAL_WORLD_HEIGHT * 0.5 < context.window_end.y   &&
                    center.y + TILEMAP_GENERAL_WORLD_HEIGHT * 0.5 > context.window_start.y
                ) {
                    DrawRing(GetWorldToScreen2D(center, context.camera), radius, radius + 3.0, 0, 360, 0, alert.color);
                } else {
                    draw_offscreen_notification(center, false, alert.color);
                }
            }
            
            // Draw alert banner text
            if context.game_state.alert_banner_text_ms > 0 {
                assert(context.game_state.alert_banner_text.count > 0, "Tried drawing alert banner text but found no string to draw.");

                FONT_SIZE :: 56;
                draw_outlined_text(
                    to_c_string(context.game_state.alert_banner_text),
                    xx (GetScreenWidth() * 0.5 - MeasureText(to_c_string(context.game_state.alert_banner_text),
                    FONT_SIZE) * 0.5), 20, FONT_SIZE, context.game_state.alert_banner_text_color, 3, WHITE);
            }

            // Draw path being drawn cost
            if context.game_state.controls_state_this_frame.drawing_path && context.metagame.state.RUNNING {
                gold_cost := get_path_cost(path_being_traced_1) + get_path_cost(path_being_traced_2);
                pos := Vector2.{ context.mouse_pos_in_ui.x, context.mouse_pos_in_ui.y - PARTICLE_SIZE_IN_UI };

                draw_path_cost_particle(pos, gold_cost);
            }

            DEBUG_TEXT_X :: 10;
            debug_text_y : s32 = 10;

            if context.metagame.debug_mode {
                DrawFPS(DEBUG_TEXT_X, read_then_increment(*debug_text_y, INCREMENT_Y));

                DrawText(tprint("dwarf count: %\0", dwarves.count).data, DEBUG_TEXT_X, read_then_increment(*debug_text_y, INCREMENT_Y), 12, WHITE);

                // Draw hovered tile
                {
                    hovered_tile_rect := get_tile_rect_that_pos_is_within(get_world_width(), get_world_height(), TILEMAP_GENERAL_WORLD_WIDTH, TILEMAP_GENERAL_WORLD_HEIGHT, context.mouse_pos_in_world);
                    found_tile, tile_id := find_tile_id_by_pos(get_rect_pos(hovered_tile_rect));
                    if found_tile {
                        tile_isnt_dirt, tile_index := table_find(*context.tile_ids_to_index, tile_id);
                        if tile_isnt_dirt {
                            tile := context.tiles[tile_index];
                            debug_with_raylib_draw_text(tile, DEBUG_TEXT_X, *debug_text_y);
                        }
                    }
                }

                {
                    // TODO: somehow make this generated or automatic
                    //
                    // Draw hovered dwarf
                    for dwarf: dwarves {
                        if CheckCollisionPointRec(context.mouse_pos_in_world, Rectangle.{ dwarf.pos.x, dwarf.pos.y, TILEMAP_GENERAL_WORLD_WIDTH, TILEMAP_GENERAL_WORLD_HEIGHT }) {
                            debug_with_raylib_draw_text(dwarf, 10, *debug_text_y);
                        }
                    }
                    
                    for goblin: goblins {
                        if CheckCollisionPointRec(context.mouse_pos_in_world, Rectangle.{ goblin.pos.x, goblin.pos.y, TILEMAP_GENERAL_WORLD_WIDTH, TILEMAP_GENERAL_WORLD_HEIGHT }) {
                            debug_with_raylib_draw_text(goblin, 10, *debug_text_y);
                        }
                    }

                    for outpost: outposts_to_draw_this_frame {
                        if context.metagame.debug_mode {
                            if CheckCollisionPointRec(context.mouse_pos_in_world, Rectangle.{ outpost.pos.x, outpost.pos.y, TILEMAP_OUTPOST_WORLD_WIDTH, TILEMAP_OUTPOST_WORLD_HEIGHT }) {
                                debug_with_raylib_draw_text(outpost, 10, *debug_text_y);
                            }
                        }
                    }

                    for shaman: shamans_to_draw_this_frame {
                        if context.metagame.debug_mode {
                            if CheckCollisionPointRec(context.mouse_pos_in_world, Rectangle.{ shaman.pos.x, shaman.pos.y, TILEMAP_SHAMAN_WORLD_WIDTH, TILEMAP_SHAMAN_WORLD_HEIGHT }) {
                                debug_with_raylib_draw_text(shaman, 10, *debug_text_y);
                            }
                        }
                    }

                    for spider_queen: spider_queens_to_draw_this_frame {
                        if context.metagame.debug_mode {
                            if CheckCollisionPointRec(context.mouse_pos_in_world, Rectangle.{ spider_queen.pos.x, spider_queen.pos.y, TILEMAP_SPIDER_QUEEN_WORLD_WIDTH, TILEMAP_SPIDER_QUEEN_WORLD_HEIGHT }) {
                                debug_with_raylib_draw_text(spider_queen, 10, *debug_text_y);
                            }
                        }
                    }

                    for spider: spiders_to_draw_this_frame {
                        if context.metagame.debug_mode {
                            if CheckCollisionPointRec(context.mouse_pos_in_world, Rectangle.{ spider.pos.x, spider.pos.y, TILEMAP_GENERAL_WORLD_WIDTH, TILEMAP_GENERAL_WORLD_HEIGHT }) {
                                debug_with_raylib_draw_text(spider, 10, *debug_text_y);
                            }
                        }
                    }
                }
            }

            // Draw HUD
            DRAW_HUD :: true;
            #if DRAW_HUD {
                // Draw information
                {
                    HUD_INFO_FONT_SIZE     :: 18;
                    HUD_INFO_PADDING       :: 10;
                    HUD_INFO_SEGMENT_COUNT :: 7;
                    HUD_INFO_SEGMENT_WIDTH := GetScreenWidth() / HUD_INFO_SEGMENT_COUNT;
                    HUD_INFO_INCREMENT_X   := HUD_INFO_SEGMENT_WIDTH;
                    hud_info_x             := HUD_INFO_SEGMENT_WIDTH;
                    
                    time_remaining_seconds := context.game_state.time_remaining_ms / 1000;
                    time_remaining_minutes := time_remaining_seconds / 60;

                    draw_outlined_text(
                        tprint("Miner dwarves: %\0", context.dwarf_miner_count).data,
                        xx (read_then_increment(*hud_info_x, HUD_INFO_INCREMENT_X) + HUD_INFO_PADDING), xx (HUD_INFO_PADDING), HUD_INFO_FONT_SIZE, WHITE, 1, BLACK
                    );
                    draw_outlined_text(
                        tprint("Warrior dwarves: %\0", context.dwarf_warrior_count).data,
                        xx (read_then_increment(*hud_info_x, HUD_INFO_INCREMENT_X) + HUD_INFO_PADDING), xx (HUD_INFO_PADDING), HUD_INFO_FONT_SIZE, WHITE, 1, BLACK
                    );
                    draw_outlined_text(
                        tprint("Gold: %\0", context.game_state.gold).data,
                        xx (read_then_increment(*hud_info_x, HUD_INFO_INCREMENT_X) + HUD_INFO_PADDING), xx (HUD_INFO_PADDING), HUD_INFO_FONT_SIZE, WHITE, 1, BLACK
                    );
                    draw_outlined_text(
                        tprint("Points: %\0", context.game_state.points).data,
                        xx (read_then_increment(*hud_info_x, HUD_INFO_INCREMENT_X) + HUD_INFO_PADDING), xx (HUD_INFO_PADDING), HUD_INFO_FONT_SIZE, WHITE, 1, BLACK
                    );
                    draw_outlined_text(
                        tprint("%min %sec\0", time_remaining_minutes, time_remaining_seconds % 60).data,
                        xx (read_then_increment(*hud_info_x, HUD_INFO_INCREMENT_X) + HUD_INFO_PADDING), xx (HUD_INFO_PADDING), HUD_INFO_FONT_SIZE, WHITE, 1, BLACK
                    );
                }

                // Draw controls
                {
                    HUD_CONTROLS_PADDING       :: 10;
                    HUD_CONTROLS_SEGMENT_COUNT :: 10;
                    HUD_CONTROLS_SEGMENT_WIDTH := GetScreenWidth() / HUD_CONTROLS_SEGMENT_COUNT;
                    HUD_CONTROLS_INCREMENT_X   := HUD_CONTROLS_SEGMENT_WIDTH;
                    HUD_CONTROLS_GAP_X         :: 10;
                    HUD_CONTROLS_HEIGHT        :: 50;
                    hud_controls_x             := HUD_CONTROLS_SEGMENT_WIDTH;
                    HUD_CONTROLS_LABEL_Y       := GetScreenHeight()    - HUD_CONTROLS_PADDING * 2;
                    HUD_CONTROLS_Y             := HUD_CONTROLS_LABEL_Y - HUD_CONTROLS_HEIGHT;

                    draw_hud_control :: (control: Control) -> dest_recangle: Rectangle, is_hovered: bool #expand {
                        DrawText(
                            binding_to_readable_name_cstr(control.bindings[0]),
                            xx (hud_controls_x + HUD_CONTROLS_PADDING), xx (HUD_CONTROLS_LABEL_Y), 18, WHITE
                        );

                        dest_rectangle := Rectangle.{
                            xx read_then_increment(*`hud_controls_x, HUD_CONTROLS_INCREMENT_X),
                            xx HUD_CONTROLS_Y,
                            xx HUD_CONTROLS_HEIGHT,
                            xx HUD_CONTROLS_HEIGHT,
                        };

                        is_hovered := false;

                        if CheckCollisionPointRec(context.mouse_pos_in_ui, dest_rectangle) {
                            is_hovered = true;

                            // TODO: isn't this really bad to mutate state in the draw part or whatever?
                            if context.game_state.controls_state_this_frame.select_is_pressed_once {
                                has_control_mode := (
                                    control.id == context.metagame.controls.select.id ||                 
                                    control.id == context.metagame.controls.toggle_outpost_mode.id ||       
                                    control.id == context.metagame.controls.toggle_dynamite_mode.id ||   
                                    control.id == context.metagame.controls.toggle_obsidian_mode.id ||   
                                    control.id == context.metagame.controls.toggle_wall_mode.id ||       
                                    control.id == context.metagame.controls.toggle_remove_mode.id
                                );

                                if has_control_mode {
                                    context.game_state.control_mode = get_control_mode_from_control(control);
                                }

                                if control.id == context.metagame.controls.panic_pause.id {
                                    if context.game_state.panic_pause_timer_ms <= 0 {
                                        context.game_state.panic_pause_timer_ms = PANIC_PAUSE_COOLDOWN_MS;
                                    }
                                }
                            }

                            if context.game_state.controls_state_this_frame.select_is_held_down {
                                if control.id == context.metagame.controls.fast_forward.id {
                                    context.game_state.controls_state_this_frame.fast_forward = true;
                                }
                            }
                        }

                        return dest_rectangle, is_hovered;
                    }

                    draw_control_tooltip_text :: (control: Control, rect: Rectangle, gold_cost := 0) {
                        GuiSetStyle(xx GuiControl.DEFAULT, xx GuiDefaultProperty.TEXT_SIZE, 6);
                        GuiSetStyle(xx GuiControl.TEXTBOX, xx GuiControlProperty.TEXT_COLOR_NORMAL, ColorToInt(WHITE));
                        GuiSetStyle(xx GuiControl.TEXTBOX, xx GuiTextBoxProperty.TEXT_READONLY, 1);
                        GuiSetStyle(xx GuiControl.DEFAULT, xx GuiDefaultProperty.TEXT_WRAP_MODE, xx GuiTextWrapMode.TEXT_WRAP_WORD);
                        GuiSetStyle(xx GuiControl.DEFAULT, xx GuiDefaultProperty.TEXT_ALIGNMENT_VERTICAL, xx GuiTextAlignmentVertical.TEXT_ALIGN_TOP);

                        if gold_cost > 0 {
                            GuiTextBox(rect, tprint("%\n\nGold cost: %\0", control.tooltip_text, gold_cost).data, xx control.tooltip_text.count, false);
                        } else {
                            GuiTextBox(rect, tprint("%\0", control.tooltip_text).data, xx control.tooltip_text.count, false);
                        }

                        GuiSetStyle(xx GuiControl.DEFAULT, xx GuiDefaultProperty.TEXT_SIZE, 10);
                        GuiSetStyle(xx GuiControl.DEFAULT, xx GuiDefaultProperty.TEXT_ALIGNMENT_VERTICAL, xx GuiTextAlignmentVertical.TEXT_ALIGN_MIDDLE);
                        GuiSetStyle(xx GuiControl.DEFAULT, xx GuiDefaultProperty.TEXT_WRAP_MODE, xx GuiTextWrapMode.TEXT_WRAP_NONE);
                        GuiSetStyle(xx GuiControl.TEXTBOX, xx GuiTextBoxProperty.TEXT_READONLY, 0);
                    }

                    draw_hud_control_icon :: (control: Control, icon_source_rect: Rectangle, gold_cost := 0) #expand {
                        dest_rect, is_hovered := draw_hud_control(control);

                        DrawTexturePro(tilemap_texture_general, icon_source_rect, dest_rect, Vector2.{0,0}, 0.0, WHITE);

                        if is_hovered {
                            DrawText(tprint("%\0", control.name).data, xx (context.mouse_pos_in_ui.x), xx (context.mouse_pos_in_ui.y - HUD_CONTROLS_PADDING), 18, WHITE);
                            
                            tooltip_rect := Rectangle.{ dest_rect.x, dest_rect.y - dest_rect.height * 3, dest_rect.width * 6, dest_rect.height * 3 };
                            draw_control_tooltip_text(control, tooltip_rect, gold_cost);
                        }
                    }

                    draw_hud_control_icon(context.metagame.controls.toggle_remove_mode, TILEMAP_SOURCE_RECT_REMOVE);
                    draw_hud_control_icon(context.metagame.controls.toggle_dynamite_mode, TILEMAP_SOURCE_RECT_DYNAMITE, GOLD_COST_DYNAMITE);
                    draw_hud_control_icon(context.metagame.controls.toggle_outpost_mode, TILEMAP_SOURCE_RECT_OUTPOST, GOLD_COST_OUTPOST);
                    draw_hud_control_icon(context.metagame.controls.toggle_wall_mode, TILEMAP_SOURCE_RECT_WALL, GOLD_COST_WALL);
                    draw_hud_control_icon(context.metagame.controls.toggle_obsidian_mode, TILEMAP_SOURCE_RECT_OBSIDIAN, GOLD_COST_OBSIDIAN);
                    draw_hud_control_icon(context.metagame.controls.panic_pause, TILEMAP_SOURCE_RECT_OBSIDIAN);
                    draw_hud_control_icon(context.metagame.controls.fast_forward, TILEMAP_SOURCE_RECT_OBSIDIAN);
                }
            }

            // Draw menus
            if #complete context.metagame.state == {
                case .RUNNING; // no op

                case .PAUSED;
                    PAUSED_TEXT :: "PAUSED";
                    PAUSED_FONT_SIZE :: 56;
                    DrawText(PAUSED_TEXT, xx (GetScreenWidth() * 0.5 - MeasureText(PAUSED_TEXT, PAUSED_FONT_SIZE) * 0.5), 20, PAUSED_FONT_SIZE, WHITE);

                    if #complete context.metagame.pause_state == {
                        case .MENU;
                            // Button shared sizing stuff
                            pause_menu_button_width  := GetScreenWidth()  * 0.15;
                            pause_menu_button_height := GetScreenHeight() * 0.10;

                            pause_menu_button_margin :: 20;
                            pause_menu_button_gap    :: 10;

                            // TODO: would be cool to generate this constant at compile time somehow
                            PAUSE_MENU_BUTTON_COUNT :: 4;

                            get_pause_button_rectangle :: (button_gap: int, pause_button_y: float, button_width: float, button_height: float) -> Rectangle {
                                // TODO: use existing stuff here
                                return Rectangle.{
                                    GetScreenWidth() * 0.5 - button_width * 0.5,
                                    pause_button_y,
                                    button_width,
                                    button_height
                                };
                            }

                            pause_menu_button_y := GetScreenHeight() * 0.5 - (PAUSE_MENU_BUTTON_COUNT * 0.5 * pause_menu_button_height) - (PAUSE_MENU_BUTTON_COUNT * 0.5 - 0.5) * pause_menu_button_gap;

                            // TODO: DRY these up

                            // Resume button
                            {
                                defer pause_menu_button_y += pause_menu_button_height + pause_menu_button_gap;

                                resume_button := get_pause_button_rectangle(pause_menu_button_gap, pause_menu_button_y, pause_menu_button_width, pause_menu_button_height);

                                clicked := GuiButton(resume_button, "RESUME");

                                if clicked then context.metagame.state = .RUNNING;
                            }

                            // Options button
                            {
                                defer pause_menu_button_y += pause_menu_button_height + pause_menu_button_gap;

                                options_button := get_pause_button_rectangle(pause_menu_button_gap, pause_menu_button_y, pause_menu_button_width, pause_menu_button_height);

                                clicked := GuiButton(options_button, "OPTIONS");

                                if clicked then context.metagame.pause_state = .OPTIONS;
                            }

                            // Main menu button
                            {
                                defer pause_menu_button_y += pause_menu_button_height + pause_menu_button_gap;

                                main_menu_button := get_pause_button_rectangle(pause_menu_button_gap, pause_menu_button_y, pause_menu_button_width, pause_menu_button_height);

                                clicked := GuiButton(main_menu_button, "MAIN MENU");

                                if clicked {
                                    context.metagame.state            = .RUNNING;
                                    context.metagame.thing_running    = .MAIN_MENU;
                                    context.metagame.main_menu_screen = .ROOT;
                                    context.metagame.initialized      = false;
                                }
                            }

                            // Quit to desktop button
                            {
                                defer pause_menu_button_y += pause_menu_button_height + pause_menu_button_gap;

                                quit_button := get_pause_button_rectangle(pause_menu_button_gap, pause_menu_button_y, pause_menu_button_width, pause_menu_button_height);

                                clicked := GuiButton(quit_button, "QUIT");

                                if clicked then context.metagame.should_quit_game = true;
                            }

                        case .OPTIONS;
                            OPTIONS_HEADER_FONT_SIZE :: 40;
                    
                            ACTION_COLUMN_X     : s32 = xx (GetScreenWidth() * 0);
                            BIND_ONE_COLUMN_X   := GetScreenWidth() * 0.25;
                            BIND_TWO_COLUMN_X   := GetScreenWidth() * 0.50;
                            BIND_THREE_COLUMN_X := GetScreenWidth() * 0.75;

                            OPTIONS_HEADER_Y :: 75;

                            // Options menu headers
                            {
                                DrawText("ACTION", ACTION_COLUMN_X, OPTIONS_HEADER_Y, OPTIONS_HEADER_FONT_SIZE, WHITE);
                                DrawText("BIND ONE", xx BIND_ONE_COLUMN_X, OPTIONS_HEADER_Y, OPTIONS_HEADER_FONT_SIZE, WHITE);
                                DrawText("BIND TWO", xx BIND_TWO_COLUMN_X, OPTIONS_HEADER_Y, OPTIONS_HEADER_FONT_SIZE, WHITE);
                                DrawText("BIND THREE", xx BIND_THREE_COLUMN_X, OPTIONS_HEADER_Y, OPTIONS_HEADER_FONT_SIZE, WHITE);
                            }

                            // Option menu rows
                            {
                                OPTIONS_Y_INCREMENT :: 65;
                                options_row_y : float32 = OPTIONS_HEADER_Y + OPTIONS_Y_INCREMENT;

                                OPTIONS_ROW_FONT_SIZE : s32 : xx (OPTIONS_HEADER_FONT_SIZE * 0.75);
                                
                                BIND_BUTTON_WIDTH  := GetScreenWidth() * 0.25;
                                BIND_BUTTON_HEIGHT := BIND_BUTTON_WIDTH * 0.15;

                                keybind_row :: (control: *Control) #expand {
                                    DrawText(to_c_string(control.name), `ACTION_COLUMN_X, xx `options_row_y, `OPTIONS_ROW_FONT_SIZE, WHITE);

                                    binding_one_current   := binding_to_readable_name_cstr(control.bindings[0]);
                                    binding_two_current   := binding_to_readable_name_cstr(control.bindings[1]);
                                    binding_three_current := binding_to_readable_name_cstr(control.bindings[2]);

                                    binding_one_clicked   := GuiButton(Rectangle.{ `BIND_ONE_COLUMN_X,   `options_row_y, `BIND_BUTTON_WIDTH, `BIND_BUTTON_HEIGHT }, binding_one_current);
                                    binding_two_clicked   := GuiButton(Rectangle.{ `BIND_TWO_COLUMN_X,   `options_row_y, `BIND_BUTTON_WIDTH, `BIND_BUTTON_HEIGHT }, binding_two_current);
                                    binding_three_clicked := GuiButton(Rectangle.{ `BIND_THREE_COLUMN_X, `options_row_y, `BIND_BUTTON_WIDTH, `BIND_BUTTON_HEIGHT }, binding_three_current);

                                    if binding_one_clicked   control.bindings[0].is_being_rebound = !control.bindings[0].is_being_rebound;
                                    if binding_two_clicked   control.bindings[1].is_being_rebound = !control.bindings[1].is_being_rebound;
                                    if binding_three_clicked control.bindings[2].is_being_rebound = !control.bindings[2].is_being_rebound;  

                                    binding_index_currently_being_rebound := -1;
                                    if control.bindings[0].is_being_rebound binding_index_currently_being_rebound = 0;
                                    if control.bindings[1].is_being_rebound binding_index_currently_being_rebound = 1;
                                    if control.bindings[2].is_being_rebound binding_index_currently_being_rebound = 2;

                                    if binding_index_currently_being_rebound > -1 {
                                        // NOTE: usually you have GetKeyPressed in a queue because there can be multiple keys
                                        // pressed per frame. Here, we just take the first one and call it a day.
                                        key_pressed := GetKeyPressed();
                                        
                                        if key_pressed {
                                            control.bindings[binding_index_currently_being_rebound].type  = KeyboardKey;
                                            control.bindings[binding_index_currently_being_rebound].value = key_pressed;
                                            control.bindings[binding_index_currently_being_rebound].is_being_rebound = false;
                                        } else {
                                            mouse_value : s32 = -1;
                                            // TODO: can't I use type_info here or something
                                            //
                                            // Intentionally leaving out MOUSE_BUTTON_LEFT, I don't think we ever want to rebind that.
                                            if IsMouseButtonPressed(.MOUSE_BUTTON_RIGHT)   mouse_value = 1;
                                            if IsMouseButtonPressed(.MOUSE_BUTTON_MIDDLE)  mouse_value = 2;
                                            if IsMouseButtonPressed(.MOUSE_BUTTON_SIDE)    mouse_value = 3;
                                            if IsMouseButtonPressed(.MOUSE_BUTTON_EXTRA)   mouse_value = 4;
                                            if IsMouseButtonPressed(.MOUSE_BUTTON_FORWARD) mouse_value = 5;
                                            if IsMouseButtonPressed(.MOUSE_BUTTON_BACK)    mouse_value = 6;

                                            if mouse_value > -1 {
                                                control.bindings[binding_index_currently_being_rebound].type  = MouseButton;
                                                control.bindings[binding_index_currently_being_rebound].value = mouse_value;
                                                control.bindings[binding_index_currently_being_rebound].is_being_rebound = false;
                                            }
                                        }
                                    }

                                    `options_row_y += `OPTIONS_Y_INCREMENT;
                                }

                                keybind_row(*(context.metagame.controls).toggle_outpost_mode);
                                keybind_row(*(context.metagame.controls).toggle_dynamite_mode);
                                keybind_row(*(context.metagame.controls).toggle_obsidian_mode);
                                keybind_row(*(context.metagame.controls).toggle_wall_mode);
                                keybind_row(*(context.metagame.controls).drag_camera);
                                keybind_row(*(context.metagame.controls).move_camera_up);
                                keybind_row(*(context.metagame.controls).move_camera_down);
                                keybind_row(*(context.metagame.controls).move_camera_left);
                                keybind_row(*(context.metagame.controls).move_camera_right);
                                keybind_row(*(context.metagame.controls).toggle_remove_mode);
                                keybind_row(*(context.metagame.controls).panic_pause);
                                keybind_row(*(context.metagame.controls).fast_forward);
                            }
                    }

                case .GAME_OVER;
                    TEXT :: "GAME OVER";
                    FONT_SIZE :: 56;
                    DrawText(TEXT, xx (GetScreenWidth() * 0.5 - MeasureText(TEXT, FONT_SIZE) * 0.5), 20, FONT_SIZE, WHITE);
                    if #complete context.metagame.game_over_state == {
                        case .MENU;
                            // Button shared sizing stuff
                            game_over_menu_button_width  := GetScreenWidth()  * 0.15;
                            game_over_menu_button_height := GetScreenHeight() * 0.10;

                            game_over_menu_button_margin :: 20;
                            game_over_menu_button_gap    :: 10;

                            GAME_OVER_MENU_BUTTON_COUNT :: 4;

                            get_game_over_button_rectangle :: (button_gap: int, button_y: float, button_width: float, button_height: float) -> Rectangle {
                                // TODO: use existing stuff here
                                return Rectangle.{
                                    GetScreenWidth() * 0.5 - button_width * 0.5,
                                    button_y,
                                    button_width,
                                    button_height
                                };
                            }

                            game_over_menu_button_y := GetScreenHeight() * 0.5 - (GAME_OVER_MENU_BUTTON_COUNT * 0.5 * game_over_menu_button_height) - (GAME_OVER_MENU_BUTTON_COUNT * 0.5 - 0.5) * game_over_menu_button_gap;

                            // TODO: DRY these up

                            // Look around button
                            {
                                defer game_over_menu_button_y += game_over_menu_button_height + game_over_menu_button_gap;

                                look_around_button := get_game_over_button_rectangle(game_over_menu_button_gap, game_over_menu_button_y, game_over_menu_button_width, game_over_menu_button_height);

                                clicked := GuiButton(look_around_button, "LOOK AROUND");

                                if clicked then context.metagame.game_over_state = .LOOK_AROUND;
                            }

                            // Restart button
                            {
                                defer game_over_menu_button_y += game_over_menu_button_height + game_over_menu_button_gap;

                                restart_button := get_game_over_button_rectangle(game_over_menu_button_gap, game_over_menu_button_y, game_over_menu_button_width, game_over_menu_button_height);

                                clicked := GuiButton(restart_button, "RESTART");

                                if clicked then initialize_round();
                            }

                            // Main menu button
                            {
                                defer game_over_menu_button_y += game_over_menu_button_height + game_over_menu_button_gap;

                                main_menu_button := get_game_over_button_rectangle(game_over_menu_button_gap, game_over_menu_button_y, game_over_menu_button_width, game_over_menu_button_height);

                                clicked := GuiButton(main_menu_button, "MAIN MENU");

                                if clicked {
                                    // TODO
                                }
                            }

                            // Quit to desktop button
                            {
                                defer game_over_menu_button_y += game_over_menu_button_height + game_over_menu_button_gap;

                                quit_button := get_game_over_button_rectangle(game_over_menu_button_gap, game_over_menu_button_y, game_over_menu_button_width, game_over_menu_button_height);

                                clicked := GuiButton(quit_button, "QUIT");

                                if clicked then context.metagame.should_quit_game = true;
                            }
                        
                        case .LOOK_AROUND; // Don't render anything
                    }       
            }

            // Draw control mode cursor icon
            cursor_mode_icon_rect := Rectangle.{ context.mouse_pos_in_ui.x + 15, context.mouse_pos_in_ui.y + 15, 40, 40 };

            if #complete context.game_state.control_mode == {
                case .NORMAL;       // no op
                case .ADD_OUTPOST;  DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_OUTPOST, cursor_mode_icon_rect, Vector2.{0,0}, 0.0, WHITE);
                case .ADD_DYNAMITE; DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_DYNAMITE, cursor_mode_icon_rect, Vector2.{0,0}, 0.0, WHITE);
                case .ADD_OBSIDIAN; DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_OBSIDIAN, cursor_mode_icon_rect, Vector2.{0,0}, 0.0, WHITE);
                case .ADD_WALL;     DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_WALL, cursor_mode_icon_rect, Vector2.{0,0}, 0.0, WHITE);
                case .REMOVE;       DrawTexturePro(tilemap_texture_general, TILEMAP_SOURCE_RECT_REMOVE, cursor_mode_icon_rect, Vector2.{0,0}, 0.0, WHITE);
            }
        }
        DRAW_UI :: true;
        #if DRAW_UI then draw_ui();

        EndDrawing();
    }
    draw();
}

draw_light_circles :: (
    center: Vector2,
    radius: float32,
    color: Color,
) {
    DrawCircleV(center, radius, color);

    slightly_darker_color := Color.{
        color.r,
        color.g,
        color.b,
        color.a / 4,
    };

    DrawRing(center, radius - 1, radius + radius * 0.25, 0, 360, 20, slightly_darker_color);
}

draw_light_circle_gradient :: (
    center: Vector2,
    radius: float32,
    color: Color
) {
    edge_color := Color.{
        color.r,
        color.g,
        color.b,
        0,
    };

    DrawCircleGradient(xx center.x, xx center.y, radius, color, edge_color);
}

entity_set_attack_animation_based_on_direction :: (entity: *$T/interface Moveable)
{
    entity_kind := entity_get_kind_from_type(entity.type);
    if #complete entity_kind == {
        case .Shaman;
            if entity.direction == {
                case .NORTH; entity_set_active_animation(entity, xx ShamanAnimation.ATTACK_UP);
                case .SOUTH; entity_set_active_animation(entity, xx ShamanAnimation.ATTACK_DOWN);
                case .EAST;  entity_set_active_animation(entity, xx ShamanAnimation.ATTACK_SIDE);
                case .WEST;  entity_set_active_animation(entity, xx ShamanAnimation.ATTACK_SIDE);
                case; assert_soft(false, "Expected entity % to be facing a cardinal direction, but found its direction to be %\n", entity.id, entity.direction);
            }
        case .SpiderQueen;
            if entity.direction == {
                case .NORTH; entity_set_active_animation(entity, xx SpiderQueenAnimation.ATTACK_UP);
                case .SOUTH; entity_set_active_animation(entity, xx SpiderQueenAnimation.ATTACK_DOWN);
                case .EAST;  entity_set_active_animation(entity, xx SpiderQueenAnimation.ATTACK_SIDE);
                case .WEST;  entity_set_active_animation(entity, xx SpiderQueenAnimation.ATTACK_SIDE);
                case; assert_soft(false, "Expected entity % to be facing a cardinal direction, but found its direction to be %\n", entity.id, entity.direction);
            }
        case .Spider;
            if entity.direction == {
                case .NORTH; entity_set_active_animation(entity, xx SpiderAnimation.ATTACK_UP);
                case .SOUTH; entity_set_active_animation(entity, xx SpiderAnimation.ATTACK_DOWN);
                case .EAST;  entity_set_active_animation(entity, xx SpiderAnimation.ATTACK_SIDE);
                case .WEST;  entity_set_active_animation(entity, xx SpiderAnimation.ATTACK_SIDE);
                case; assert_soft(false, "Expected entity % to be facing a cardinal direction, but found its direction to be %\n", entity.id, entity.direction);
            }
        case .Dwarf;
            dwarf := cast(*Dwarf) entity;
            if #complete dwarf.dwarf_type == {
                case .MINER;
                    if dwarf.direction == {
                        case .NORTH; entity_set_active_animation(entity, xx DwarfAnimationMiner.MINE_UP);
                        case .SOUTH; entity_set_active_animation(entity, xx DwarfAnimationMiner.MINE_DOWN);
                        case .EAST;  entity_set_active_animation(entity, xx DwarfAnimationMiner.MINE_SIDE);
                        case .WEST;  entity_set_active_animation(entity, xx DwarfAnimationMiner.MINE_SIDE);
                        case; assert_soft(false, "Expected entity % to be facing a cardinal direction, but found its direction to be %\n", entity.id, entity.direction);
                    }
                case .WARRIOR;
                    if entity.direction == {
                        case .NORTH; entity_set_active_animation(entity, xx DwarfAnimationWarrior.ATTACK_UP);
                        case .SOUTH; entity_set_active_animation(entity, xx DwarfAnimationWarrior.ATTACK_DOWN);
                        case .EAST;  entity_set_active_animation(entity, xx DwarfAnimationWarrior.ATTACK_SIDE);
                        case .WEST;  entity_set_active_animation(entity, xx DwarfAnimationWarrior.ATTACK_SIDE);
                        case; assert_soft(false, "Expected entity % to be facing a cardinal direction, but found its direction to be %\n", entity.id, entity.direction);
                    }
            }
        case .Goblin;
            entity_set_active_animation(entity, xx GoblinAnimation.ATTACK);
            // if entity.direction == {
            //     case .NORTH; entity_set_active_animation(goblin, xx GoblinAnimation.ATTACK);
            //     case .SOUTH; entity_set_active_animation(goblin, xx GoblinAnimation.ATTACK);
            //     case .EAST;  entity_set_active_animation(goblin, xx GoblinAnimation.ATTACK);
            //     case .WEST;  entity_set_active_animation(goblin, xx GoblinAnimation.ATTACK);
            //     case; assert_soft(false, "Expected shaman % to be facing a cardinal direction, but found its direction to be %\n", entity.id, entity.direction);
            // }
        case .Outpost;
            assert(false, "Tried to set Outpost % attack direction", entity.id);
    }
}

try_to_play_sound :: (sound_effect_type: SoundEffectType, duck_music: bool) -> played_sound: bool {
    if sound_effect_currently_playing_counts[sound_effect_type] < sound_effect_maximums[sound_effect_type] {
        sound := sounds[sound_effect_type];
        sound_effect_currently_playing_counts[sound_effect_type] += 1;

        array_add(*sound_effects_currently_playing, SoundEffect.{
            increment_then_read(*sound_effect_id_counter),
            sound_effect_type,
            sound_get_duration_ms(sound),
            duck_music,
        });
        
        if duck_music {
            SetMusicVolume(context.metagame.music_currently_playing, MUSIC_DUCK_VOLUME);
        }
        
        PlaySound(sound);
        
        return true;
    }
    return false;
}

get_available_tiles_for_plague :: (starting_tile_id: s32, desired_depth: int) -> available_tile_ids: [..] s32 {
    available_tile_ids: [..] s32;
    available_tile_ids.allocator = temp;

    top_left_tile_id := starting_tile_id;
    for 0..desired_depth {
        top_left_tile_id = get_neighbor_tile_id_by_direction(top_left_tile_id, .NORTH_WEST);
    }
    for row: 0..25 {
        for col: 0..25 {
            tile_id := cast(s32) (top_left_tile_id + col + context.world_cols * row);
            tile := get_tile_by_id(tile_id);
            entities_on_tile := get_entities_on_tile(tile_id, true);

            if ( 
                tile != null &&
                tile.type == .MINED &&
                !tile_has_property(tile, .ENCASED) &&
                !tile_has_property(tile, .WATER_STILL) &&
                !tile_has_property(tile, .WATER_FLOWING) &&
                !tile_has_property(tile, .LAVA_STILL) &&
                !tile_has_property(tile, .LAVA_FLOWING) &&
                entities_on_tile.count == 0
            ) {
                array_add(*available_tile_ids, tile_id);
            }
        }
    }

    return available_tile_ids;
}

get_entities_on_tile :: (tile_id: s32, only_unwalkable_entities: bool) -> [..] *Entity {
    entities_on_tile: [..] *Entity;
    entities_on_tile.allocator = temp;
    
    tile_has_outpost_on_it, outpost := table_find(*tile_ids_to_outposts, tile_id);
    if tile_has_outpost_on_it && !only_unwalkable_entities then array_add(*entities_on_tile, outpost);

    tile_has_dwarf_on_it, dwarf := table_find(*tile_id_to_dwarf, tile_id);
    if tile_has_dwarf_on_it then array_add(*entities_on_tile, dwarf);

    tile_has_goblin_on_it, goblin:= table_find(*tile_ids_to_goblins, tile_id);
    if tile_has_goblin_on_it then array_add(*entities_on_tile, goblin);

    tile_has_shaman_on_it, shaman := table_find(*tile_ids_to_shamans, tile_id);
    if tile_has_shaman_on_it then array_add(*entities_on_tile, shaman);

    tile_has_spider_queen_on_it, spider_queen := table_find(*tile_ids_to_spider_queens, tile_id);
    if tile_has_spider_queen_on_it then array_add(*entities_on_tile, spider_queen);

    tile_has_spider_on_it, spider := table_find(*tile_ids_to_spiders, tile_id);
    if tile_has_spider_on_it then array_add(*entities_on_tile, spider);

    return entities_on_tile;
}

close_outpost_cannon_shooting_mode :: (outpost: *Outpost) {
    for particle_id: outpost.cannon_perimeter_particle_ids {
        kill_particle_by_id(particle_id);
    }
    array_reset(*outpost.cannon_perimeter_particle_ids);
}

get_outpost_menu_rect_in_ui_space :: (outpost: Outpost) -> Rectangle {
    outpost_rect_in_world := get_world_rect_from_pos(outpost.pos, 3);
    outpost_pos_center_in_world := get_rect_center(outpost_rect_in_world);
    outpost_pos_center_in_ui := GetWorldToScreen2D(outpost_pos_center_in_world, context.camera);
    outpost_rect_in_ui_space := Rectangle.{
        outpost_pos_center_in_ui.x - TILEMAP_GENERAL_WORLD_WIDTH * 2.5,
        outpost_pos_center_in_ui.y - TILEMAP_GENERAL_WORLD_HEIGHT * 2.5,
        TILEMAP_GENERAL_WORLD_WIDTH * 5,
        TILEMAP_GENERAL_WORLD_HEIGHT * 5,
    };

    return outpost_rect_in_ui_space;
}

debug_struct_runtime :: (thing: Any, name_prefix: string, debug_text_x: s32, debug_text_y: *s32, render_struct_name_prefix: bool) {
    if thing.type.type != .STRUCT return; // TODO: dont just eat this, assert probably
    tis := cast(*Type_Info_Struct) thing.type;

    // print("tis.members: %\n", tis.members);

    for tis.members {
        // Calculate where this field lives in memory
        field_ptr := thing.value_pointer + it.offset_in_bytes;
        
        // Construct an 'Any' so tprint knows how to format it
        field_any: Any;
        field_any.type = it.type;
        field_any.value_pointer = field_ptr;

        // Format the string dynamically
        text := ifx render_struct_name_prefix
            then tprint("%.%: %\0", name_prefix, it.name, field_any)
            else tprint("%: %\0", it.name, field_any);

        DrawText(text.data, debug_text_x, read_then_increment(debug_text_y, INCREMENT_Y), 18, WHITE);
    }
}

debug_variable_runtime :: (thing: Any, thing_symbol_as_string: string, debug_text_y: *s32) {
    // Format the string dynamically
    text := tprint("%: %\0", thing_symbol_as_string, thing);
    
    DrawText(text.data, 10, read_then_increment(debug_text_y, INCREMENT_Y), 18, WHITE);
}

// TODO: recursive struct drawing?
// TODO: way to label fields as not wanted as debuggable
debug_with_raylib_draw_text :: (c: Code, text_x: s32, text_y: *s32, render_struct_name_prefix := false) #expand {
    var_name := #run code_to_string(c);
    var_val  := #insert c;

    DrawText("==============================", text_x, read_then_increment(text_y, INCREMENT_Y), 18, WHITE);

    ti := type_info(type_of(var_val));
    if #complete ti.type == {
        case .STRUCT; debug_struct_runtime(var_val, var_name, text_x, text_y, render_struct_name_prefix);

        case .INTEGER; #through;   
        case .FLOAT;   #through; 
        case .BOOL;    #through;
        case .STRING;  #through;  
        case .ANY;     #through;
        case .POINTER; debug_variable_runtime(var_val, var_name, text_y);

        case .PROCEDURE;            #through;
        case .VOID;                 #through;
        case .ARRAY;                #through;
        case .OVERLOAD_SET;         #through;
        case .ENUM;                 #through;
        case .POLYMORPHIC_VARIABLE; #through;
        case .TYPE;                 #through;
        case .CODE;                 #through;
        case .UNTYPED_LITERAL;      #through;
        case .UNTYPED_ENUM;         #through;
        case .VARIANT;              assert(false, "Unsupported debug thing");
    }
}

is_tile_valid_for_outpost_placement_center :: (tile_id: s32) -> (is_valid_placement: bool, too_expensive: bool) {
    if context.game_state.gold < GOLD_COST_OUTPOST return false, true;

    tile := get_tile_by_id(tile_id);
    if tile == null return false, false; // untouched dirt is invalid
    if tile.type != .MINED return false, false;

    // TODO: I wonder if I could make this #complete somehow
    if tile_has_property(tile, .ENCASED)         return false, false;
    if tile_has_property(tile, .OUTPOST_FLOOR)   return false, false;
    if tile_has_property(tile, .HOME_BASE_FLOOR) return false, false;
    if tile_has_property(tile, .WATER_STILL)     return false, false;
    if tile_has_property(tile, .WATER_FLOWING)   return false, false;
    if tile_has_property(tile, .LAVA_STILL)      return false, false;
    if tile_has_property(tile, .LAVA_FLOWING)    return false, false;

    return true, false;
}

is_tile_valid_for_outpost_placement_non_center_non_outer :: (tile_id: s32) -> bool {
    tile := get_tile_by_id(tile_id);
    if tile == null return true; // Untouched dirt is fine for the outpost / outpost floor to be carved into.

    if #complete tile.type == {
        case .MINED; {
            if tile_has_property(tile, .ENCASED)         return false;
            if tile_has_property(tile, .OUTPOST_FLOOR)   return false;
            if tile_has_property(tile, .HOME_BASE_FLOOR) return false;
            if tile_has_property(tile, .WATER_STILL)     return false;
            if tile_has_property(tile, .WATER_FLOWING)   return false;
            if tile_has_property(tile, .LAVA_STILL)      return false;
            if tile_has_property(tile, .LAVA_FLOWING)    return false;
        }

        case .UNTOUCHED_DIRT; return true;
        case .TOUCHED_DIRT;   return true;
        case .IRON;           return true;
        case .WALL;           return true;
        
        case .HOLE;     return false;
        case .OBSIDIAN; return false;
        case .CAVE;     return false; // Outposts cannot be used to carve out caves.
    }

    return true;
}

is_tile_valid_for_outpost_placement_outer :: (tile_id: s32) -> bool {
    tile := get_tile_by_id(tile_id);
    if tile == null return true; // Untouched dirt is fine for the outpost / outpost floor to be carved into.

    if #complete tile.type == {
        case .UNTOUCHED_DIRT; return true;
        case .TOUCHED_DIRT;   return true;
        case .MINED;          return true;
        case .IRON;           return true;
        case .WALL;           return true;
        case .HOLE;           return true;
        case .OBSIDIAN;       return true;

        case .CAVE; return false; // Outposts cannot be used to carve out caves.
    }

    if tile_has_property(tile, .ENCASED)         return false;
    if tile_has_property(tile, .OUTPOST_FLOOR)   return false;
    if tile_has_property(tile, .HOME_BASE_FLOOR) return false;

    return true;
}

get_outpost_placement :: (hovered_tile_id: s32) -> (is_valid_placement: bool, is_too_expensive: bool, is_top_left_tile_id: s32) {
    // If we're adding an outpost, we want to draw a 7 x 7 grid of transparent squares that indicate
    // the validity of the placement of the outpost. The position of the mouse goes one below the center
    // of the sprite, which ultimately means that we need to go up four and to the left three to draw
    // the onion skin.
    step_1_tile_id   := get_neighbor_tile_id_by_direction(hovered_tile_id, .NORTH_WEST);
    step_2_tile_id   := get_neighbor_tile_id_by_direction(step_1_tile_id,  .NORTH_WEST);
    step_3_tile_id   := get_neighbor_tile_id_by_direction(step_2_tile_id,  .NORTH_WEST);
    top_left_tile_id := get_neighbor_tile_id_by_direction(step_3_tile_id,  .NORTH);
    
    // This isn't the end of the story for is_valid_placement, we try to disprove that this
    // is a valid placement below.
    is_valid_placement, is_too_expensive := is_tile_valid_for_outpost_placement_center(hovered_tile_id);

    if is_valid_placement {
        for col: 0..6 {
            for row: 0..6 {
                tile_id : s32 = xx (top_left_tile_id + col + row * context.world_cols);

                if col == 0 || col == 6 || row == 0 || row == 6 {
                    is_valid_placement = is_tile_valid_for_outpost_placement_outer(tile_id);
                } else {
                    is_valid_placement = is_tile_valid_for_outpost_placement_non_center_non_outer(tile_id);
                }

                if !is_valid_placement break col;
            }
        }
    }

    return is_valid_placement, is_too_expensive, top_left_tile_id;
}

get_cannon_landing_tile_ids :: (hovered_tile_id: s32) -> tile_ids: [..] s32 {
    valid_landing_tile_ids: [..] s32;
    valid_landing_tile_ids.allocator = temp;

    // First define the 5 x 5 grid with the hovered tile in the middle.
    step_1_tile_id   := get_neighbor_tile_id_by_direction(hovered_tile_id, .NORTH_WEST);
    top_left_tile_id := get_neighbor_tile_id_by_direction(step_1_tile_id,  .NORTH_WEST);
    
    // Next, scan each tile and check if it's a viable tile for a dwarf to be shot onto.
    for col: 0..4 {
        for row: 0..4 {
            tile_id : s32 = xx (top_left_tile_id + col + row * context.world_cols);
            tile := get_tile_by_id(tile_id);
            // Unmined dirt cannot be landed on.
            if tile == null continue;
            if tile.type != .MINED continue;

            // Dynamite, treasure, outpost floor, and home base floor are the only acceptable properties. 
            if tile_has_property(tile, .ENCASED)       continue;
            if tile_has_property(tile, .WATER_WARNING) continue;
            if tile_has_property(tile, .WATER_ALERT)   continue;
            if tile_has_property(tile, .LAVA_WARNING)  continue;
            if tile_has_property(tile, .LAVA_ALERT)    continue;
            if tile_has_property(tile, .WATER_STILL)   continue;
            if tile_has_property(tile, .WATER_FLOWING) continue;
            if tile_has_property(tile, .LAVA_STILL)    continue;
            if tile_has_property(tile, .LAVA_FLOWING)  continue;

            array_add(*valid_landing_tile_ids, tile_id);
        }
    }

    return valid_landing_tile_ids;
}

get_dwarf_warriors_assigned_to_outpost_that_are_present_at_outpost :: (outpost: Outpost) -> [..] *Dwarf {
    dwarf_warriors_present: [..] *Dwarf;
    dwarf_warriors_present.allocator = temp;
    
    outpost_floor_tile_ids: [..] s32;
    outpost_floor_tile_ids.allocator = temp;
    
    outpost_tile_id := get_tile_id_by_pos(outpost.pos);
    // Go one north west since the outpost floor tiles for an outpost are a 5x5 grid and the outpost's
    // position is the top left tile of its 3x3 grid.
    top_left_tile_id := get_neighbor_tile_id_by_direction(outpost_tile_id, .NORTH_WEST);
    for row: 0..4 {
        for col: 0..4 {
            tile_id : s32 = xx (top_left_tile_id + col + row * context.world_cols);
            array_add(*outpost_floor_tile_ids, tile_id);
        }
    }

    for dwarf_id: outpost.dwarf_warrior_ids {
        found, entity := entity_get_by_id(EntityKind.Dwarf, dwarf_id);
        assert_soft(found, "Expected to find dwarf warrior assigned to outpost");
        dwarf := cast(*Dwarf) entity;

        dwarf_tile_id := get_tile_id_by_pos(dwarf.pos);
        dwarf_is_present_at_outpost := array_find(outpost_floor_tile_ids, dwarf_tile_id);
        if dwarf_is_present_at_outpost then array_add(*dwarf_warriors_present, dwarf);
    }

    return dwarf_warriors_present;
}

// TODO: some sort of way to know whether something is moveable, and just do it generically
entity_get_canonical_tile_id :: (entity: Entity) -> s32 {
    entity_kind := entity_get_kind_from_type(entity.type);
    if #complete entity_kind == {
        case .Shaman;      #through;
        case .SpiderQueen; #through;
        case .Outpost;
            return get_tile_id_by_pos(entity.pos);
        
        case .Dwarf;
            dwarf: Dwarf = cast(*Dwarf) *entity;
            if dwarf.state == .MOVING {
                return dwarf.tile_ids_on_path[0];
            } else {
                return get_tile_id_by_pos(entity.pos);
            }
        
        case .Goblin;
            goblin: Goblin = cast(*Goblin) *entity;
            if goblin.state == .MOVING {
                return goblin.tile_ids_on_path[0];
            } else {
                return get_tile_id_by_pos(entity.pos);
            }

        case .Spider;
            spider: Spider = cast(*Spider) *entity;
            if spider.state == .MOVING {
                return spider.tile_ids_on_path[0];
            } else {
                return get_tile_id_by_pos(entity.pos);
            }
    }
}

entity_get_tile_ids :: (entity: Entity) -> [..] s32 {
    entity_tile_ids: [..] s32;
    entity_kind := entity_get_kind_from_type(entity.type);
    canonical_tile_id := entity_get_canonical_tile_id(entity);

    if #complete entity_kind == {
        case .Shaman;
            array_add(*entity_tile_ids, canonical_tile_id + 0);
            array_add(*entity_tile_ids, canonical_tile_id + 1);
            array_add(*entity_tile_ids, canonical_tile_id + (cast(s32) context.world_cols) + 0);
            array_add(*entity_tile_ids, canonical_tile_id + (cast(s32) context.world_cols) + 1);

        case .Outpost;
            array_add(*entity_tile_ids, canonical_tile_id + 0);
            array_add(*entity_tile_ids, canonical_tile_id + 1);
            array_add(*entity_tile_ids, canonical_tile_id + 2);
            array_add(*entity_tile_ids, canonical_tile_id + (cast(s32) context.world_cols) + 0);
            array_add(*entity_tile_ids, canonical_tile_id + (cast(s32) context.world_cols) + 1);
            array_add(*entity_tile_ids, canonical_tile_id + (cast(s32) context.world_cols) + 2);
            array_add(*entity_tile_ids, canonical_tile_id + cast(s32) (2 * context.world_cols) + 0);
            array_add(*entity_tile_ids, canonical_tile_id + cast(s32) (2 * context.world_cols) + 1);
            array_add(*entity_tile_ids, canonical_tile_id + cast(s32) (2 * context.world_cols) + 2);

        case .SpiderQueen;
            array_add(*entity_tile_ids, canonical_tile_id + 0);
            array_add(*entity_tile_ids, canonical_tile_id + 1);
            array_add(*entity_tile_ids, canonical_tile_id + 2);
            array_add(*entity_tile_ids, canonical_tile_id + 3);
            array_add(*entity_tile_ids, canonical_tile_id + (cast(s32) context.world_cols) + 0);
            array_add(*entity_tile_ids, canonical_tile_id + (cast(s32) context.world_cols) + 1);
            array_add(*entity_tile_ids, canonical_tile_id + (cast(s32) context.world_cols) + 2);
            array_add(*entity_tile_ids, canonical_tile_id + (cast(s32) context.world_cols) + 3);
            array_add(*entity_tile_ids, canonical_tile_id + cast(s32) (2 * context.world_cols) + 0);
            array_add(*entity_tile_ids, canonical_tile_id + cast(s32) (2 * context.world_cols) + 1);
            array_add(*entity_tile_ids, canonical_tile_id + cast(s32) (2 * context.world_cols) + 2);
            array_add(*entity_tile_ids, canonical_tile_id + cast(s32) (2 * context.world_cols) + 3);
            
        case .Spider; #through;
        case .Dwarf; #through;
        case .Goblin;
            array_add(*entity_tile_ids, canonical_tile_id);
    }

    return entity_tile_ids;
}

entity_get_rect :: (entity: Entity) -> Rectangle {
    entity_rect := Rectangle.{ entity.pos.x, entity.pos.y, 0, 0 };
    entity_kind := entity_get_kind_from_type(entity.type);

    if #complete entity_kind == {
        case .Shaman;
            entity_rect.width  = TILEMAP_SHAMAN_WORLD_WIDTH;
            entity_rect.height = TILEMAP_SHAMAN_WORLD_HEIGHT;

        case .Outpost;
            entity_rect.width  = TILEMAP_OUTPOST_WORLD_WIDTH;
            entity_rect.height = TILEMAP_OUTPOST_WORLD_HEIGHT;

        case .SpiderQueen;
            entity_rect.width  = TILEMAP_SPIDER_QUEEN_WORLD_WIDTH;
            entity_rect.height = TILEMAP_SPIDER_QUEEN_WORLD_HEIGHT;
            
        case .Spider; #through;
        case .Dwarf; #through;
        case .Goblin;
            entity_rect.width  = TILEMAP_GENERAL_WORLD_WIDTH;
            entity_rect.height = TILEMAP_GENERAL_WORLD_HEIGHT;
    }

    return entity_rect;
}

did_dwarf_do_action_this_animation_frame :: (dwarf: Dwarf) -> bool {
    // TODO: keep track of animation index
    anim_index: s64;
    action_frame: int;
    found: bool = false;
    for animation: dwarf.anim.animations {
        if animation.active {
            anim_index = it_index;
            found = true;
            if #complete dwarf.dwarf_type == {
                case .MINER;
                    if it_index == xx DwarfAnimationMiner.MINE_DOWN then action_frame = DWARF_MINER_ANIMATION_MINE_DOWN_FRAME_ACTION;
                    if it_index == xx DwarfAnimationMiner.MINE_UP   then action_frame = DWARF_MINER_ANIMATION_MINE_UP_FRAME_ACTION;
                    if it_index == xx DwarfAnimationMiner.MINE_SIDE then action_frame = DWARF_MINER_ANIMATION_MINE_SIDE_FRAME_ACTION;
                case .WARRIOR;
                    if it_index == xx DwarfAnimationWarrior.ATTACK_DOWN then action_frame = DWARF_WARRIOR_ANIMATION_ATTACK_DOWN_FRAME_ACTION;
                    if it_index == xx DwarfAnimationWarrior.ATTACK_UP   then action_frame = DWARF_WARRIOR_ANIMATION_ATTACK_UP_FRAME_ACTION;
                    if it_index == xx DwarfAnimationWarrior.ATTACK_SIDE then action_frame = DWARF_WARRIOR_ANIMATION_ATTACK_SIDE_FRAME_ACTION;
            }
        }
    }
    assert_soft(found, "Couldn't find active animation for dwarf %", dwarf.id);

    frame := sprite_animation_get_current_frame(dwarf.animations[anim_index]);

    return frame == action_frame && !dwarf.did_anim_action;
}

get_direction_of_cardinal_neighbor :: (my_id: s32, neighbor_id: s32) -> Direction {
    if neighbor_id == my_id - context.world_cols return .NORTH;
    if neighbor_id == my_id + context.world_cols return .SOUTH;
    if neighbor_id == my_id + 1                  return .EAST;
    if neighbor_id == my_id - 1                  return .WEST;
    
    assert_soft(false, "Tried finding the direction of a supposed cardinal neighbor (tile id %) from the standing point of tile id %, but couldn't.", neighbor_id, my_id);
    return .CENTER; // Unreachable 
}

is_lod_close :: () -> bool {
    return context.camera.zoom >= CAMERA_ZOOM_LOD_CLOSE_MIN;
}

is_lod_normal :: () -> bool {
    return (
        context.camera.zoom < CAMERA_ZOOM_LOD_CLOSE_MIN &&
        context.camera.zoom >= CAMERA_ZOOM_LOD_NORMAL_MIN
    );
}

is_lod_far :: () -> bool {
    return context.camera.zoom < CAMERA_ZOOM_LOD_NORMAL_MIN;
}

does_tile_render_trenches :: (tile: *Tile) -> bool {
    if (tile == null) return false;
    return does_tile_type_render_trenches(tile.type);
}

does_tile_type_render_trenches :: (tile_type: TileType) -> bool {
    if #complete tile_type == {
        case .UNTOUCHED_DIRT;  return false;
        case .TOUCHED_DIRT;    return false;
        case .IRON;            return false;
        case .OBSIDIAN;        return false;
        
        case .WALL;            return true;
        case .HOLE;            return true;
        case .MINED;           return true;
        case .CAVE;            return true;
    }
}

update_trenches_if_necessary :: (tile_id: s32) {
    // PERF: this is too cute, flatten this
    for dir: DIRECTIONS_ALL {
        deltas := get_tile_direction_id_deltas(dir);
        dx := deltas[0];
        dy := deltas[1];

        tile := get_tile_by_id(tile_id + dx + dy);

        if dir == .CENTER update_trench_walls_if_necessary(tile);
        if dir == .NORTH  update_trench_walls_if_necessary(tile);
        if dir == .SOUTH  update_trench_walls_if_necessary(tile);
        if dir == .EAST   update_trench_walls_if_necessary(tile);
        if dir == .WEST   update_trench_walls_if_necessary(tile);

        update_trench_corners_if_necessary(tile);
    }
}

try_to_add_warning_and_alert_markers :: (tile_id: s32, cave_type: CaveType) {
    prop_alert   : TileProperty = ifx cave_type == .WATER then .WATER_ALERT   else .LAVA_ALERT;
    prop_warning : TileProperty = ifx cave_type == .WATER then .WATER_WARNING else .LAVA_WARNING;

    for direction: DIRECTIONS_COMPASS {
        dx := get_tile_direction_id_deltas(direction)[0];
        dy := get_tile_direction_id_deltas(direction)[1];

        neighbor_id_1 := tile_id + dx + dy;
        
        if direction_is_cardinal(direction) {
            if !is_tile_obsidian(neighbor_id_1) && !is_tile_hole(neighbor_id_1) {
                if get_tile_by_id(neighbor_id_1) == null then set_tile_as_type(neighbor_id_1, .TOUCHED_DIRT, false, false);
                set_tile_property(neighbor_id_1, prop_alert);

                neighbor_id_2 := tile_id + (2 * dx) + (2* dy);

                if get_tile_by_id(neighbor_id_2) == null then set_tile_as_type(neighbor_id_2, .TOUCHED_DIRT, false, false);
                set_tile_property(neighbor_id_2, prop_warning);
            }
        } else {
            if get_tile_by_id(neighbor_id_1) == null then set_tile_as_type(neighbor_id_1, .TOUCHED_DIRT, false, false);
            set_tile_property(neighbor_id_1, prop_warning);
        }
    }
}

entity_set_active_animation :: (entity: *$T/interface Moveable, active_animation_index: s64) {
    for * anim: entity.animations {
        anim.active = active_animation_index == it_index;
        anim.timer_ms = 0;
    }
}

update_trench_walls_if_necessary :: (tile: *Tile) {
    if (tile == null) return;

    neighbor_id_north := tile.id + get_tile_direction_id_deltas(.NORTH)[0] + get_tile_direction_id_deltas(.NORTH)[1];
    neighbor_id_south := tile.id + get_tile_direction_id_deltas(.SOUTH)[0] + get_tile_direction_id_deltas(.SOUTH)[1];
    neighbor_id_east  := tile.id + get_tile_direction_id_deltas(.EAST)[0]  + get_tile_direction_id_deltas(.EAST)[1];
    neighbor_id_west  := tile.id + get_tile_direction_id_deltas(.WEST)[0]  + get_tile_direction_id_deltas(.WEST)[1];

    neighbor_north := get_tile_by_id(neighbor_id_north);
    neighbor_south := get_tile_by_id(neighbor_id_south);
    neighbor_east  := get_tile_by_id(neighbor_id_east);
    neighbor_west  := get_tile_by_id(neighbor_id_west);

    if does_tile_render_trenches(neighbor_north) {
        tile.trench_directions_sides &= ~TrenchDirections.NORTH;
    } else {
        tile.trench_directions_sides |= TrenchDirections.NORTH;
    }

    if does_tile_render_trenches(neighbor_south) {
        tile.trench_directions_sides &= ~TrenchDirections.SOUTH;
    } else {
        tile.trench_directions_sides |= TrenchDirections.SOUTH;
    }

    if does_tile_render_trenches(neighbor_east) {
        tile.trench_directions_sides &= ~TrenchDirections.EAST;
    }  else {
        tile.trench_directions_sides |= TrenchDirections.EAST;
    }

    if does_tile_render_trenches(neighbor_west) {
        tile.trench_directions_sides &= ~TrenchDirections.WEST;
    }  else {
        tile.trench_directions_sides |= TrenchDirections.WEST;
    }

    // Update darkness
    if is_tile_encased(tile) {
        tile.trench_directions_dark = tile.trench_directions_sides;
    } else {
        if tile.trench_directions_sides & .NORTH {
            if neighbor_north != null && neighbor_north.type == .OBSIDIAN {
                tile.trench_directions_dark |= .NORTH;
            }
        }
        
        if tile.trench_directions_sides & .SOUTH {
            if neighbor_south != null && neighbor_south.type == .OBSIDIAN {
                tile.trench_directions_dark |= .SOUTH;
            }
        }
        
        if tile.trench_directions_sides & .EAST  {
            if neighbor_east != null && neighbor_east.type  == .OBSIDIAN {
                tile.trench_directions_dark |= .EAST;
            }
        }
        
        if tile.trench_directions_sides & .WEST  {
            if neighbor_west != null && neighbor_west.type  == .OBSIDIAN {
                tile.trench_directions_dark |= .WEST;
            }
        }
        
    }
}

update_trench_corners_if_necessary :: (tile: *Tile) {
    if (tile == null) return;

    is_encased  := is_tile_encased(tile);
    is_obsidian := is_tile_obsidian(tile);

    id_deltas_north := get_tile_direction_id_deltas(.NORTH);
    id_deltas_south := get_tile_direction_id_deltas(.SOUTH);
    id_deltas_east  := get_tile_direction_id_deltas(.EAST);
    id_deltas_west  := get_tile_direction_id_deltas(.WEST);

    neighbor_north  := get_tile_by_id(tile.id + id_deltas_north[0] + id_deltas_north[1]);
    neighbor_south  := get_tile_by_id(tile.id + id_deltas_south[0] + id_deltas_south[1]);
    neighbor_east   := get_tile_by_id(tile.id + id_deltas_east[0] + id_deltas_east[1]);
    neighbor_west   := get_tile_by_id(tile.id + id_deltas_west[0] + id_deltas_west[1]);

    for dir: DIRECTIONS_CORNER {
        if dir == {
            case .NORTH_EAST;
                id_deltas_north_east := get_tile_direction_id_deltas(.NORTH_EAST);
                neighbor_north_east  := get_tile_by_id(tile.id + id_deltas_north_east[0] + id_deltas_north_east[1]);

                tile.trench_directions_corners_mostly_crust  &= ~TrenchDirections.NORTH_EAST;
                tile.trench_directions_corners_mostly_dirt   &= ~TrenchDirections.NORTH_EAST;
                tile.trench_directions_corners_special_crust &= ~TrenchDirections.NORTH_EAST;

                if !does_tile_render_trenches(neighbor_north_east) {
                    if does_tile_render_trenches(neighbor_north) && does_tile_render_trenches(neighbor_east) {
                        tile.trench_directions_corners_mostly_crust     |= TrenchDirections.NORTH_EAST;
                        if is_obsidian then tile.trench_directions_dark |= TrenchDirections.NORTH_EAST;
                    } else if !does_tile_render_trenches(neighbor_north) && !does_tile_render_trenches(neighbor_east) {
                        tile.trench_directions_corners_mostly_dirt      |= TrenchDirections.NORTH_EAST;
                        if is_obsidian then tile.trench_directions_dark |= TrenchDirections.NORTH_EAST;
                    }
                } else {
                    if !does_tile_render_trenches(neighbor_north) && !does_tile_render_trenches(neighbor_east) {
                        tile.trench_directions_corners_special_crust    |= .NORTH_EAST;
                        if is_obsidian then tile.trench_directions_dark |= .NORTH_EAST;
                    }
                }
            case .NORTH_WEST;
                id_deltas_north_west := get_tile_direction_id_deltas(.NORTH_WEST);
                neighbor_north_west  := get_tile_by_id(tile.id + id_deltas_north_west[0] + id_deltas_north_west[1]);

                tile.trench_directions_corners_mostly_crust  &= ~TrenchDirections.NORTH_WEST;
                tile.trench_directions_corners_mostly_dirt   &= ~TrenchDirections.NORTH_WEST;
                tile.trench_directions_corners_special_crust &= ~TrenchDirections.NORTH_WEST;

                if !does_tile_render_trenches(neighbor_north_west) {
                    if does_tile_render_trenches(neighbor_north) && does_tile_render_trenches(neighbor_west) {
                        tile.trench_directions_corners_mostly_crust |= TrenchDirections.NORTH_WEST;
                    }
                    else if !does_tile_render_trenches(neighbor_north) && !does_tile_render_trenches(neighbor_west) {
                        tile.trench_directions_corners_mostly_dirt |= TrenchDirections.NORTH_WEST;
                    }
                } else {
                    if !does_tile_render_trenches(neighbor_north) && !does_tile_render_trenches(neighbor_west) {
                        tile.trench_directions_corners_special_crust |= .NORTH_WEST;
                    }
                }
            case .SOUTH_EAST;
                id_deltas_south_east := get_tile_direction_id_deltas(.SOUTH_EAST);
                neighbor_south_east := get_tile_by_id(tile.id + id_deltas_south_east[0] + id_deltas_south_east[1]);

                tile.trench_directions_corners_mostly_dirt   &= ~TrenchDirections.SOUTH_EAST;
                tile.trench_directions_corners_mostly_crust  &= ~TrenchDirections.SOUTH_EAST;
                tile.trench_directions_corners_special_crust &= ~TrenchDirections.SOUTH_EAST;

                if !does_tile_render_trenches(neighbor_south_east) {
                    if does_tile_render_trenches(neighbor_south) && does_tile_render_trenches(neighbor_east) {
                        tile.trench_directions_corners_mostly_crust |= TrenchDirections.SOUTH_EAST;
                    }
                    else if !does_tile_render_trenches(neighbor_south) && !does_tile_render_trenches(neighbor_east) {
                        tile.trench_directions_corners_mostly_dirt |= TrenchDirections.SOUTH_EAST;
                    }
                } else {
                    if !does_tile_render_trenches(neighbor_south) && !does_tile_render_trenches(neighbor_east) {
                        tile.trench_directions_corners_special_crust |= .SOUTH_EAST;
                    }
                }
            case .SOUTH_WEST;
                id_deltas_south_west := get_tile_direction_id_deltas(.SOUTH_WEST);
                neighbor_south_west  := get_tile_by_id(tile.id + id_deltas_south_west[0] + id_deltas_south_west[1]);

                tile.trench_directions_corners_mostly_dirt   &= ~TrenchDirections.SOUTH_WEST;
                tile.trench_directions_corners_mostly_crust  &= ~TrenchDirections.SOUTH_WEST;
                tile.trench_directions_corners_special_crust &= ~TrenchDirections.SOUTH_WEST;

                if !does_tile_render_trenches(neighbor_south_west) {
                    if does_tile_render_trenches(neighbor_south) && does_tile_render_trenches(neighbor_west) {
                        tile.trench_directions_corners_mostly_crust |= TrenchDirections.SOUTH_WEST;
                    }
                    else if !does_tile_render_trenches(neighbor_south) && !does_tile_render_trenches(neighbor_west) {
                        tile.trench_directions_corners_mostly_dirt |= TrenchDirections.SOUTH_WEST;
                    }
                } else {
                    if !does_tile_render_trenches(neighbor_south) && !does_tile_render_trenches(neighbor_west) {
                        tile.trench_directions_corners_special_crust |= .SOUTH_WEST;
                    }
                }
        }
    }

    // If a tile is encased, then all of the corners should be darkened.
    if is_encased {
        tile.trench_directions_dark |= (
            tile.trench_directions_corners_mostly_crust |
            tile.trench_directions_corners_mostly_dirt  |
            tile.trench_directions_corners_special_crust
        );
    }
}

TRENCH_STRAIGHT_SPRITE_SOURCE_ROW :: 2;
TRENCH_STRAIGHT_SPRITE_SOURCE_COL :: 0;
TRENCH_SIDES_SOURCE := Rectangle.{
    TRENCH_STRAIGHT_SPRITE_SOURCE_COL * TILEMAP_GENERAL_TILE_WIDTH,
    TRENCH_STRAIGHT_SPRITE_SOURCE_ROW * TILEMAP_GENERAL_TILE_HEIGHT,
    TILEMAP_GENERAL_TILE_WIDTH,
    TILEMAP_GENERAL_TILE_HEIGHT,
};

is_neighbor_obsidian :: (tile: Tile, direction: Direction) -> bool {
    neighbor_tile_id_north := get_neighbor_tile_id_by_direction(tile.id, direction);
    neighbor_tile_north    := get_tile_by_id(neighbor_tile_id_north);
    return neighbor_tile_north != null && neighbor_tile_north.type == .OBSIDIAN;
}

is_neighbor_obsidian :: (tile_id: s32, direction: Direction) -> bool {
    tile := get_tile_by_id(tile_id);
    if tile == null return false;

    return is_neighbor_obsidian(tile, direction);
}

draw_trench_sides :: (tile: Tile) {
    dest   := get_world_rect_from_pos(tile.pos);
    rot    := 0.0;
    origin := Vector2.{ TILEMAP_GENERAL_TILE_WIDTH * 0.5, TILEMAP_GENERAL_TILE_HEIGHT * 0.5 };
    is_encased := is_tile_encased(tile);
    
    tint := WHITE; // Darkened if next to obsidian, dimmed if encased.
    
    if tile.trench_directions_sides & TrenchDirections.NORTH {
        final_dest := Rectangle.{
            dest.x + TILEMAP_GENERAL_TILE_HEIGHT * 0.5,
            dest.y - TILEMAP_GENERAL_TILE_HEIGHT * 0.5,
            dest.width, dest.height,
        };
        
        if tile.trench_directions_dark & TrenchDirections.NORTH {
            tint = DARKGRAY;
        }

        DrawTexturePro(tilemap_texture_general, TRENCH_SIDES_SOURCE, final_dest, origin, rot, tint);
    }

    if tile.trench_directions_sides & TrenchDirections.SOUTH {
        rot = 180.0;

        final_dest := Rectangle.{
            dest.x + TILEMAP_GENERAL_TILE_HEIGHT * 0.5,
            dest.y + TILEMAP_GENERAL_TILE_HEIGHT * 1.5,
            dest.width, dest.height,
        };

        if tile.trench_directions_dark & TrenchDirections.SOUTH {
            tint = DARKGRAY;
        } else {
            tint = WHITE;
        }

        DrawTexturePro(tilemap_texture_general, TRENCH_SIDES_SOURCE, final_dest, origin, rot, tint);
    }

    if tile.trench_directions_sides & TrenchDirections.EAST {
        rot = 90.0;
        
        final_dest := Rectangle.{
            dest.x + TILEMAP_GENERAL_TILE_HEIGHT * 1.5,
            dest.y + TILEMAP_GENERAL_TILE_HEIGHT * 0.5,
            dest.width, dest.height,
        };

        if tile.trench_directions_dark & TrenchDirections.EAST {
            tint = DARKGRAY;
        } else {
            tint = WHITE;
        }
    
        DrawTexturePro(tilemap_texture_general, TRENCH_SIDES_SOURCE, final_dest, origin, rot, tint);
    }

    if tile.trench_directions_sides & TrenchDirections.WEST {
        rot = 270.0;
        
        final_dest := Rectangle.{
            dest.x - TILEMAP_GENERAL_TILE_HEIGHT * 0.5,
            dest.y + TILEMAP_GENERAL_TILE_HEIGHT * 0.5,
            dest.width, dest.height,
        };

        if tile.trench_directions_dark & TrenchDirections.WEST {
            tint = DARKGRAY;
        } else {
            tint = WHITE;
        }

        DrawTexturePro(tilemap_texture_general, TRENCH_SIDES_SOURCE, final_dest, origin, rot, tint);
    }
}

TRENCH_CORNER_MOSTLY_CRUST_NORTH_EAST_SPRITE_SOURCE_ROW :: 2;
TRENCH_CORNER_MOSTLY_CRUST_NORTH_EAST_SPRITE_SOURCE_COL :: 1;
TRENCH_CORNER_MOSTLY_CRUST_NORTH_WEST_SPRITE_SOURCE_ROW :: 2;
TRENCH_CORNER_MOSTLY_CRUST_NORTH_WEST_SPRITE_SOURCE_COL :: 2;
TRENCH_CORNER_MOSTLY_CRUST_SOUTH_EAST_SPRITE_SOURCE_ROW :: 2;
TRENCH_CORNER_MOSTLY_CRUST_SOUTH_EAST_SPRITE_SOURCE_COL :: 3;
TRENCH_CORNER_MOSTLY_CRUST_SOUTH_WEST_SPRITE_SOURCE_ROW :: 2;
TRENCH_CORNER_MOSTLY_CRUST_SOUTH_WEST_SPRITE_SOURCE_COL :: 4;

ORIGIN :: Vector2.{ TILEMAP_GENERAL_TILE_WIDTH * 0.5, TILEMAP_GENERAL_TILE_HEIGHT * 0.5 };

draw_trench_corners_mostly_crust :: (tile: Tile) {
    source := Rectangle.{ 0, 0, TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT };
    dest   := get_world_rect_from_pos(tile.pos);
    tint   := WHITE; // Darkened if next to obsidian, dimmed if encased.

    if tile.trench_directions_corners_mostly_crust & TrenchDirections.NORTH_EAST {
        source.x = TRENCH_CORNER_MOSTLY_CRUST_NORTH_EAST_SPRITE_SOURCE_COL * TILEMAP_GENERAL_TILE_WIDTH;
        source.y = TRENCH_CORNER_MOSTLY_CRUST_NORTH_EAST_SPRITE_SOURCE_ROW * TILEMAP_GENERAL_TILE_HEIGHT;

        final_dest := Rectangle.{
            dest.x + TILEMAP_GENERAL_TILE_HEIGHT * 1.5,
            dest.y - TILEMAP_GENERAL_TILE_HEIGHT * 0.5,
            dest.width, dest.height,
        };

        if tile.trench_directions_dark & TrenchDirections.NORTH_EAST {
            tint = DARKGRAY;
        }

        DrawTexturePro(tilemap_texture_general, source, final_dest, ORIGIN, 0.0, tint);
    }

    if tile.trench_directions_corners_mostly_crust & TrenchDirections.NORTH_WEST {
        source.x = TRENCH_CORNER_MOSTLY_CRUST_NORTH_WEST_SPRITE_SOURCE_COL * TILEMAP_GENERAL_TILE_WIDTH;
        source.y = TRENCH_CORNER_MOSTLY_CRUST_NORTH_WEST_SPRITE_SOURCE_ROW * TILEMAP_GENERAL_TILE_HEIGHT;

        final_dest := Rectangle.{
            dest.x - TILEMAP_GENERAL_TILE_HEIGHT * 0.5,
            dest.y - TILEMAP_GENERAL_TILE_HEIGHT * 0.5,
            dest.width, dest.height,
        };

        if tile.trench_directions_dark & TrenchDirections.NORTH_WEST {
            tint = DARKGRAY;
        }

        DrawTexturePro(tilemap_texture_general, source, final_dest, ORIGIN, 0.0, tint);
    }

    if tile.trench_directions_corners_mostly_crust & TrenchDirections.SOUTH_EAST {
        source.x = TRENCH_CORNER_MOSTLY_CRUST_SOUTH_EAST_SPRITE_SOURCE_COL * TILEMAP_GENERAL_TILE_WIDTH;
        source.y = TRENCH_CORNER_MOSTLY_CRUST_SOUTH_EAST_SPRITE_SOURCE_ROW * TILEMAP_GENERAL_TILE_HEIGHT;
        
        final_dest := Rectangle.{
            dest.x + TILEMAP_GENERAL_TILE_HEIGHT * 1.5,
            dest.y + TILEMAP_GENERAL_TILE_HEIGHT * 1.5,
            dest.width, dest.height,
        };

        if tile.trench_directions_dark & TrenchDirections.SOUTH_EAST {
            tint = DARKGRAY;
        }
    
        DrawTexturePro(tilemap_texture_general, source, final_dest, ORIGIN, 0.0, tint);
    }

    if tile.trench_directions_corners_mostly_crust & TrenchDirections.SOUTH_WEST {
        source.x = TRENCH_CORNER_MOSTLY_CRUST_SOUTH_WEST_SPRITE_SOURCE_COL * TILEMAP_GENERAL_TILE_WIDTH;
        source.y = TRENCH_CORNER_MOSTLY_CRUST_SOUTH_WEST_SPRITE_SOURCE_ROW * TILEMAP_GENERAL_TILE_HEIGHT;
        
        final_dest := Rectangle.{
            dest.x - TILEMAP_GENERAL_TILE_HEIGHT * 0.5,
            dest.y + TILEMAP_GENERAL_TILE_HEIGHT * 1.5,
            dest.width, dest.height,
        };

        if tile.trench_directions_dark & TrenchDirections.SOUTH_WEST {
            tint = DARKGRAY;
        }

        DrawTexturePro(tilemap_texture_general, source, final_dest, ORIGIN, 0.0, tint);
    }
}

TRENCH_CORNER_MOSTLY_DIRT_NORTH_EAST_SPRITE_SOURCE_ROW :: 3;
TRENCH_CORNER_MOSTLY_DIRT_NORTH_EAST_SPRITE_SOURCE_COL :: 1;
TRENCH_CORNER_MOSTLY_DIRT_NORTH_WEST_SPRITE_SOURCE_ROW :: 3;
TRENCH_CORNER_MOSTLY_DIRT_NORTH_WEST_SPRITE_SOURCE_COL :: 2;
TRENCH_CORNER_MOSTLY_DIRT_SOUTH_EAST_SPRITE_SOURCE_ROW :: 3;
TRENCH_CORNER_MOSTLY_DIRT_SOUTH_EAST_SPRITE_SOURCE_COL :: 3;
TRENCH_CORNER_MOSTLY_DIRT_SOUTH_WEST_SPRITE_SOURCE_ROW :: 3;
TRENCH_CORNER_MOSTLY_DIRT_SOUTH_WEST_SPRITE_SOURCE_COL :: 4;

draw_trench_corners_mostly_dirt :: (tile: Tile) {
    source := Rectangle.{ 0, 0, TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT };
    dest   := get_world_rect_from_pos(tile.pos);
    tint   := WHITE; // Darkened if next to obsidian, dimmed if encased.

    if tile.trench_directions_corners_mostly_dirt & TrenchDirections.NORTH_EAST {
        source.x = TRENCH_CORNER_MOSTLY_DIRT_NORTH_EAST_SPRITE_SOURCE_COL * TILEMAP_GENERAL_TILE_WIDTH;
        source.y = TRENCH_CORNER_MOSTLY_DIRT_NORTH_EAST_SPRITE_SOURCE_ROW * TILEMAP_GENERAL_TILE_HEIGHT;

        final_dest := Rectangle.{
            dest.x + TILEMAP_GENERAL_TILE_HEIGHT * 1.5,
            dest.y - TILEMAP_GENERAL_TILE_HEIGHT * 0.5,
            dest.width, dest.height,
        };

        if tile.trench_directions_dark & TrenchDirections.NORTH_EAST {
            tint = DARKGRAY;
        }

        DrawTexturePro(tilemap_texture_general, source, final_dest, ORIGIN, 0.0, tint);
    }

    if tile.trench_directions_corners_mostly_dirt & TrenchDirections.NORTH_WEST {
        source.x = TRENCH_CORNER_MOSTLY_DIRT_NORTH_WEST_SPRITE_SOURCE_COL * TILEMAP_GENERAL_TILE_WIDTH;
        source.y = TRENCH_CORNER_MOSTLY_DIRT_NORTH_WEST_SPRITE_SOURCE_ROW * TILEMAP_GENERAL_TILE_HEIGHT;

        final_dest := Rectangle.{
            dest.x - TILEMAP_GENERAL_TILE_HEIGHT * 0.5,
            dest.y - TILEMAP_GENERAL_TILE_HEIGHT * 0.5,
            dest.width, dest.height,
        };

        if tile.trench_directions_dark & TrenchDirections.NORTH_WEST {
            tint = DARKGRAY;
        }
        
        DrawTexturePro(tilemap_texture_general, source, final_dest, ORIGIN, 0.0, tint);
    }

    if tile.trench_directions_corners_mostly_dirt & TrenchDirections.SOUTH_EAST {
        source.x = TRENCH_CORNER_MOSTLY_DIRT_SOUTH_EAST_SPRITE_SOURCE_COL * TILEMAP_GENERAL_TILE_WIDTH;
        source.y = TRENCH_CORNER_MOSTLY_DIRT_SOUTH_EAST_SPRITE_SOURCE_ROW * TILEMAP_GENERAL_TILE_HEIGHT;
        
        final_dest := Rectangle.{
            dest.x + TILEMAP_GENERAL_TILE_HEIGHT * 1.5,
            dest.y + TILEMAP_GENERAL_TILE_HEIGHT * 1.5,
            dest.width, dest.height,
        };

        if tile.trench_directions_dark & TrenchDirections.SOUTH_EAST {
            tint = DARKGRAY;
        }
    
        DrawTexturePro(tilemap_texture_general, source, final_dest, ORIGIN, 0.0, tint);
    }

    if tile.trench_directions_corners_mostly_dirt & TrenchDirections.SOUTH_WEST {
        source.x = TRENCH_CORNER_MOSTLY_DIRT_SOUTH_WEST_SPRITE_SOURCE_COL * TILEMAP_GENERAL_TILE_WIDTH;
        source.y = TRENCH_CORNER_MOSTLY_DIRT_SOUTH_WEST_SPRITE_SOURCE_ROW * TILEMAP_GENERAL_TILE_HEIGHT;
        
        final_dest := Rectangle.{
            dest.x - TILEMAP_GENERAL_TILE_HEIGHT * 0.5,
            dest.y + TILEMAP_GENERAL_TILE_HEIGHT * 1.5,
            dest.width, dest.height,
        };

        if tile.trench_directions_dark & TrenchDirections.SOUTH_WEST {
            tint = DARKGRAY;
        }

        DrawTexturePro(tilemap_texture_general, source, final_dest, ORIGIN, 0.0, tint);
    }
}

TRENCH_CORNER_SPECIAL_CRUST_NORTH_EAST_SPRITE_SOURCE_ROW :: 2;
TRENCH_CORNER_SPECIAL_CRUST_NORTH_EAST_SPRITE_SOURCE_COL :: 2;
TRENCH_CORNER_SPECIAL_CRUST_NORTH_WEST_SPRITE_SOURCE_ROW :: 2;
TRENCH_CORNER_SPECIAL_CRUST_NORTH_WEST_SPRITE_SOURCE_COL :: 1;
TRENCH_CORNER_SPECIAL_CRUST_SOUTH_EAST_SPRITE_SOURCE_ROW :: 2;
TRENCH_CORNER_SPECIAL_CRUST_SOUTH_EAST_SPRITE_SOURCE_COL :: 4;
TRENCH_CORNER_SPECIAL_CRUST_SOUTH_WEST_SPRITE_SOURCE_ROW :: 2;
TRENCH_CORNER_SPECIAL_CRUST_SOUTH_WEST_SPRITE_SOURCE_COL :: 3;

draw_trench_corners_special_crust :: (tile: Tile) {
    source := Rectangle.{ 0, 0, TILEMAP_GENERAL_TILE_WIDTH, TILEMAP_GENERAL_TILE_HEIGHT };
    dest   := get_world_rect_from_pos(tile.pos);

    if tile.trench_directions_corners_special_crust & TrenchDirections.NORTH_EAST {
        source.x = TRENCH_CORNER_SPECIAL_CRUST_NORTH_EAST_SPRITE_SOURCE_COL * TILEMAP_GENERAL_TILE_WIDTH;
        source.y = TRENCH_CORNER_SPECIAL_CRUST_NORTH_EAST_SPRITE_SOURCE_ROW * TILEMAP_GENERAL_TILE_HEIGHT;

        final_dest := Rectangle.{
            dest.x + TILEMAP_GENERAL_TILE_HEIGHT * 0.5,
            dest.y - TILEMAP_GENERAL_TILE_HEIGHT * 0.5,
            dest.width, dest.height,
        };

        tint := ifx tile.trench_directions_dark & TrenchDirections.NORTH then DARKGRAY else WHITE;

        DrawTexturePro(tilemap_texture_general, source, final_dest, ORIGIN, 0.0, tint);
    }

    if tile.trench_directions_corners_special_crust & TrenchDirections.NORTH_WEST {
        source.x = TRENCH_CORNER_SPECIAL_CRUST_NORTH_WEST_SPRITE_SOURCE_COL * TILEMAP_GENERAL_TILE_WIDTH;
        source.y = TRENCH_CORNER_SPECIAL_CRUST_NORTH_WEST_SPRITE_SOURCE_ROW * TILEMAP_GENERAL_TILE_HEIGHT;

        final_dest := Rectangle.{
            dest.x + TILEMAP_GENERAL_TILE_HEIGHT * 0.5,
            dest.y - TILEMAP_GENERAL_TILE_HEIGHT * 0.5,
            dest.width, dest.height,
        };

        tint := ifx tile.trench_directions_dark & TrenchDirections.NORTH then DARKGRAY else WHITE;

        DrawTexturePro(tilemap_texture_general, source, final_dest, ORIGIN, 0.0, tint);
    }

    if tile.trench_directions_corners_special_crust & TrenchDirections.SOUTH_EAST {
        source.x = TRENCH_CORNER_SPECIAL_CRUST_SOUTH_EAST_SPRITE_SOURCE_COL * TILEMAP_GENERAL_TILE_WIDTH;
        source.y = TRENCH_CORNER_SPECIAL_CRUST_SOUTH_EAST_SPRITE_SOURCE_ROW * TILEMAP_GENERAL_TILE_HEIGHT;
        
        final_dest := Rectangle.{
            dest.x + TILEMAP_GENERAL_TILE_HEIGHT * 0.5,
            dest.y + TILEMAP_GENERAL_TILE_HEIGHT * 1.5,
            dest.width, dest.height,
        };
    
        tint := ifx tile.trench_directions_dark & TrenchDirections.SOUTH then DARKGRAY else WHITE;

        DrawTexturePro(tilemap_texture_general, source, final_dest, ORIGIN, 0.0, tint);
    }

    if tile.trench_directions_corners_special_crust & TrenchDirections.SOUTH_WEST {
        source.x = TRENCH_CORNER_SPECIAL_CRUST_SOUTH_WEST_SPRITE_SOURCE_COL * TILEMAP_GENERAL_TILE_WIDTH;
        source.y = TRENCH_CORNER_SPECIAL_CRUST_SOUTH_WEST_SPRITE_SOURCE_ROW * TILEMAP_GENERAL_TILE_HEIGHT;
        
        final_dest := Rectangle.{
            dest.x + TILEMAP_GENERAL_TILE_HEIGHT * 0.5,
            dest.y + TILEMAP_GENERAL_TILE_HEIGHT * 1.5,
            dest.width, dest.height,
        };

        tint := ifx tile.trench_directions_dark & TrenchDirections.SOUTH then DARKGRAY else WHITE;

        DrawTexturePro(tilemap_texture_general, source, final_dest, ORIGIN, 0.0, tint);
    }
}

LiquidType :: enum {
    WATER;
    LAVA;
}

determine_rotation_of_liquid_flowing_sprite :: (tile_id: s32, liquid_type: LiquidType) -> float {
    north_tile_id : s32 = tile_id - xx context.world_rows;
    south_tile_id : s32 = tile_id + xx context.world_rows;
    east_tile_id  : s32 = tile_id + 1;
    west_tile_id  : s32 = tile_id - 1;

    is_neighbor_north_liquid_still := ifx liquid_type == .LAVA then is_tile_lava_still(north_tile_id) else is_tile_water_still(north_tile_id);
    is_neighbor_south_liquid_still := ifx liquid_type == .LAVA then is_tile_lava_still(south_tile_id) else is_tile_water_still(south_tile_id);
    is_neighbor_east_liquid_still  := ifx liquid_type == .LAVA then is_tile_lava_still(east_tile_id) else is_tile_water_still(east_tile_id);
    is_neighbor_west_liquid_still  := ifx liquid_type == .LAVA then is_tile_lava_still(west_tile_id) else is_tile_water_still(west_tile_id);

    if (
        is_neighbor_north_liquid_still  &&
        !is_neighbor_south_liquid_still &&
        !is_neighbor_east_liquid_still  &&
        !is_neighbor_west_liquid_still
    ) return 0;

    if (
        !is_neighbor_north_liquid_still &&
        is_neighbor_south_liquid_still  &&
        !is_neighbor_east_liquid_still  &&
        !is_neighbor_west_liquid_still
    ) return 180; // Flow to the left if the only lava around is to the right

    if is_neighbor_east_liquid_still return 90;
    if is_neighbor_west_liquid_still return 270;

    return 0;
}

draw_particle :: (particle: Particle) {
    assert(particle.size > 0);

    particle_dest_x_modifier : s32 = 0;

    for particle_sprite: particle.sprites {
        dest_sprite := Rectangle.{
            particle.position.x + read_then_increment(*particle_dest_x_modifier, xx (particle.size * 0.75)),
            particle.position.y,
            particle.size,
            particle.size,
        };

        source := Rectangle.{
            xx (particle_sprite.texture_source_col * TILEMAP_GENERAL_TILE_WIDTH),
            xx (particle_sprite.texture_source_row * TILEMAP_GENERAL_TILE_HEIGHT),
            TILEMAP_GENERAL_TILE_WIDTH,
            TILEMAP_GENERAL_TILE_HEIGHT,
        };

        DrawTexturePro(
            particle_sprite.texture,
            source,
            dest_sprite,
            Vector2.{ particle.size * 0.5, particle.size * 0.5 },
            particle.rotation,
            Color.{ particle_sprite.tint.r, particle_sprite.tint.g, particle_sprite.tint.b, xx (particle.opacity * 255) }
        );
    }
}

create_alert :: (alert_type: AlertType, pos: Vector2) -> Alert {
    color: Color;

    if #complete alert_type == {
        case .WATER;    
            context.game_state.alert_banner_text = "Water has been released!";
            color = RED;
        case .LAVA;     
            context.game_state.alert_banner_text = "Lava has been released!";
            color = RED;
        case .GOBLINS;  
            context.game_state.alert_banner_text = "A dwarf revealed a goblin cave!";
            color = RED;
        case .TREASURE; 
            context.game_state.alert_banner_text = "A dwarf revealed a treasure cave!";
            color = GREEN;
        case .HOME_BASE_UNDER_ATTACK;
            context.game_state.alert_banner_text = "Your home base is under attack!";
            color = RED;
        case .OUTPOST_UNDER_ATTACK;
            context.game_state.alert_banner_text = "An outpost is under attack!";
            color = RED;
        case .SHAMAN;
            context.game_state.alert_banner_text = "A dwarf has disturbed a shaman!";
            color = RED;
        case .SPIDER_QUEEN;
            context.game_state.alert_banner_text = "A dwarf has disturbed a spider queen!";
            color = RED;
    }

    context.game_state.alert_banner_text_ms    = ALERT_BANNER_TEXT_MS;
    context.game_state.alert_banner_text_color = color;
        
    alert := Alert.{
        pos          = pos,
        seen         = false,
        color        = color,
        alert_type   = alert_type,
        time_left_ms = ALERT_TIME_TO_LIVE_MS,
    };

    array_add(*alerts, alert);

    return alert;
}

// Returns the screen-space coordinate to draw the warning indicator
get_indicator_pos :: (warning_pos_in_screen_space: Vector2, padding: float) -> (is_event_offscreen: bool, indicator_pos: Vector2) {
    screen_center := Vector2.{ GetScreenWidth() * 0.5, GetScreenHeight() * 0.5 };
    
    // Direction vector from center to target
    dx := warning_pos_in_screen_space.x - screen_center.x;
    dy := warning_pos_in_screen_space.y - screen_center.y;
    
    // If the target is exactly at the center, return center to avoid division by zero
    if dx == 0.0 && dy == 0.0 return false, Vector2.{};
    
    // Calculate the bounded area (half-extents minus the sprite padding)
    bound_x := screen_center.x - padding;
    bound_y := screen_center.y - padding;
    
    // Calculate scale factors to hit the X and Y edges
    // Use an arbitrarily large number if dx or dy is 0 to simulate infinity
    scale_x := ifx dx != 0.0 then bound_x / abs(dx) else 1000000.0;
    scale_y := ifx dy != 0.0 then bound_y / abs(dy) else 1000000.0;
    
    // The intersection is determined by whichever axis is hit first
    scale := ifx scale_x < scale_y then scale_x else scale_y;
    
    // If scale > 1.0, the target is already ON screen (inside the padded area)
    if scale > 1.0 return false, Vector2.{};
    
    return true, Vector2.{ screen_center.x + (dx * scale), screen_center.y + (dy * scale)};
}

draw_warning_rings_if_necessary :: (dwarf_center: Vector2, liquid_type: LiquidType) {
    dwarf_tile_id := get_tile_id_by_pos(dwarf_center);
    dwarf_is_getting_dangerously_close_to_liquid := ifx liquid_type == .WATER
        then is_tile_warning_water(dwarf_tile_id)
        else is_tile_warning_lava(dwarf_tile_id);
    
    if dwarf_is_getting_dangerously_close_to_liquid {
        draw_offscreen_notification(dwarf_center, true, ORANGE);
    }
}

draw_offscreen_notification :: (center_pos: Vector2, is_warning: bool, color: Color) {
    center_pos_in_screen_space := GetWorldToScreen2D(center_pos, context.camera);
    is_offscreen, indicator_pos := get_indicator_pos(center_pos_in_screen_space, NOTIFICATION_RADIUS);
    // assert(is_offscreen);
    if !is_offscreen then return;

    // Draw main warning bubble
    DrawCircleV(indicator_pos, NOTIFICATION_RADIUS, color);

    get_pulse_parameters :: (t: int) -> (radius: float, alpha: u8) {
        d : int   = t % 31;
        r : float = xx (NOTIFICATION_RADIUS + d);
        a : u8    = xx (255 - 8.5 * d);

        return r, a;
    }

    r1, a1 := get_pulse_parameters(xx (GetTime() * 100) + 0);
    r2, a2 := get_pulse_parameters(xx (GetTime() * 100) + 20);
    r3, a3 := get_pulse_parameters(xx (GetTime() * 100) + 40);

    // Draw pulses
    DrawRing(indicator_pos, r1, r1 + 2.0, 0, 360, 0, Color.{ color.r, color.g, color.b, a1 });
    DrawRing(indicator_pos, r2, r2 + 2.0, 0, 360, 0, Color.{ color.r, color.g, color.b, a2 });
    DrawRing(indicator_pos, r3, r3 + 2.0, 0, 360, 0, Color.{ color.r, color.g, color.b, a3 });
}

inflict_non_dwarf_liquid_consequences :: (tile_id: s32) {
    game_over_if_touching_home_base(tile_id);
    destroy_any_dynamite_touching_tile_id(tile_id);
}

poor_mans_measure_text :: (text: string, font_size: int) -> Vector2 {
    if text.count == 0 return Vector2.{ 0, 0 };
    return Vector2.{ xx (text.count * font_size), xx font_size };
}

get_previous_tile_id :: (entity: Goblin) -> s32 {
    assert_soft(entity.tile_ids_on_path.count > 0, "Tried getting entity %'s previous tile id, but entity wasn't even going anywhere\n", entity.id);

    if #complete entity.state == {
        case .IDLE;      #through;
        case .DECIDING;  #through;
        case .ATTACKING; return get_tile_id_by_pos(entity.pos);

        case .MOVING;
            for DIRECTIONS_CARDINAL {
                if entity.direction == it {
                    opposite_direction := opposite_cardinal_direction(it);
                    return get_neighbor_tile_id_by_direction(entity.tile_ids_on_path.data[0], opposite_direction);
                }
            }
    }

    assert_soft(false, "Tried getting entity %'s previous tile id but didn't find shit\n", entity.id);
    return -1;
}

get_previous_tile_id :: (entity: Dwarf) -> s32 {
    assert_soft(entity.tile_ids_on_path.count > 0, "Tried getting entity %'s previous tile id, but entity wasn't even going anywhere\n", entity.id);

    if #complete entity.state == {
        case .MINING;    #through;
        case .IDLE;      #through;
        case .DECIDING;  #through;
        case .FIRED_BY_CANNON;  #through;
        case .ATTACKING; return get_tile_id_by_pos(entity.pos);

        case .MOVING;
            for DIRECTIONS_CARDINAL {
                if entity.direction == it {
                    opposite_direction := opposite_cardinal_direction(it);
                    return get_neighbor_tile_id_by_direction(entity.tile_ids_on_path.data[0], opposite_direction);
                }
            }
    }

    assert_soft(false, "Tried getting entity %'s previous tile id but didn't find shit\n", entity.id);
    return -1;
}

// TODO: use this everywhere
set_tile_ids_on_path :: (entity: *$T/interface Moveable, tile_ids: *[] s32) {
    assert(tile_ids.count > 0, "Tried to set entity % tile ids to an empty path\n", entity.id);
    // TODO: assert right on tile

    goblin_tile_id := get_tile_id_by_pos(entity.pos);

    if tile_ids.data[0] == goblin_tile_id {
        tile_ids.data  += 1;
        tile_ids.count -= 1;
    }
    
    array_reset(*entity.tile_ids_on_path);
    array_copy(*entity.tile_ids_on_path, tile_ids.*);
}

dwarf_warrior_patrol :: (dwarf: *Dwarf) -> continued_patrol: bool {
    dwarf_tile_id := entity_get_canonical_tile_id(dwarf);
    tile_id_one_ahead := get_tile_id_one_ahead_in_direction(dwarf_tile_id, dwarf.direction);
    tile_id_to_move_to: s32 = 0;

    // If we are on the outpost floor to which we are assigned, then go straight
    // for as long as you can. If you run into another dwarf, turn around. If you
    // run into a tile that is not the outpost floor, then check left and right
    // for more outpost floor.
    if is_tile_outpost_floor(tile_id_one_ahead) || is_tile_home_base_floor(tile_id_one_ahead) {
        array_reset(*dwarf.tile_ids_on_path); // We probably don't need to reset this here, but let's do it anyways.
        tile_has_dwarf_on_it := table_contains(*tile_id_to_dwarf, tile_id_one_ahead);

        if tile_has_dwarf_on_it {
            direction_behind_dwarf := opposite_cardinal_direction(dwarf.direction);
            tile_id_one_behind := get_tile_id_one_ahead_in_direction(dwarf_tile_id, direction_behind_dwarf);
            tile_id_to_move_to = tile_id_one_behind;
        } else {
            tile_id_to_move_to = tile_id_one_ahead;
        }
    } else {
        direction_to_the_left  := get_direction_to_the_left(dwarf.direction);
        direction_to_the_right := get_direction_to_the_right(dwarf.direction);

        tile_id_to_the_left  := get_tile_id_one_ahead_in_direction(dwarf_tile_id, direction_to_the_left);
        tile_id_to_the_right := get_tile_id_one_ahead_in_direction(dwarf_tile_id, direction_to_the_right);

        if is_tile_outpost_floor(tile_id_to_the_left) || is_tile_home_base_floor(tile_id_to_the_left) {
            tile_to_the_left_has_dwarf_on_it := table_contains(*tile_id_to_dwarf, tile_id_to_the_left);
            if tile_to_the_left_has_dwarf_on_it {
                direction_behind_dwarf := opposite_cardinal_direction(dwarf.direction);
                tile_id_one_behind := get_tile_id_one_ahead_in_direction(dwarf_tile_id, direction_behind_dwarf);
                tile_id_to_move_to = tile_id_one_behind;
            } else {
                tile_id_to_move_to = tile_id_to_the_left;
            }
        }
        else if is_tile_outpost_floor(tile_id_to_the_right) || is_tile_home_base_floor(tile_id_to_the_right) {
            tile_to_the_right_has_dwarf_on_it := table_contains(*tile_id_to_dwarf, tile_id_to_the_right);
            if tile_to_the_right_has_dwarf_on_it {
                direction_behind_dwarf := opposite_cardinal_direction(dwarf.direction);
                tile_id_one_behind := get_tile_id_one_ahead_in_direction(dwarf_tile_id, direction_behind_dwarf);
                tile_id_to_move_to = tile_id_one_behind;
            } else {
                tile_id_to_move_to = tile_id_to_the_right;
            }
        }
    }

    // If there we no outpost floors, you're not on patrol. This means that you
    // just need to wander like a normal miner dwarf, with the exception that
    // you shouldn't try to mine through walls. This is handled elsewhere.
    if tile_id_to_move_to == 0 return false;

    dwarf_tile_set(dwarf, tile_id_to_move_to);
    return true;
}

DealWithNearbyEnemyResult :: enum {
    NEARBY_ENEMY_FOUND;
    NEARBY_ENEMY_NOT_FOUND;
}

deal_with_nearby_enemies :: (dwarf: *Dwarf) -> DealWithNearbyEnemyResult {
    // TODO: assert dwarf is directly on tile, I think
    dwarf_tile_id := entity_get_canonical_tile_id(dwarf);
    
    detected_goblin, goblin, tile_ids_to_goblin_target := detect_entity_within_radius(Goblin, dwarf_tile_id, 3, true, dwarf.id);
    detected_shaman, shaman, tile_ids_to_shaman_target := detect_entity_within_radius(Shaman, dwarf_tile_id, 3, true, dwarf.id);
    detected_spider_queen, spider_queen, tile_ids_to_spider_queen_target := detect_entity_within_radius(SpiderQueen, dwarf_tile_id, 3, true, dwarf.id);
    detected_spider, spider, tile_ids_to_spider_target := detect_entity_within_radius(Spider, dwarf_tile_id, 3, true, dwarf.id);
    detected := detected_goblin || detected_shaman || detected_spider_queen;
    
    if detected {
        entity: *Entity;
        tile_ids_to_target: [..] s32;
        if detected_goblin {
            entity = cast(*Entity) *goblin;
            tile_ids_to_target = tile_ids_to_goblin_target;
        }
        else if detected_shaman {
            entity = cast(*Entity) *shaman;
            tile_ids_to_target = tile_ids_to_shaman_target;
        }
        else if detected_spider_queen {
            entity = cast(*Entity) *spider_queen;
            tile_ids_to_target = tile_ids_to_spider_queen_target;
        }
        else if detected_spider {
            entity = cast(*Entity) *spider;
            tile_ids_to_target = tile_ids_to_spider_target;
        }
        else {
            assert_soft(false, "Dwarf % thought he detected an enemy, but actually didn't", dwarf.id);
        }

        particle_create_dwarf_aggro(dwarf.pos, dwarf.id);

        dwarf.entity_id_attacking = entity.id;

        assert_soft(tile_ids_to_target.count > 0, "Dwarf % detected enemy entity % is right on top of him, or is moving right on top of him\n", dwarf.id, entity.id);
        if tile_ids_to_target.count > 0 {
            entity_tile_id := tile_ids_to_target[tile_ids_to_target.count - 1];

            // If the dwarf is right up against where it's going to attack the enemy already, then start fighting
            if is_tile_id_neighbor_of_tile_id_cardinal(dwarf_tile_id, entity_tile_id) {
                dwarf_transition_state(dwarf, .ATTACKING);
                dwarf.is_moving_quickly = false;
            } else if dwarf.dwarf_type == .WARRIOR {
                dwarf_tile_ids_to_target_set(dwarf, tile_ids_to_target);

                dwarf.is_moving_quickly = true;
            }
        }
    }

    return ifx detected then .NEARBY_ENEMY_FOUND else .NEARBY_ENEMY_NOT_FOUND;
}

// TODO: Different file?
// TODO: fancy macro or metaprogram or something to generate these?
dwarf_get_dig_damage :: (dwarf: Dwarf) -> s32 {
    if #complete dwarf.dwarf_type == {
        case .MINER;   return DWARF_MINER_DAMAGE_DIG_PER_SWING;
        case .WARRIOR; return DWARF_WARRIOR_DAMAGE_DIG_PER_SWING;
    }
}

dwarf_get_attack_damage :: (dwarf: Dwarf) -> s32 {
    if #complete dwarf.dwarf_type == {
        case .MINER;   return DWARF_MINER_DAMAGE_ATTACK_PER_SWING;
        case .WARRIOR; return DWARF_WARRIOR_DAMAGE_ATTACK_PER_SWING;
    }
}

dwarf_get_hit_chance :: (dwarf: Dwarf) -> float {
    if #complete dwarf.dwarf_type == {
        case .MINER;   return DWARF_MINER_HIT_CHANCE;
        case .WARRIOR; return DWARF_WARRIOR_HIT_CHANCE;
    }
}

dwarf_get_mining_cooldown :: (dwarf: Dwarf) -> s32 {
    if #complete dwarf.dwarf_type == {
        case .MINER;   return DWARF_MINER_DIG_COOLDOWN_MS;
        case .WARRIOR; return DWARF_WARRIOR_DIG_COOLDOWN_MS;
    }
}

dwarf_get_attack_cooldown :: (dwarf: Dwarf) -> s32 {
    if #complete dwarf.dwarf_type == {
        case .MINER;   return DWARF_MINER_ATTACK_COOLDOWN_MS;
        case .WARRIOR; return DWARF_WARRIOR_ATTACK_COOLDOWN_MS;
    }
}

dwarf_get_attack_cooldown_by_type :: (dwarf_type: DwarfType) -> s32 {
    if #complete dwarf_type == {
        case .MINER;   return DWARF_MINER_ATTACK_COOLDOWN_MS;
        case .WARRIOR; return DWARF_WARRIOR_ATTACK_COOLDOWN_MS;
    }
}

dwarf_starting_hp_by_type :: (dwarf_type: DwarfType) -> s32 {
    if #complete dwarf_type == {
        case .MINER;   return DWARF_MINER_STARTING_HP;
        case .WARRIOR; return DWARF_WARRIOR_STARTING_HP;
    }
}

direction_is_cardinal :: (direction: Direction) -> bool {
    return direction == .NORTH || direction == .SOUTH || direction == .EAST || direction == .WEST;
}

opposite_cardinal_direction :: (direction: Direction) -> Direction {
    if direction == .NORTH return .SOUTH;
    if direction == .SOUTH return .NORTH;
    if direction == .EAST  return .WEST;
    if direction == .WEST  return .EAST;
    assert_soft(false, "I don't think this should happen idk (direction: %)\n", direction);
    return .CENTER; // return center to keep the compiler happy
}

get_tile_id_one_ahead_in_direction :: (source_tile_id: s32, direction: Direction) -> s32 {
    if direction == {
        case .NORTH;
            assert_soft(source_tile_id > context.world_cols);
            return source_tile_id - cast(s32) context.world_cols;
        case .SOUTH;
            assert_soft(source_tile_id < context.world_cols * context.world_rows - context.world_cols);
            return source_tile_id + cast(s32) context.world_cols;
        case .EAST;
            assert_soft(source_tile_id % context.world_cols != 0);
            return source_tile_id + 1;
        case .WEST;
            assert_soft(source_tile_id % context.world_cols != 1);
            return source_tile_id - 1;
        case;
            assert_soft(false, "Expected cardinal direction, but got %", direction);
            return -1;
    }
}

get_direction_to_the_left :: (direction: Direction) -> Direction {
    if direction == {
        case .NORTH; return .WEST;
        case .SOUTH; return .EAST;
        case .EAST;  return .NORTH;
        case .WEST;  return .SOUTH;
        case;
            assert_soft(false, "Expected cardinal direction");
            return .CENTER;
    }
}

get_direction_to_the_right :: (direction: Direction) -> Direction {
    if direction == {
        case .NORTH; return .EAST;
        case .SOUTH; return .WEST;
        case .EAST;  return .SOUTH;
        case .WEST;  return .NORTH;
        case;
            assert_soft(false, "Expected cardinal direction");
            return .CENTER;
    }
}

reset_memory :: () {
    data_folder = "";

    path_being_traced_1 = Path.{};
    path_being_traced_2 = Path.{};

    array_reset(*alerts);

    array_reset(*shamans);
    table_reset(*shaman_id_to_index);
    table_reset(*tile_ids_to_shamans);

    array_reset(*spider_queens);
    table_reset(*spider_queen_id_to_index);
    table_reset(*tile_ids_to_spider_queens);

    array_reset(*spiders);
    table_reset(*spider_id_to_index);
    table_reset(*tile_ids_to_spiders);

    array_reset(*outposts);
    table_reset(*outpost_id_to_index);
    table_reset(*tile_ids_to_outposts);

    array_reset(*dwarves);
    table_reset(*dwarf_id_to_index);
    table_reset(*tile_id_to_dwarf);

    array_reset(*goblins);
    table_reset(*goblin_id_to_index);
    table_reset(*tile_ids_to_goblins);

    array_reset(*paths);

    array_reset(*particles);
    table_reset(*particle_id_to_index);
    
    array_reset(*context.tiles);
    table_reset(*context.tile_ids_to_index);

    entity_id_counter   = 0;
    control_id_counter  = 0;
    particle_id_counter = 0;
}

get_world_width :: () -> int {
    return context.world_cols * TILEMAP_GENERAL_WORLD_WIDTH;
}

get_world_height :: () -> int {
    return context.world_rows * TILEMAP_GENERAL_WORLD_HEIGHT;
}

dwarf_transition_state :: (dwarf: *Dwarf, new_state: DwarfState) {
    // What to do when exiting these states
    if #complete dwarf.state == {
        case .ATTACKING;
            dwarf.entity_id_attacking = 0;
        case .MINING;
            dwarf.tile_id_mining = 0;
        case .FIRED_BY_CANNON;
            dwarf.tile_id_mining = 0;
            array_reset(*dwarf.tile_ids_on_path);
            for *anim: dwarf.animations anim.rotation = 0;

        case .MOVING;
        case .IDLE;
        case .DECIDING;
    }

    dwarf.state = new_state;

    // What to do when entering these states
    if #complete new_state == {
        case .ATTACKING;
            array_reset(*dwarf.tile_ids_on_path);
            
            if #complete dwarf.dwarf_type == {
                case .MINER;
                    if dwarf.direction == .NORTH then entity_set_active_animation(dwarf, xx DwarfAnimationMiner.MINE_UP);
                    if dwarf.direction == .SOUTH then entity_set_active_animation(dwarf, xx DwarfAnimationMiner.MINE_DOWN);
                    if dwarf.direction == .EAST  then entity_set_active_animation(dwarf, xx DwarfAnimationMiner.MINE_SIDE);
                    if dwarf.direction == .WEST  then entity_set_active_animation(dwarf, xx DwarfAnimationMiner.MINE_SIDE);
                case .WARRIOR;
                    if dwarf.direction == .NORTH then entity_set_active_animation(dwarf, xx DwarfAnimationWarrior.ATTACK_UP);
                    if dwarf.direction == .SOUTH then entity_set_active_animation(dwarf, xx DwarfAnimationWarrior.ATTACK_DOWN);
                    if dwarf.direction == .EAST  then entity_set_active_animation(dwarf, xx DwarfAnimationWarrior.ATTACK_SIDE);
                    if dwarf.direction == .WEST  then entity_set_active_animation(dwarf, xx DwarfAnimationWarrior.ATTACK_SIDE);
            }

        case .DECIDING;

        case .IDLE;
            if #complete dwarf.dwarf_type == {
                case .MINER;   entity_set_active_animation(dwarf, xx DwarfAnimationMiner.IDLE);
                case .WARRIOR; entity_set_active_animation(dwarf, xx DwarfAnimationWarrior.IDLE);
            }

        case .MINING;
            if #complete dwarf.dwarf_type == {
                case .MINER;
                    if dwarf.direction == .NORTH then entity_set_active_animation(dwarf, xx DwarfAnimationMiner.MINE_UP);
                    if dwarf.direction == .SOUTH then entity_set_active_animation(dwarf, xx DwarfAnimationMiner.MINE_DOWN);
                    if dwarf.direction == .EAST  then entity_set_active_animation(dwarf, xx DwarfAnimationMiner.MINE_SIDE);
                    if dwarf.direction == .WEST  then entity_set_active_animation(dwarf, xx DwarfAnimationMiner.MINE_SIDE);
                case .WARRIOR;
                    if dwarf.direction == .NORTH then entity_set_active_animation(dwarf, xx DwarfAnimationWarrior.ATTACK_UP);
                    if dwarf.direction == .SOUTH then entity_set_active_animation(dwarf, xx DwarfAnimationWarrior.ATTACK_DOWN);
                    if dwarf.direction == .EAST  then entity_set_active_animation(dwarf, xx DwarfAnimationWarrior.ATTACK_SIDE);
                    if dwarf.direction == .WEST  then entity_set_active_animation(dwarf, xx DwarfAnimationWarrior.ATTACK_SIDE);
            }

        case .MOVING;
            if #complete dwarf.dwarf_type == {
                case .MINER;   entity_set_active_animation(dwarf, xx DwarfAnimationMiner.WALK);
                case .WARRIOR; entity_set_active_animation(dwarf, xx DwarfAnimationWarrior.WALK);   
            }
        case .FIRED_BY_CANNON;
    }
}

goblin_transition_state :: (goblin: *Goblin, new_state: GoblinState) {
    // What to do when exiting these states
    if #complete goblin.state == {
        case .IDLE;
        case .DECIDING;
        case .MOVING;
        case .ATTACKING; goblin.entity_id_attacking = 0;
    }

    goblin.state = new_state;

    // What to do when entering these states
    if #complete new_state == {
        case .IDLE;      entity_set_active_animation(goblin, xx GoblinAnimation.IDLE);
        case .DECIDING;        
        case .MOVING;    entity_set_active_animation(goblin, xx GoblinAnimation.WALK);
        case .ATTACKING; entity_set_active_animation(goblin, xx GoblinAnimation.ATTACK);
    }
}

shaman_transition_state :: (shaman: *Shaman, new_state: ShamanState) {
    // What to do when exiting these states
    if #complete shaman.state == {
        case .REVEALING;
        case .IDLE;
        case .ATTACKING;
        case .SUMMONING;
    }

    shaman.state = new_state;

    // What to do when entering these states
    if #complete new_state == {
        case .REVEALING;
        case .IDLE;      entity_set_active_animation(shaman, xx ShamanAnimation.IDLE);
        case .ATTACKING; //shaman_set_attack_animation_based_on_direction(shaman);
        case .SUMMONING;
    }
}

spider_queen_transition_state :: (spider_queen: *SpiderQueen, new_state: SpiderQueenState) {
    if spider_queen.state == new_state {
        print("WARN: Spider queen tried to transition to state %, but was already in that state\n", spider_queen.state);
        return;
    }

    // What to do when exiting these states
    if #complete spider_queen.state == {
        case .REVEALING;
        case .IDLE;
        case .ATTACKING;
        case .SUMMONING;
        case .WEBBING;
    }

    spider_queen.state = new_state;

    // What to do when entering these states
    if #complete new_state == {
        case .REVEALING;
        case .IDLE;      entity_set_active_animation(spider_queen, xx SpiderQueenAnimation.IDLE);
        case .ATTACKING; entity_set_attack_animation_based_on_direction(spider_queen);
        case .SUMMONING;
        case .WEBBING;
    }
}

spider_transition_state :: (spider: *Spider, new_state: SpiderState) {
    if spider.state == new_state {
        print("WARN: Spider tried to transition to state %, but was already in that state\n", spider.state);
        return;
    }

    // What to do when exiting these states
    if #complete spider.state == {
        case .IDLE;
        case .DECIDING;
        case .MOVING;
        case .ATTACKING;
    }

    spider.state = new_state;

    // What to do when entering these states
    if #complete new_state == {
        case .IDLE;      entity_set_active_animation(spider, xx SpiderAnimation.IDLE);
        case .DECIDING;
        case .MOVING;
        case .ATTACKING; entity_set_attack_animation_based_on_direction(spider);
    }
}

SetDwarfRandomNewTargetReturnStatus :: enum {
    DIRECTION_FOUND;
    NO_DIRECTION_FOUND;
}

try_to_set_dwarf_random_new_target :: (dwarf: *Dwarf, force: bool) -> SetDwarfRandomNewTargetReturnStatus {
    dwarf_tile_id_current := get_tile_id_by_pos(dwarf.pos);
    can_target_unmined_tiles := dwarf.dwarf_type == .MINER;

    // Enumerate the different directions the dwarf can go
    is_north_valid := ifx can_target_unmined_tiles
        then is_tile_id_walkable_or_mineable_for_entity(get_neighbor_tile_id_by_direction(dwarf_tile_id_current, .NORTH), dwarf.id)
        else             is_tile_id_walkable_for_entity(get_neighbor_tile_id_by_direction(dwarf_tile_id_current, .NORTH), dwarf.id);

    is_south_valid := ifx can_target_unmined_tiles
        then is_tile_id_walkable_or_mineable_for_entity(get_neighbor_tile_id_by_direction(dwarf_tile_id_current, .SOUTH), dwarf.id)
        else             is_tile_id_walkable_for_entity(get_neighbor_tile_id_by_direction(dwarf_tile_id_current, .SOUTH), dwarf.id);

    is_east_valid  := ifx can_target_unmined_tiles
        then is_tile_id_walkable_or_mineable_for_entity(get_neighbor_tile_id_by_direction(dwarf_tile_id_current, .EAST), dwarf.id)
        else             is_tile_id_walkable_for_entity(get_neighbor_tile_id_by_direction(dwarf_tile_id_current, .EAST), dwarf.id);

    is_west_valid  := ifx can_target_unmined_tiles
        then is_tile_id_walkable_or_mineable_for_entity(get_neighbor_tile_id_by_direction(dwarf_tile_id_current, .WEST), dwarf.id)
        else             is_tile_id_walkable_for_entity(get_neighbor_tile_id_by_direction(dwarf_tile_id_current, .WEST), dwarf.id);

    if !is_north_valid && !is_south_valid && !is_east_valid && !is_west_valid return .NO_DIRECTION_FOUND;

    new_direction := dwarf.direction;

    change_direction_rng := random_get_within_range(0, 1);
    if force || change_direction_rng < 0.1 || !can_target_unmined_tiles {

        go_left := change_direction_rng < 0.05;

        if dwarf.direction == .NORTH {
            if go_left {
                if      is_west_valid  new_direction = .WEST;
                else if is_east_valid  new_direction = .EAST;
                else if is_north_valid new_direction = .NORTH;
                else                   new_direction = .SOUTH;
            } else {
                if      is_east_valid  new_direction = .EAST;
                else if is_west_valid  new_direction = .WEST;
                else if is_north_valid new_direction = .NORTH;
                else                   new_direction = .SOUTH;
            }
        }
        else if dwarf.direction == .SOUTH {
            if go_left {
                if      is_east_valid  new_direction = .EAST;
                else if is_west_valid  new_direction = .WEST;
                else if is_south_valid new_direction = .SOUTH;
                else                   new_direction = .NORTH;
            } else {
                if      is_west_valid  new_direction = .WEST;
                else if is_east_valid  new_direction = .EAST;
                else if is_south_valid new_direction = .SOUTH;
                else                   new_direction = .NORTH;
            }
        }
        else if dwarf.direction == .EAST  {
            if go_left {
                if      is_south_valid new_direction = .SOUTH;
                else if is_north_valid new_direction = .NORTH;
                else if is_east_valid  new_direction = .EAST;
                else                   new_direction = .WEST;
            } else {
                if      is_north_valid new_direction = .NORTH;
                else if is_south_valid new_direction = .SOUTH;
                else if is_east_valid  new_direction = .EAST;
                else                   new_direction = .WEST;
            }
        }
        else if dwarf.direction == .WEST  {
            if go_left {
                if      is_south_valid new_direction = .SOUTH;
                else if is_north_valid new_direction = .NORTH;
                else if is_west_valid  new_direction = .WEST;
                else                   new_direction = .EAST;
            } else {
                if      is_south_valid new_direction = .SOUTH;
                else if is_north_valid new_direction = .NORTH;
                else if is_west_valid  new_direction = .WEST;
                else                   new_direction = .EAST;
            }
        }
        // TODO: #complete this somehow so we don't need this assert
        else {
            print_vars(is_north_valid, is_south_valid, is_east_valid, is_west_valid, dwarf.*);
            assert_soft(false, "Expected at least one direction to be valid, but found none for dwarf %\n", dwarf.id);
        }

    }

    if new_direction == .NORTH && !is_north_valid return .NO_DIRECTION_FOUND;
    if new_direction == .SOUTH && !is_south_valid return .NO_DIRECTION_FOUND;
    if new_direction == .EAST &&  !is_east_valid  return .NO_DIRECTION_FOUND;
    if new_direction == .WEST &&  !is_west_valid  return .NO_DIRECTION_FOUND;

    dwarf.direction = new_direction;
    dwarf_tile_id := get_tile_id_by_pos(dwarf.pos);
    new_target_tile_id := get_neighbor_tile_id_by_direction(dwarf_tile_id, new_direction);

    dwarf_tile_set(dwarf, new_target_tile_id);

    return .DIRECTION_FOUND;
}

try_to_set_dwarf_target_to_one_block_in_the_direction_its_facing :: (dwarf: *Dwarf) -> SetDwarfRandomNewTargetReturnStatus {
    dwarf_tile_id_current := get_tile_id_by_pos(dwarf.pos);

    is_tile_valid := ifx dwarf.dwarf_type == .MINER
        then is_tile_id_walkable_or_mineable_for_entity(get_neighbor_tile_id_by_direction(dwarf_tile_id_current, dwarf.direction), dwarf.id)
        else is_tile_id_walkable_for_entity(get_neighbor_tile_id_by_direction(dwarf_tile_id_current, dwarf.direction), dwarf.id);
    if !is_tile_valid return .NO_DIRECTION_FOUND;

    new_target_tile_id := get_neighbor_tile_id_by_direction(dwarf_tile_id_current, dwarf.direction);

    dwarf_tile_set(dwarf, new_target_tile_id);

    return .DIRECTION_FOUND;
}

try_to_set_goblin_random_new_target :: (goblin: *Goblin) -> SetDwarfRandomNewTargetReturnStatus {
    goblin_tile_id_current := get_tile_id_by_pos(goblin.pos);

    // Enumerate the different directions the goblin can go
    is_north_valid := is_tile_id_walkable_for_entity(get_neighbor_tile_id_by_direction(goblin_tile_id_current, .NORTH), goblin.id);
    is_south_valid := is_tile_id_walkable_for_entity(get_neighbor_tile_id_by_direction(goblin_tile_id_current, .SOUTH), goblin.id);
    is_east_valid  := is_tile_id_walkable_for_entity(get_neighbor_tile_id_by_direction(goblin_tile_id_current, .EAST),  goblin.id);
    is_west_valid  := is_tile_id_walkable_for_entity(get_neighbor_tile_id_by_direction(goblin_tile_id_current, .WEST),  goblin.id);
    if !is_north_valid && !is_south_valid && !is_east_valid && !is_west_valid return .NO_DIRECTION_FOUND;

    new_direction := goblin.direction;

    change_direction_rng := random_get_within_range(0, 1);
    if change_direction_rng < 0.1 {
        go_left := change_direction_rng < 0.05;

        if goblin.direction == .NORTH {
            if go_left {
                if      is_west_valid  new_direction = .WEST;
                else if is_east_valid  new_direction = .EAST;
                else if is_north_valid new_direction = .NORTH;
                else                   new_direction = .SOUTH;
            } else {
                if      is_east_valid  new_direction = .EAST;
                else if is_west_valid  new_direction = .WEST;
                else if is_north_valid new_direction = .NORTH;
                else                   new_direction = .SOUTH;
            }
        }
        else if goblin.direction == .SOUTH {
            if go_left {
                if      is_east_valid  new_direction = .EAST;
                else if is_west_valid  new_direction = .WEST;
                else if is_south_valid new_direction = .SOUTH;
                else                   new_direction = .NORTH;
            } else {
                if      is_west_valid  new_direction = .WEST;
                else if is_east_valid  new_direction = .EAST;
                else if is_south_valid new_direction = .SOUTH;
                else                   new_direction = .NORTH;
            }
        }
        else if goblin.direction == .EAST  {
            if go_left {
                if      is_south_valid new_direction = .SOUTH;
                else if is_north_valid new_direction = .NORTH;
                else if is_east_valid  new_direction = .EAST;
                else                   new_direction = .WEST;
            } else {
                if      is_north_valid new_direction = .NORTH;
                else if is_south_valid new_direction = .SOUTH;
                else if is_east_valid  new_direction = .EAST;
                else                   new_direction = .WEST;
            }
        }
        else if goblin.direction == .WEST  {
            if go_left {
                if      is_south_valid new_direction = .SOUTH;
                else if is_north_valid new_direction = .NORTH;
                else if is_west_valid  new_direction = .WEST;
                else                   new_direction = .EAST;
            } else {
                if      is_south_valid new_direction = .SOUTH;
                else if is_north_valid new_direction = .NORTH;
                else if is_west_valid  new_direction = .WEST;
                else                   new_direction = .EAST;
            }
        }
        // TODO: #complete this somehow so we don't need this assert
        else {
            print_vars(is_north_valid, is_south_valid, is_east_valid, is_west_valid, goblin.*);
            assert_soft(false, "Expected at least one direction to be valid, but found none for goblin %\n", goblin.id);
        }

    }

    if new_direction == .NORTH && !is_north_valid return .NO_DIRECTION_FOUND;
    if new_direction == .SOUTH && !is_south_valid return .NO_DIRECTION_FOUND;
    if new_direction == .EAST &&  !is_east_valid  return .NO_DIRECTION_FOUND;
    if new_direction == .WEST &&  !is_west_valid  return .NO_DIRECTION_FOUND;

    goblin.direction = new_direction;
    goblin_tile_id := get_tile_id_by_pos(goblin.pos);
    new_target_tile_id := get_neighbor_tile_id_by_direction(goblin_tile_id, new_direction);

    // TODO: extract
    array_reset(*goblin.tile_ids_on_path);
    array_add(*goblin.tile_ids_on_path, new_target_tile_id);
    entity_set_direction_to_face_next_target(goblin);

    return .DIRECTION_FOUND;
}

can_entity_make_progress :: (entity: *$T/interface Moveable) -> bool {
    if entity.tile_ids_on_path.count == 0 return false;

    target_tile_id := entity.tile_ids_on_path[0];
    entity_tile_id := get_tile_id_by_pos(entity.pos);
    assert_soft(target_tile_id != entity_tile_id, "Entity is softlocked trying to get it the id it's already on, I think.", entity.id);

    return is_tile_id_walkable_for_entity(target_tile_id, entity_tile_id);
}

detect_neighbor :: (tile_id: s32, $entity_type: Type) -> neighbor_detected: bool, entity: *entity_type, direction: Direction
#modify { return uses_entity_with_as(cast(*Type_Info) entity_type); }
{
    tile_id_to_entity := entity_get_tile_id_to_entity(entity_type);

    for DIRECTIONS_COMPASS {
        dx := get_tile_direction_id_deltas(it)[0];
        dy := get_tile_direction_id_deltas(it)[1];

        neighbor_id := tile_id + dx + dy;
        found, entity := table_find(tile_id_to_entity, neighbor_id);
        if (found) return true, entity, it;
    }

    return false, null, .CENTER;
}

detect_neighbor_cardinal :: (tile_id: s32, $entity_type: Type) -> neighbor_detected: bool, entity: *entity_type, direction: Direction
#modify { return uses_entity_with_as(cast(*Type_Info) entity_type); }
{
    tile_id_to_entity := entity_get_tile_id_to_entity(entity_type);
    for DIRECTIONS_CARDINAL {
        dx := get_tile_direction_id_deltas(it)[0];
        dy := get_tile_direction_id_deltas(it)[1];

        neighbor_id := tile_id + dx + dy;
        found, neighbor := table_find(tile_id_to_entity, neighbor_id);
        if (found) return true, neighbor, it;
    }

    return false, null, .CENTER;
}

is_tile_id_neighbor_of_tile_id_cardinal :: (my_tile_id: s32, your_tile_id: s32) -> bool {
    return (
        my_tile_id == your_tile_id - xx context.world_cols || // north
        my_tile_id == your_tile_id + xx context.world_cols || // south
        my_tile_id == your_tile_id + 1          || // east
        my_tile_id == your_tile_id - 1             // west
    );
}

is_entity_cardinal_neighbor_of_other_entity :: (entity_1: Entity, entity_2: Entity) -> bool {
    entity_1_tile_ids := entity_get_tile_ids(entity_1);
    entity_2_tile_ids := entity_get_tile_ids(entity_2);
    for entity_1_tile_id: entity_1_tile_ids {
        for entity_2_tile_id: entity_2_tile_ids {
            if is_tile_id_neighbor_of_tile_id_cardinal(entity_1_tile_id, entity_2_tile_id) {
                return true;
            }
        }
    }
    return false;
}

taunt_dwarf :: (dwarf_id: s32, taunter_tile_id: s32) {
    found, dwarf_index := table_find(*dwarf_id_to_index, dwarf_id);
    assert(found);
    
    dwarf_tile_id := entity_get_canonical_tile_id(dwarves[dwarf_index]);
    direction_to_face_taunter : Direction;
    if      taunter_tile_id == dwarf_tile_id - xx context.world_rows direction_to_face_taunter = .NORTH;
    else if taunter_tile_id == dwarf_tile_id + xx context.world_rows direction_to_face_taunter = .SOUTH;
    else if taunter_tile_id == dwarf_tile_id + 1          direction_to_face_taunter = .EAST;
    else if taunter_tile_id == dwarf_tile_id - 1          direction_to_face_taunter = .WEST;
    else assert(false);

    array_reset(*dwarves[dwarf_index].tile_ids_on_path);
    dwarf_transition_state(*dwarves[dwarf_index], .ATTACKING);
    dwarves[dwarf_index].direction = direction_to_face_taunter;
}

move_one_step_towards_its_next_target_cardinal :: (entity: *$T/interface Moveable, speed: int) {
    target_pos := get_tile_pos_by_id(entity.tile_ids_on_path[0]);
    step_size  := cast(float) speed * context.dt_seconds;

    // Since movement is strictly cardinal, we only need to change X *or* Y.
    // (i.e. no vectors, no normalization, no square roots).
    if entity.pos.x < target_pos.x {
        entity.pos.x += step_size;
    } else if entity.pos.x > target_pos.x {
        entity.pos.x -= step_size;
    } else if entity.pos.y < target_pos.y {
        entity.pos.y += step_size;
    } else if entity.pos.y > target_pos.y {
        entity.pos.y -= step_size;
    } else {
        assert_soft(false, "Entity % had nowhere to go, even though it should have", entity.id);
    }
}



PARTICLE_SIZE_IN_WORLD :: 14;
PARTICLE_SIZE_IN_UI    :: 36;

draw_path_cost_particle :: (pos: Vector2, amount: int) {
    gold_particle_sprites : [..] ParticleSprite;
    
    add_number_to_particle_sprites(*gold_particle_sprites, amount, false);

    coin_sprite := ParticleSprite.{
        texture            = tilemap_texture_general,
        texture_source_row = 0,
        texture_source_col = 9,
        tint               = WHITE,
    };
    array_add(*gold_particle_sprites, coin_sprite);

    particle := Particle.{
        position      = pos,
        velocity      = Vector2.{ 0.0, PARTICLE_FLOAT_SPEED },
        size          = PARTICLE_SIZE_IN_UI,
        fade          = true,
        opacity       = 1,
        sprites       = gold_particle_sprites,
        time_left_ms  = PARTICLE_GOLD_TIME_TO_LIVE_MS,
        time_left_max = PARTICLE_GOLD_TIME_TO_LIVE_MS,
        step_function = steepstep,
    };

    draw_particle(particle);
}

particle_create_cannon_perimeter :: (orbital_angle: float, orbital_center: Vector2, orbital_radius: float) -> Particle {
    particle_id := increment_then_read(*particle_id_counter);

    particle_sprite := ParticleSprite.{
        texture            = tilemap_texture_general,
        texture_source_row = xx TILEMAP_SOURCE_RECT_ROW_CANNON_PERIMETER,
        texture_source_col = xx TILEMAP_SOURCE_RECT_COL_CANNON_PERIMETER,
        tint               = WHITE,
    };

    particle_sprites : [..] ParticleSprite;
    array_add(*particle_sprites, particle_sprite);

    pos := Vector2.{
        orbital_center.x + orbital_radius * cos(orbital_angle),
        orbital_center.y + orbital_radius * sin(orbital_angle),
    };

    particle := Particle.{
        id                  = particle_id,
        position            = pos,
        rotational_velocity = 25.0,
        orbital_center      = orbital_center,
        orbital_period      = 36000,
        orbital_angle       = orbital_angle,
        orbital_radius      = orbital_radius,
        size                = TILEMAP_GENERAL_WORLD_WIDTH,
        fade                = false,
        opacity             = 1,
        sprites             = particle_sprites,
        auto_remove         = false,
        step_function       = steepstep,
    };

    table_set(*particle_id_to_index, particle_id, particles.count);
    array_add(*particles, particle);

    return particle;
}

particle_create_cannon_perimeter_mouse :: () -> Particle {
    particle_id := increment_then_read(*particle_id_counter);

    particle_sprite := ParticleSprite.{
        texture            = tilemap_texture_general,
        texture_source_row = xx TILEMAP_SOURCE_RECT_ROW_CANNON_PERIMETER,
        texture_source_col = xx TILEMAP_SOURCE_RECT_COL_CANNON_PERIMETER,
        tint               = WHITE,
    };

    particle_sprites : [..] ParticleSprite;
    array_add(*particle_sprites, particle_sprite);

    particle := Particle.{
        id                  = particle_id,
        rotational_velocity = 25.0,
        size                = TILEMAP_GENERAL_WORLD_WIDTH,
        fade                = false,
        opacity             = 1,
        sprites             = particle_sprites,
        auto_remove         = false,
        follow_mouse        = true,
    };

    table_set(*particle_id_to_index, particle_id, particles.count);
    array_add(*particles, particle);

    return particle;
}

particle_create_iron_twinkle :: (pos: Vector2) -> Particle {
    particle_id := increment_then_read(*particle_id_counter);

    particle_sprites_iron_twinkle : [..] ParticleSprite;
    particle_sprite_iron_twinkle := ParticleSprite.{
        texture            = tilemap_texture_general,
        texture_source_row = PARTICLE_IRON_ORE_TWINKLE_SPRITE_SOURCE_ROW,
        texture_source_col = PARTICLE_IRON_ORE_TWINKLE_SPRITE_SOURCE_COL,
        tint               = WHITE,
    };
    array_add(*particle_sprites_iron_twinkle, particle_sprite_iron_twinkle);

    particle := Particle.{
        id                  = particle_id,
        position            = pos,
        rotational_velocity = 10,
        size                = PARTICLE_SIZE_IN_WORLD,
        fade                = true,
        opacity             = 1,
        sprites             = particle_sprites_iron_twinkle,
        auto_remove         = true,
        time_left_ms        = PARTICLE_IRON_ORE_TWINKLE_TIME_TO_LIVE_MS,
        time_left_max       = PARTICLE_IRON_ORE_TWINKLE_TIME_TO_LIVE_MS,
        step_function       = steepstep,
    };

    table_set(*particle_id_to_index, particle_id, particles.count);
    array_add(*particles, particle);

    return particle;
}

particle_create_gold_cost :: (pos: Vector2, amount: int, is_positive_connotation: bool) -> Particle {
    particle_id := increment_then_read(*particle_id_counter);

    gold_particle_sprites : [..] ParticleSprite;
    
    add_number_to_particle_sprites(*gold_particle_sprites, amount, is_positive_connotation);

    coin_sprite := ParticleSprite.{
        texture            = tilemap_texture_general,
        texture_source_row = 0,
        texture_source_col = 9,
        tint               = WHITE,
    };
    array_add(*gold_particle_sprites, coin_sprite);

    particle := Particle.{
        id                = particle_id,
        position          = pos,
        velocity          = Vector2.{ 0.0, PARTICLE_FLOAT_SPEED },
        size              = PARTICLE_SIZE_IN_WORLD,
        fade              = true,
        opacity           = 1,
        sprites           = gold_particle_sprites,
        auto_remove       = true,
        time_left_ms      = PARTICLE_GOLD_TIME_TO_LIVE_MS,
        time_left_max     = PARTICLE_GOLD_TIME_TO_LIVE_MS,
        step_function     = steepstep,
    };

    table_set(*particle_id_to_index, particle_id, particles.count);
    array_add(*particles, particle);

    return particle;
}

particle_create_dwarf_death :: (pos: Vector2) {
    // Skull particle
    skull_particle_id  := increment_then_read(*particle_id_counter);
    
    skull_particle_sprite := ParticleSprite.{
        texture            = tilemap_texture_general,
        texture_source_row = PARTICLE_DWARF_DEATH_SPRITE_SOURCE_ROW,
        texture_source_col = PARTICLE_DWARF_DEATH_SPRITE_SOURCE_COL,
        tint               = WHITE,
    };
    
    skull_particle_sprites : [..] ParticleSprite;
    array_add(*skull_particle_sprites, skull_particle_sprite);

    skull_particle_pos := Vector2.{ pos.x + TILEMAP_GENERAL_WORLD_WIDTH  * 0.5, pos.y };

    skull_particle := Particle.{
        id                = skull_particle_id,
        position          = skull_particle_pos,
        velocity          = Vector2.{ 0.0, PARTICLE_FLOAT_SPEED },
        size              = PARTICLE_SIZE_IN_WORLD * 2,
        fade              = true,
        opacity           = 1,
        sprites           = skull_particle_sprites,
        auto_remove       = true,
        time_left_ms      = PARTICLE_DWARF_DEATH_TIME_TO_LIVE_MS,
        time_left_max     = PARTICLE_DWARF_DEATH_TIME_TO_LIVE_MS,
        step_function     = steepstep,
    };

    table_set(*particle_id_to_index, skull_particle_id, particles.count);
    array_add(*particles, skull_particle);
    
    // Poof particles
    poof_particle_sprite := ParticleSprite.{
        texture            = tilemap_texture_general,
        texture_source_row = PARTICLE_ENTITY_DEATH_POOF_SPRITE_SOURCE_ROW,
        texture_source_col = PARTICLE_ENTITY_DEATH_POOF_SPRITE_SOURCE_COL,
        tint               = WHITE,
    };
    
    poof_particle_sprites : [..] ParticleSprite;
    array_add(*poof_particle_sprites, poof_particle_sprite);
    
    poof_particle_1_pos := Vector2.{
        pos.x + TILEMAP_GENERAL_WORLD_WIDTH  * 0.5,
        pos.y + TILEMAP_GENERAL_WORLD_HEIGHT * 0.5,
    };
    poof_particle_1_id := increment_then_read(*particle_id_counter);
    poof_particle_1 := Particle.{
        id                  = increment_then_read(*particle_id_counter),
        position            = poof_particle_1_pos,
        rotational_velocity = 20.0,
        size                = PARTICLE_SIZE_IN_WORLD * 3,
        fade                = true,
        opacity             = 1,
        sprites             = poof_particle_sprites,
        auto_remove         = true,
        time_left_ms        = PARTICLE_ENTITY_DEATH_POOF_TIME_TO_LIVE_MS,
        time_left_max       = PARTICLE_ENTITY_DEATH_POOF_TIME_TO_LIVE_MS,
        step_function       = smootherstep,
    };

    table_set(*particle_id_to_index, poof_particle_1_id, particles.count);
    array_add(*particles, poof_particle_1);
    
    poof_particle_2_pos := pos;
    poof_particle_2_id := increment_then_read(*particle_id_counter);
    poof_particle_2 := Particle.{
        id                  = poof_particle_2_id,
        position            = poof_particle_2_pos,
        rotational_velocity = -20.0,
        size                = PARTICLE_SIZE_IN_WORLD,
        fade                = true,
        opacity             = 1,
        sprites             = poof_particle_sprites,
        auto_remove         = true,
        time_left_ms        = PARTICLE_ENTITY_DEATH_POOF_TIME_TO_LIVE_MS,
        time_left_max       = PARTICLE_ENTITY_DEATH_POOF_TIME_TO_LIVE_MS,
        step_function       = smootherstep,
    };

    table_set(*particle_id_to_index, poof_particle_2_id, particles.count);
    array_add(*particles, poof_particle_2);

    poof_particle_3_pos := Vector2.{
        pos.x + TILEMAP_GENERAL_WORLD_WIDTH,
        pos.y + TILEMAP_GENERAL_WORLD_HEIGHT,
    };
    poof_particle_3_id := increment_then_read(*particle_id_counter);
    poof_particle_3 := Particle.{
        id                  = poof_particle_3_id,
        position            = poof_particle_3_pos,
        rotational_velocity = 40.0,
        size                = PARTICLE_SIZE_IN_WORLD,
        fade                = true,
        opacity             = 1,
        sprites             = poof_particle_sprites,
        auto_remove         = true,
        time_left_ms        = PARTICLE_ENTITY_DEATH_POOF_TIME_TO_LIVE_MS,
        time_left_max       = PARTICLE_ENTITY_DEATH_POOF_TIME_TO_LIVE_MS,
        step_function       = smootherstep,
    };

    table_set(*particle_id_to_index, poof_particle_3_id, particles.count);
    array_add(*particles, poof_particle_3);

    poof_particle_4_pos := Vector2.{ pos.x + TILEMAP_GENERAL_WORLD_WIDTH, pos.y };
    poof_particle_4_id := increment_then_read(*particle_id_counter);
    poof_particle_4 := Particle.{
        id                  = poof_particle_4_id,
        position            = poof_particle_4_pos,
        rotational_velocity = -10.0,
        size                = PARTICLE_SIZE_IN_WORLD * 1.5,
        fade                = true,
        opacity             = 1,
        sprites             = poof_particle_sprites,
        auto_remove         = true,
        time_left_ms        = PARTICLE_ENTITY_DEATH_POOF_TIME_TO_LIVE_MS,
        time_left_max       = PARTICLE_ENTITY_DEATH_POOF_TIME_TO_LIVE_MS,
        step_function       = smootherstep,
    };

    table_set(*particle_id_to_index, poof_particle_4_id, particles.count);
    array_add(*particles, poof_particle_4);
}

particle_create_goblin_death :: (pos: Vector2) -> Particle {
    particle_id  := increment_then_read(*particle_id_counter);

    particle_sprite := ParticleSprite.{
        texture            = tilemap_texture_general,
        texture_source_row = PARTICLE_GOBLIN_DEATH_SPRITE_SOURCE_ROW,
        texture_source_col = PARTICLE_GOBLIN_DEATH_SPRITE_SOURCE_COL,
        tint               = WHITE,
    };

    particle_sprites : [..] ParticleSprite;
    array_add(*particle_sprites, particle_sprite);

    particle := Particle.{
        id                = particle_id,
        position          = pos,
        velocity          = Vector2.{ 0.0, PARTICLE_FLOAT_SPEED },
        size              = PARTICLE_SIZE_IN_WORLD,
        fade              = true,
        opacity           = 1,
        auto_remove       = true,
        time_left_ms      = PARTICLE_GOBLIN_DEATH_TIME_TO_LIVE_MS,
        time_left_max     = PARTICLE_GOBLIN_DEATH_TIME_TO_LIVE_MS,
        sprites           = particle_sprites,
        step_function     = steepstep,
    };

    table_set(*particle_id_to_index, particle_id, particles.count);
    array_add(*particles, particle);

    return particle;
}

particle_create_shaman_death :: (pos: Vector2) {
    // Skull particle
    skull_particle_id  := increment_then_read(*particle_id_counter);
    
    skull_particle_sprite := ParticleSprite.{
        texture            = tilemap_texture_general,
        texture_source_row = PARTICLE_SHAMAN_DEATH_SPRITE_SOURCE_ROW,
        texture_source_col = PARTICLE_SHAMAN_DEATH_SPRITE_SOURCE_COL,
        tint               = WHITE,
    };
    
    skull_particle_sprites : [..] ParticleSprite;
    array_add(*skull_particle_sprites, skull_particle_sprite);

    skull_particle_pos := Vector2.{ pos.x + TILEMAP_GENERAL_WORLD_WIDTH, pos.y };

    skull_particle := Particle.{
        id                = skull_particle_id,
        position          = skull_particle_pos,
        velocity          = Vector2.{ 0.0, PARTICLE_FLOAT_SPEED },
        size              = PARTICLE_SIZE_IN_WORLD * 3,
        fade              = true,
        opacity           = 1,
        sprites           = skull_particle_sprites,
        auto_remove       = true,
        time_left_ms      = PARTICLE_SHAMAN_DEATH_TIME_TO_LIVE_MS,
        time_left_max     = PARTICLE_SHAMAN_DEATH_TIME_TO_LIVE_MS,
        step_function     = steepstep,
    };

    table_set(*particle_id_to_index, skull_particle_id, particles.count);
    array_add(*particles, skull_particle);
    
    // Poof particles
    poof_particle_sprite := ParticleSprite.{
        texture            = tilemap_texture_general,
        texture_source_row = PARTICLE_ENTITY_DEATH_POOF_SPRITE_SOURCE_ROW,
        texture_source_col = PARTICLE_ENTITY_DEATH_POOF_SPRITE_SOURCE_COL,
        tint               = WHITE,
    };
    
    poof_particle_sprites : [..] ParticleSprite;
    array_add(*poof_particle_sprites, poof_particle_sprite);
    
    poof_particle_1_pos := Vector2.{
        pos.x + TILEMAP_GENERAL_TILE_WIDTH,
        pos.y + TILEMAP_GENERAL_TILE_HEIGHT,
    };
    poof_particle_1_id := increment_then_read(*particle_id_counter);
    poof_particle_1 := Particle.{
        id                  = increment_then_read(*particle_id_counter),
        position            = poof_particle_1_pos,
        rotational_velocity = 20.0,
        size                = PARTICLE_SIZE_IN_WORLD * 6,
        fade                = true,
        opacity             = 1,
        sprites             = poof_particle_sprites,
        auto_remove         = true,
        time_left_ms        = PARTICLE_ENTITY_DEATH_POOF_TIME_TO_LIVE_MS,
        time_left_max       = PARTICLE_ENTITY_DEATH_POOF_TIME_TO_LIVE_MS,
        step_function       = smootherstep,
    };

    table_set(*particle_id_to_index, poof_particle_1_id, particles.count);
    array_add(*particles, poof_particle_1);
    
    poof_particle_2_pos := pos;
    poof_particle_2_id := increment_then_read(*particle_id_counter);
    poof_particle_2 := Particle.{
        id                  = poof_particle_2_id,
        position            = poof_particle_2_pos,
        rotational_velocity = -20.0,
        size                = PARTICLE_SIZE_IN_WORLD * 2,
        fade                = true,
        opacity             = 1,
        sprites             = poof_particle_sprites,
        auto_remove         = true,
        time_left_ms        = PARTICLE_ENTITY_DEATH_POOF_TIME_TO_LIVE_MS,
        time_left_max       = PARTICLE_ENTITY_DEATH_POOF_TIME_TO_LIVE_MS,
        step_function       = smootherstep,
    };

    table_set(*particle_id_to_index, poof_particle_2_id, particles.count);
    array_add(*particles, poof_particle_2);

    poof_particle_3_pos := Vector2.{
        pos.x + TILEMAP_GENERAL_WORLD_WIDTH * 2,
        pos.y + TILEMAP_GENERAL_WORLD_HEIGHT * 2,
    };
    poof_particle_3_id := increment_then_read(*particle_id_counter);
    poof_particle_3 := Particle.{
        id                  = poof_particle_3_id,
        position            = poof_particle_3_pos,
        rotational_velocity = 40.0,
        size                = PARTICLE_SIZE_IN_WORLD * 2,
        fade                = true,
        opacity             = 1,
        sprites             = poof_particle_sprites,
        auto_remove         = true,
        time_left_ms        = PARTICLE_ENTITY_DEATH_POOF_TIME_TO_LIVE_MS,
        time_left_max       = PARTICLE_ENTITY_DEATH_POOF_TIME_TO_LIVE_MS,
        step_function       = smootherstep,
    };

    table_set(*particle_id_to_index, poof_particle_3_id, particles.count);
    array_add(*particles, poof_particle_3);

    poof_particle_4_pos := Vector2.{ pos.x + TILEMAP_GENERAL_WORLD_WIDTH * 2, pos.y };
    poof_particle_4_id := increment_then_read(*particle_id_counter);
    poof_particle_4 := Particle.{
        id                  = poof_particle_4_id,
        position            = poof_particle_4_pos,
        rotational_velocity = -10.0,
        size                = PARTICLE_SIZE_IN_WORLD * 3,
        fade                = true,
        opacity             = 1,
        sprites             = poof_particle_sprites,
        auto_remove         = true,
        time_left_ms        = PARTICLE_ENTITY_DEATH_POOF_TIME_TO_LIVE_MS,
        time_left_max       = PARTICLE_ENTITY_DEATH_POOF_TIME_TO_LIVE_MS,
        step_function       = smootherstep,
    };

    table_set(*particle_id_to_index, poof_particle_4_id, particles.count);
    array_add(*particles, poof_particle_4);
}

particle_create_spider_queen_death :: (pos: Vector2) {
    // Skull particle
    skull_particle_id  := increment_then_read(*particle_id_counter);
    
    skull_particle_sprite := ParticleSprite.{
        texture            = tilemap_texture_general,
        texture_source_row = PARTICLE_SPIDER_QUEEN_DEATH_SPRITE_SOURCE_ROW,
        texture_source_col = PARTICLE_SPIDER_QUEEN_DEATH_SPRITE_SOURCE_COL,
        tint               = WHITE,
    };
    
    skull_particle_sprites : [..] ParticleSprite;
    array_add(*skull_particle_sprites, skull_particle_sprite);

    skull_particle_pos := Vector2.{ pos.x + TILEMAP_GENERAL_WORLD_WIDTH, pos.y };

    skull_particle := Particle.{
        id                = skull_particle_id,
        position          = skull_particle_pos,
        velocity          = Vector2.{ 0.0, PARTICLE_FLOAT_SPEED },
        size              = PARTICLE_SIZE_IN_WORLD * 3,
        fade              = true,
        opacity           = 1,
        sprites           = skull_particle_sprites,
        auto_remove       = true,
        time_left_ms      = PARTICLE_SPIDER_QUEEN_DEATH_TIME_TO_LIVE_MS,
        time_left_max     = PARTICLE_SPIDER_QUEEN_DEATH_TIME_TO_LIVE_MS,
        step_function     = steepstep,
    };

    table_set(*particle_id_to_index, skull_particle_id, particles.count);
    array_add(*particles, skull_particle);
    
    // Poof particles
    poof_particle_sprite := ParticleSprite.{
        texture            = tilemap_texture_general,
        texture_source_row = PARTICLE_ENTITY_DEATH_POOF_SPRITE_SOURCE_ROW,
        texture_source_col = PARTICLE_ENTITY_DEATH_POOF_SPRITE_SOURCE_COL,
        tint               = WHITE,
    };
    
    poof_particle_sprites : [..] ParticleSprite;
    array_add(*poof_particle_sprites, poof_particle_sprite);
    
    poof_particle_1_pos := Vector2.{
        pos.x + TILEMAP_GENERAL_TILE_WIDTH,
        pos.y + TILEMAP_GENERAL_TILE_HEIGHT,
    };
    poof_particle_1_id := increment_then_read(*particle_id_counter);
    poof_particle_1 := Particle.{
        id                  = increment_then_read(*particle_id_counter),
        position            = poof_particle_1_pos,
        rotational_velocity = 20.0,
        size                = PARTICLE_SIZE_IN_WORLD * 6,
        fade                = true,
        opacity             = 1,
        sprites             = poof_particle_sprites,
        auto_remove         = true,
        time_left_ms        = PARTICLE_ENTITY_DEATH_POOF_TIME_TO_LIVE_MS,
        time_left_max       = PARTICLE_ENTITY_DEATH_POOF_TIME_TO_LIVE_MS,
        step_function       = smootherstep,
    };

    table_set(*particle_id_to_index, poof_particle_1_id, particles.count);
    array_add(*particles, poof_particle_1);
    
    poof_particle_2_pos := pos;
    poof_particle_2_id := increment_then_read(*particle_id_counter);
    poof_particle_2 := Particle.{
        id                  = poof_particle_2_id,
        position            = poof_particle_2_pos,
        rotational_velocity = -20.0,
        size                = PARTICLE_SIZE_IN_WORLD * 2,
        fade                = true,
        opacity             = 1,
        sprites             = poof_particle_sprites,
        auto_remove         = true,
        time_left_ms        = PARTICLE_ENTITY_DEATH_POOF_TIME_TO_LIVE_MS,
        time_left_max       = PARTICLE_ENTITY_DEATH_POOF_TIME_TO_LIVE_MS,
        step_function       = smootherstep,
    };

    table_set(*particle_id_to_index, poof_particle_2_id, particles.count);
    array_add(*particles, poof_particle_2);

    poof_particle_3_pos := Vector2.{
        pos.x + TILEMAP_GENERAL_WORLD_WIDTH * 2,
        pos.y + TILEMAP_GENERAL_WORLD_HEIGHT * 2,
    };
    poof_particle_3_id := increment_then_read(*particle_id_counter);
    poof_particle_3 := Particle.{
        id                  = poof_particle_3_id,
        position            = poof_particle_3_pos,
        rotational_velocity = 40.0,
        size                = PARTICLE_SIZE_IN_WORLD * 2,
        fade                = true,
        opacity             = 1,
        sprites             = poof_particle_sprites,
        auto_remove         = true,
        time_left_ms        = PARTICLE_ENTITY_DEATH_POOF_TIME_TO_LIVE_MS,
        time_left_max       = PARTICLE_ENTITY_DEATH_POOF_TIME_TO_LIVE_MS,
        step_function       = smootherstep,
    };

    table_set(*particle_id_to_index, poof_particle_3_id, particles.count);
    array_add(*particles, poof_particle_3);

    poof_particle_4_pos := Vector2.{ pos.x + TILEMAP_GENERAL_WORLD_WIDTH * 2, pos.y };
    poof_particle_4_id := increment_then_read(*particle_id_counter);
    poof_particle_4 := Particle.{
        id                  = poof_particle_4_id,
        position            = poof_particle_4_pos,
        rotational_velocity = -10.0,
        size                = PARTICLE_SIZE_IN_WORLD * 3,
        fade                = true,
        opacity             = 1,
        sprites             = poof_particle_sprites,
        auto_remove         = true,
        time_left_ms        = PARTICLE_ENTITY_DEATH_POOF_TIME_TO_LIVE_MS,
        time_left_max       = PARTICLE_ENTITY_DEATH_POOF_TIME_TO_LIVE_MS,
        step_function       = smootherstep,
    };

    table_set(*particle_id_to_index, poof_particle_4_id, particles.count);
    array_add(*particles, poof_particle_4);
}

particle_create_dwarf_aggro :: (pos: Vector2, dwarf_id: s32) -> Particle {
    particle_id  := increment_then_read(*particle_id_counter);

    particle_sprite := ParticleSprite.{
        texture            = tilemap_texture_general,
        texture_source_row = PARTICLE_DWARF_SELECTED_SPRITE_SOURCE_ROW,// PARTICLE_DWARF_AGGRO_SPRITE_SOURCE_ROW,
        texture_source_col = PARTICLE_DWARF_SELECTED_SPRITE_SOURCE_COL,// PARTICLE_DWARF_AGGRO_SPRITE_SOURCE_COL,
        tint               = WHITE,
    };

    particle_sprites : [..] ParticleSprite;
    array_add(*particle_sprites, particle_sprite);

    particle := Particle.{
        id                    = particle_id,
        velocity              = Vector2.{ 0.0, 0.0 },
        fade                  = false,
        size                  = PARTICLE_SIZE_IN_WORLD * 1.5,
        opacity               = 1,
        auto_remove           = true,
        time_left_ms          = PARTICLE_DWARF_AGGRO_TIME_TO_LIVE_MS,
        time_left_max         = PARTICLE_DWARF_AGGRO_TIME_TO_LIVE_MS,
        sprites               = particle_sprites,
        entity_id_to_follow   = dwarf_id,
        entity_kind_to_follow = .Dwarf,
        entity_to_follow_pos_delta = Vector2.{ TILEMAP_GENERAL_WORLD_WIDTH * 0.5, TILEMAP_GENERAL_WORLD_WIDTH * -0.25 },
    };

    table_set(*particle_id_to_index, particle_id, particles.count);
    array_add(*particles, particle);

    return particle;
}

particle_create_dwarf_selected :: (pos: Vector2, dwarf_id: s32) -> Particle {
    particle_id  := increment_then_read(*particle_id_counter);

    particle_sprite := ParticleSprite.{
        texture            = tilemap_texture_general,
        texture_source_row = PARTICLE_DWARF_SELECTED_SPRITE_SOURCE_ROW,
        texture_source_col = PARTICLE_DWARF_SELECTED_SPRITE_SOURCE_COL,
        tint               = WHITE,
    };

    particle_sprites : [..] ParticleSprite;
    array_add(*particle_sprites, particle_sprite);

    particle := Particle.{
        id                    = particle_id,
        velocity              = Vector2.{ 0.0, 0.0 },
        fade                  = false,
        size                  = PARTICLE_SIZE_IN_WORLD * 1.5,
        opacity               = 1,
        auto_remove           = false,
        sprites               = particle_sprites,
        entity_id_to_follow   = dwarf_id,
        entity_kind_to_follow = .Dwarf,
        entity_to_follow_pos_delta = Vector2.{ TILEMAP_GENERAL_WORLD_WIDTH * 0.5, TILEMAP_GENERAL_WORLD_WIDTH * -0.25 },
    };

    table_set(*particle_id_to_index, particle_id, particles.count);
    array_add(*particles, particle);

    return particle;
}

add_number_to_particle_sprites :: (particle_sprites: * [..] ParticleSprite, number: int, is_positive_connotation: bool, include_plus_or_minus: bool = true) {
    tint := ifx is_positive_connotation then GREEN else RED;
    
    if include_plus_or_minus {
        plus_or_minus_sprite := ifx is_positive_connotation
            // plus sign 
            then ParticleSprite.{
                texture            = tilemap_texture_general,
                texture_source_row = 8,
                texture_source_col = 0,
                tint               = tint,
            }
            // minus sign
            else ParticleSprite.{
                texture            = tilemap_texture_general,
                texture_source_row = 8,
                texture_source_col = 1,
                tint               = tint,
            };

        array_add(particle_sprites, plus_or_minus_sprite);
    }

    // PERF: I feel like using strings here is a terrible idea and I can probably just do some
    // clever math to get the digits.
    number_as_string := tprint("%", number);
    assert(number_as_string.count > 0);
    while number_as_string.count > 0 {
        digit := slice(number_as_string, 0, 1);
        advance(*number_as_string);
        
        if !is_digit(digit[0]) continue;

        digit_sprite := ParticleSprite.{
            texture            = tilemap_texture_general,
            texture_source_row = 9,
            texture_source_col = string_to_int(digit),
            tint               = tint,
        };

        array_add(particle_sprites, digit_sprite);
    }
}

particle_create_damage :: (pos: Vector2, amount: int, direction_stars_should_fly: Direction) {
    // Damage text
    {
        particle_id  := increment_then_read(*particle_id_counter);

        particle_sprites : [..] ParticleSprite;

        add_number_to_particle_sprites(*particle_sprites, amount, false);

        particle := Particle.{
            id            = particle_id,
            position      = Vector2.{ pos.x, pos.y + TILEMAP_GENERAL_WORLD_HEIGHT * 0.5 },
            velocity      = Vector2.{ 0.0, PARTICLE_FLOAT_SPEED },
            size          = PARTICLE_SIZE_IN_WORLD,
            fade          = true,
            opacity       = 1,
            auto_remove   = true,
            time_left_ms  = PARTICLE_DAMAGE_TIME_TO_LIVE_MS,
            time_left_max = PARTICLE_DAMAGE_TIME_TO_LIVE_MS,
            sprites       = particle_sprites,
            step_function = smootherstep,
        };

        table_set(*particle_id_to_index, particle_id, particles.count);
        array_add(*particles, particle);
    }

    damage_star_pos := Vector2.{
        pos.x + TILEMAP_GENERAL_WORLD_WIDTH  * 0.5,
        pos.y + TILEMAP_GENERAL_WORLD_HEIGHT * 0.5
    };

    DAMAGE_STAR_Y_ACCELERATION :: 2.0;
    DAMAGE_STAR_FIGHT_ACCELERATION_MODIFIER :: 3;

    velocity : Vector2;
    acceleration_y : float;
    get_left_or_right_speed_modifier :: () -> float {
        return random_get_within_range(-1.0, 1.0);
    }
    get_only_up_speed_modifier :: () -> float {
        return random_get_within_range(
            -0.5 * DAMAGE_STAR_FIGHT_ACCELERATION_MODIFIER,
            -2.0 * DAMAGE_STAR_FIGHT_ACCELERATION_MODIFIER
        );
    };
    STAR_PARTICLE_SIZE :: PARTICLE_SIZE_IN_WORLD * 1.75;

    particle_sprite := ParticleSprite.{
        texture            = tilemap_texture_general,
        texture_source_row = PARTICLE_DAMAGE_STAR_SPRITE_SOURCE_ROW,
        texture_source_col = PARTICLE_DAMAGE_STAR_SPRITE_SOURCE_COL,
        tint               = WHITE,
    };

    particle_sprites : [..] ParticleSprite;
    array_add(*particle_sprites, particle_sprite);

    get_star_particle_velocity_and_acceleration_y :: (direction_stars_should_fly: Direction) -> Vector2, float {
        velocity: Vector2;
        acceleration_y := DAMAGE_STAR_Y_ACCELERATION;
        if direction_stars_should_fly == {
            case .NORTH;
                velocity = Vector2.{
                    PARTICLE_DAMAGE_STAR_STARTING_SPEED * get_left_or_right_speed_modifier(),
                    PARTICLE_DAMAGE_STAR_STARTING_SPEED * -DAMAGE_STAR_FIGHT_ACCELERATION_MODIFIER,
                };
            case .SOUTH;
                velocity = Vector2.{
                    PARTICLE_DAMAGE_STAR_STARTING_SPEED * get_left_or_right_speed_modifier(),
                    PARTICLE_DAMAGE_STAR_STARTING_SPEED * DAMAGE_STAR_FIGHT_ACCELERATION_MODIFIER,
                };
                acceleration_y = -DAMAGE_STAR_Y_ACCELERATION;
            case .EAST; 
                velocity = Vector2.{
                    PARTICLE_DAMAGE_STAR_STARTING_SPEED,
                    PARTICLE_DAMAGE_STAR_STARTING_SPEED * get_only_up_speed_modifier(),
                };
            case .WEST; 
                velocity = Vector2.{
                    -PARTICLE_DAMAGE_STAR_STARTING_SPEED,
                    PARTICLE_DAMAGE_STAR_STARTING_SPEED * get_only_up_speed_modifier(),
                };
            case;
                assert_soft(false, "When creating damage star particles, got a weird direction for them to fly. Expected a cardinal direction, but got %\n", direction_stars_should_fly);
        }
        return velocity, acceleration_y;
    }

    // Damage star 1
    {
        particle_id  := increment_then_read(*particle_id_counter);
        velocity, acceleration_y := get_star_particle_velocity_and_acceleration_y(direction_stars_should_fly);     

        particle := Particle.{
            id            = particle_id,
            position      = damage_star_pos,
            velocity      = velocity,
            acceleration  = Vector2.{ 0.0, acceleration_y },
            rotational_velocity = random_get_within_range(1000, 1500),
            fade          = true,
            size          = STAR_PARTICLE_SIZE,
            opacity       = 1,
            auto_remove   = true,
            time_left_ms  = PARTICLE_DAMAGE_STAR_TIME_TO_LIVE_MS,
            time_left_max = PARTICLE_DAMAGE_STAR_TIME_TO_LIVE_MS,
            sprites       = particle_sprites,
            step_function = steepstep,
        };

        table_set(*particle_id_to_index, particle_id, particles.count);
        array_add(*particles, particle);
    }

    // Damage star 2
    {
        particle_id  := increment_then_read(*particle_id_counter);
        velocity, acceleration_y := get_star_particle_velocity_and_acceleration_y(direction_stars_should_fly);   

        particle := Particle.{
            id            = particle_id,
            position      = damage_star_pos,
            velocity      = velocity,
            acceleration  = Vector2.{ 0.0, acceleration_y },
            rotational_velocity = random_get_within_range(1000, 1500),
            fade          = true,
            size          = STAR_PARTICLE_SIZE,
            opacity       = 1,
            auto_remove   = true,
            time_left_ms  = PARTICLE_DAMAGE_STAR_TIME_TO_LIVE_MS,
            time_left_max = PARTICLE_DAMAGE_STAR_TIME_TO_LIVE_MS,
            sprites       = particle_sprites,
            step_function = steepstep,
        };

        table_set(*particle_id_to_index, particle_id, particles.count);
        array_add(*particles, particle);
    }

    // Damage star 3
    {
        particle_id  := increment_then_read(*particle_id_counter);
        velocity, acceleration_y := get_star_particle_velocity_and_acceleration_y(direction_stars_should_fly);   

        particle := Particle.{
            id            = particle_id,
            position      = damage_star_pos,
            velocity      = velocity,
            acceleration  = Vector2.{ 0.0, acceleration_y },
            rotational_velocity = random_get_within_range(1000, 1500),
            fade          = true,
            size          = STAR_PARTICLE_SIZE,
            opacity       = 1,
            auto_remove   = true,
            time_left_ms  = PARTICLE_DAMAGE_STAR_TIME_TO_LIVE_MS,
            time_left_max = PARTICLE_DAMAGE_STAR_TIME_TO_LIVE_MS,
            sprites       = particle_sprites,
            step_function = steepstep,
        };

        table_set(*particle_id_to_index, particle_id, particles.count);
        array_add(*particles, particle);
    }
}

particle_create_mine_chip :: (position: Vector2, amount: int, direction: Direction) {
    for 1..amount {
        particle_id := increment_then_read(*particle_id_counter);

        particle_sprite := ParticleSprite.{
            texture            = tilemap_texture_general,
            texture_source_row = cast(int) random_get_within_range(4, 5.99),
            texture_source_col = 8,
            tint               = WHITE,
        };

        particle_sprites : [..] ParticleSprite;
        array_add(*particle_sprites, particle_sprite);

        pos := position;
        velocity : Vector2;

        PARTICLE_CHIP_SPREAD_VELOCITY    :: 30;
        PARTICLE_CHIP_SPLAT_VELOCITY_MIN :: 50;
        PARTICLE_CHIP_SPLAT_VELOCITY_MAX :: 100;

        if direction == {
            case .NORTH; {
                pos = Vector2.{
                    position.x + random_get_within_range(-TILEMAP_GENERAL_TILE_HEIGHT * 0.25, TILEMAP_GENERAL_TILE_HEIGHT * 0.25),
                    position.y - TILEMAP_GENERAL_TILE_HEIGHT * 0.5,
                };

                velocity = Vector2.{
                    random_get_within_range(-PARTICLE_CHIP_SPREAD_VELOCITY, PARTICLE_CHIP_SPREAD_VELOCITY),
                    random_get_within_range(PARTICLE_CHIP_SPLAT_VELOCITY_MIN * 0.25, PARTICLE_CHIP_SPLAT_VELOCITY_MAX * 0.25),
                };
            }
            case .SOUTH; {
                pos = Vector2.{
                    position.x + random_get_within_range(-TILEMAP_GENERAL_TILE_HEIGHT * 0.25, TILEMAP_GENERAL_TILE_HEIGHT * 0.25),
                    position.y + TILEMAP_GENERAL_TILE_HEIGHT * 0.5,
                };

                velocity = Vector2.{
                    random_get_within_range(-PARTICLE_CHIP_SPREAD_VELOCITY, PARTICLE_CHIP_SPREAD_VELOCITY),
                    random_get_within_range(-PARTICLE_CHIP_SPLAT_VELOCITY_MAX, -PARTICLE_CHIP_SPLAT_VELOCITY_MIN)
                };
            }
            case .EAST;  {
                pos = Vector2.{
                    position.x + TILEMAP_GENERAL_TILE_HEIGHT * 0.5,
                    position.y + random_get_within_range(-TILEMAP_GENERAL_TILE_HEIGHT * 0.25, TILEMAP_GENERAL_TILE_HEIGHT * 0.25),
                };

                velocity = Vector2.{
                    random_get_within_range(-PARTICLE_CHIP_SPLAT_VELOCITY_MAX, -PARTICLE_CHIP_SPLAT_VELOCITY_MIN),
                    random_get_within_range(-PARTICLE_CHIP_SPREAD_VELOCITY, PARTICLE_CHIP_SPREAD_VELOCITY)
                };
            }
            case .WEST;  {
                pos = Vector2.{
                    position.x - TILEMAP_GENERAL_TILE_HEIGHT * 0.5,
                    position.y + random_get_within_range(-TILEMAP_GENERAL_TILE_HEIGHT * 0.25, TILEMAP_GENERAL_TILE_HEIGHT * 0.25)
                };

                velocity = Vector2.{
                    random_get_within_range(PARTICLE_CHIP_SPLAT_VELOCITY_MIN, PARTICLE_CHIP_SPLAT_VELOCITY_MAX),
                    random_get_within_range(-PARTICLE_CHIP_SPREAD_VELOCITY, PARTICLE_CHIP_SPREAD_VELOCITY)
                };
            }
            case; {
                assert_soft(false, "When creating mine chip particles, got a weird direction for them to spawn at. Expected a cardinal direction, but got %\n", direction);
            }
        }

        particle := Particle.{
            id               = particle_id,
            position         = pos,
            velocity         = velocity,
            rotational_velocity = random_get_within_range(-1000, 1000),
            size             = 5.5,
            fade             = true,
            opacity          = 1,
            time_left_ms     = 500,
            time_left_max    = 500,
            auto_remove      = true,
            sprites          = particle_sprites,
            step_function    = steepstep,
        };

        table_set(*particle_id_to_index, particle_id, particles.count);
        array_add(*particles, particle);
    }
}

particle_create_miss_text :: (pos: Vector2) {
    particle_id  := increment_then_read(*particle_id_counter);

    particle_sprite_m := ParticleSprite.{
        texture            = tilemap_texture_general,
        texture_source_row = 8,
        texture_source_col = 2,
        tint               = RED,
    };

    particle_sprite_i := ParticleSprite.{
        texture            = tilemap_texture_general,
        texture_source_row = 8,
        texture_source_col = 3,
        tint               = RED,
    };

    particle_sprite_s := ParticleSprite.{
        texture            = tilemap_texture_general,
        texture_source_row = 8,
        texture_source_col = 4,
        tint               = RED,
    };

    particle_sprites : [..] ParticleSprite;
    array_add(*particle_sprites, particle_sprite_m);
    array_add(*particle_sprites, particle_sprite_i);
    array_add(*particle_sprites, particle_sprite_s);
    array_add(*particle_sprites, particle_sprite_s);

    particle := Particle.{
        id            = particle_id,
        position      = pos,
        velocity      = Vector2.{ 0.0, PARTICLE_FLOAT_SPEED },
        fade          = true,
        size          = PARTICLE_SIZE_IN_WORLD * 0.67,
        opacity       = 1,
        auto_remove   = true,
        time_left_ms  = PARTICLE_DAMAGE_TIME_TO_LIVE_MS,
        sprites       = particle_sprites,
        step_function = smootherstep,
    };

    table_set(*particle_id_to_index, particle_id, particles.count);
    array_add(*particles, particle);
}

create_dwarf :: (pos: Vector2, dwarf_type: DwarfType, gold_cost: int = 0) -> Dwarf {
    dwarf_id   := increment_then_read(*entity_id_counter);
    direction  := cast(Direction) cast(int) random_get_within_range(0, 3);

    dwarf_animated_sprite_base := AnimatedSprite.{
        texture           = ifx dwarf_type == .MINER then dwarf_miner_texture else dwarf_warrior_texture,
        active            = false,
        first_frame       = 1,
        color             = WHITE,
        rotation          = 0.0,
        frame_count       = 8,
        frame_duration_ms = 100,
        timer_ms          = 0,
        loops             = true,
    };

    // Miner
    dwarf_miner_animated_sprite_idle := dwarf_animated_sprite_base;
    dwarf_miner_animated_sprite_idle.first_frame = DWARF_MINER_ANIMATION_IDLE_START_FRAME;
    dwarf_miner_animated_sprite_idle.active = true;

    dwarf_miner_animated_sprite_walk := dwarf_animated_sprite_base;
    dwarf_miner_animated_sprite_walk.first_frame = DWARF_MINER_ANIMATION_WALK_START_FRAME;

    dwarf_miner_animated_sprite_mine_down := dwarf_animated_sprite_base;
    dwarf_miner_animated_sprite_mine_down.first_frame = DWARF_MINER_ANIMATION_MINE_DOWN_START_FRAME;

    dwarf_miner_animated_sprite_mine_side := dwarf_animated_sprite_base;
    dwarf_miner_animated_sprite_mine_side.first_frame = DWARF_MINER_ANIMATION_MINE_SIDE_START_FRAME;

    dwarf_miner_animated_sprite_mine_up := dwarf_animated_sprite_base;
    dwarf_miner_animated_sprite_mine_up.first_frame = DWARF_MINER_ANIMATION_MINE_UP_START_FRAME;

    dwarf_miner_animated_sprite_die := dwarf_animated_sprite_base;
    dwarf_miner_animated_sprite_die.first_frame = DWARF_MINER_ANIMATION_DIE_START_FRAME;

    // Warrior
    dwarf_warrior_animated_sprite_idle := dwarf_animated_sprite_base;
    dwarf_warrior_animated_sprite_idle.first_frame = DWARF_WARRIOR_ANIMATION_IDLE_START_FRAME;
    dwarf_warrior_animated_sprite_idle.frame_count = DWARF_WARRIOR_ANIMATION_IDLE_FRAME_COUNT;
    dwarf_warrior_animated_sprite_idle.active = true;

    dwarf_warrior_animated_sprite_walk := dwarf_animated_sprite_base;
    dwarf_warrior_animated_sprite_walk.first_frame = DWARF_WARRIOR_ANIMATION_WALK_START_FRAME;
    dwarf_warrior_animated_sprite_walk.frame_count = DWARF_WARRIOR_ANIMATION_WALK_FRAME_COUNT;

    dwarf_warrior_animated_sprite_chop_down := dwarf_animated_sprite_base;
    dwarf_warrior_animated_sprite_chop_down.first_frame = DWARF_WARRIOR_ANIMATION_ATTACK_DOWN_START_FRAME;
    dwarf_warrior_animated_sprite_chop_down.frame_count = DWARF_WARRIOR_ANIMATION_ATTACK_DOWN_FRAME_COUNT;

    dwarf_warrior_animated_sprite_chop_side := dwarf_animated_sprite_base;
    dwarf_warrior_animated_sprite_chop_side.first_frame = DWARF_WARRIOR_ANIMATION_ATTACK_SIDE_START_FRAME;
    dwarf_warrior_animated_sprite_chop_side.frame_count = DWARF_WARRIOR_ANIMATION_ATTACK_SIDE_FRAME_COUNT;

    dwarf_warrior_animated_sprite_chop_up := dwarf_animated_sprite_base;
    dwarf_warrior_animated_sprite_chop_up.first_frame = DWARF_WARRIOR_ANIMATION_ATTACK_UP_START_FRAME;
    dwarf_warrior_animated_sprite_chop_up.frame_count = DWARF_WARRIOR_ANIMATION_ATTACK_UP_FRAME_COUNT;

    dwarf_warrior_animated_sprite_die := dwarf_animated_sprite_base;
    dwarf_warrior_animated_sprite_die.first_frame = DWARF_WARRIOR_ANIMATION_DIE_START_FRAME;
    dwarf_warrior_animated_sprite_die.frame_count = DWARF_WARRIOR_ANIMATION_DIE_FRAME_COUNT;

    animations_miner := AnimatedSprite.[
        dwarf_miner_animated_sprite_idle,
        dwarf_miner_animated_sprite_walk,
        dwarf_miner_animated_sprite_mine_down,
        dwarf_miner_animated_sprite_mine_side,
        dwarf_miner_animated_sprite_mine_up,
        dwarf_miner_animated_sprite_die,
    ];

    animations_warrior := AnimatedSprite.[
        dwarf_warrior_animated_sprite_idle,
        dwarf_warrior_animated_sprite_walk,
        dwarf_warrior_animated_sprite_chop_down,
        dwarf_warrior_animated_sprite_chop_side,
        dwarf_warrior_animated_sprite_chop_up,
        dwarf_warrior_animated_sprite_die,
    ];

    animations: [..] AnimatedSprite;
    if dwarf_type == .MINER   then for animations_miner   array_add(*animations, it);
    if dwarf_type == .WARRIOR then for animations_warrior array_add(*animations, it);

    dwarf := Dwarf.{
        id                    = dwarf_id,
        pos                   = pos,
        hp                    = dwarf_starting_hp_by_type(dwarf_type),
        state                 = .DECIDING,
        animations            = animations,
        direction             = direction,
        dwarf_type            = dwarf_type,
        tile_id_mining        = 0,
        entity_id_attacking   = 0,
        attack_cooldown_ms    = dwarf_get_attack_cooldown_by_type(dwarf_type),
        is_facing_left        = false,
        spawn_grace_period_ms = DWARF_SPAWN_GRACE_PERIOD_MS,
    };

    table_set(*dwarf_id_to_index, dwarf_id, dwarves.count);
    array_add(*dwarves, dwarf);

    if gold_cost > 0 {
        context.game_state.gold -= gold_cost;
        particle_create_gold_cost(dwarf.pos, -1 * gold_cost, false);
    }

    return dwarf;
}

create_goblin :: (pos: Vector2) -> Goblin {
    goblin_id := increment_then_read(*entity_id_counter);
    // TODO: use this?..
    // direction := cast(Direction) cast(int) random_get_within_range(0, 3);

    goblin_animated_sprite_base := AnimatedSprite.{
        texture           = goblin_texture,
        active            = false,
        first_frame       = 1,
        color             = WHITE,
        rotation          = 0.0,
        frame_count       = 8,
        frame_duration_ms = 100,
        timer_ms          = 0,
        loops             = true,
    };

    // Warrior
    goblin_animated_sprite_idle := goblin_animated_sprite_base;
    goblin_animated_sprite_idle.first_frame = GOBLIN_ANIMATION_IDLE_START_FRAME;
    goblin_animated_sprite_idle.frame_count = GOBLIN_ANIMATION_IDLE_FRAME_COUNT;
    goblin_animated_sprite_idle.active = true;

    goblin_animated_sprite_walk := goblin_animated_sprite_base;
    goblin_animated_sprite_walk.first_frame = GOBLIN_ANIMATION_WALK_START_FRAME;
    goblin_animated_sprite_walk.frame_count = GOBLIN_ANIMATION_WALK_FRAME_COUNT;

    goblin_animated_sprite_chop := goblin_animated_sprite_base;
    goblin_animated_sprite_chop.first_frame = GOBLIN_ANIMATION_ATTACK_START_FRAME;
    goblin_animated_sprite_chop.frame_count = GOBLIN_ANIMATION_ATTACK_FRAME_COUNT;

    goblin_animated_sprite_die := goblin_animated_sprite_base;
    goblin_animated_sprite_die.first_frame = GOBLIN_ANIMATION_DIE_START_FRAME;
    goblin_animated_sprite_die.frame_count = GOBLIN_ANIMATION_DIE_FRAME_COUNT;

    animations : [..] AnimatedSprite;
    
    array_add(*animations, goblin_animated_sprite_idle);
    array_add(*animations, goblin_animated_sprite_walk);
    array_add(*animations, goblin_animated_sprite_chop);
    array_add(*animations, goblin_animated_sprite_die);

    goblin := Goblin.{
        id        = goblin_id,
        pos       = pos,
        hp        = GOBLIN_STARTING_HP,
        state     = .DECIDING,
        direction = .NORTH,
        // tile_ids_on_path intentionally not set
        animations = animations,
        attack_cooldown_ms = GOBLIN_ATTACK_COOLDOWN_MS,
    };

    tile_id := get_tile_id_by_pos(pos);

    table_set(*goblin_id_to_index, goblin_id, goblins.count);
    array_add(*goblins, goblin);

    return goblin;
}

create_shaman :: (pos: Vector2) -> Shaman {
    shaman_id := increment_then_read(*entity_id_counter);

    shaman_animated_sprite_base := AnimatedSprite.{
        texture           = shaman_texture,
        active            = false,
        first_frame       = 1,
        color             = WHITE,
        rotation          = 0.0,
        frame_count       = 8,
        frame_duration_ms = 150,
        timer_ms          = 0,
        loops             = true,
    };

    shaman_animated_sprite_reveal := shaman_animated_sprite_base;
    shaman_animated_sprite_reveal.first_frame = SHAMAN_ANIMATION_REVEAL_START_FRAME;
    shaman_animated_sprite_reveal.frame_count = SHAMAN_ANIMATION_REVEAL_FRAME_COUNT;
    shaman_animated_sprite_reveal.active = true;
    
    shaman_animated_sprite_idle := shaman_animated_sprite_base;
    shaman_animated_sprite_idle.first_frame = SHAMAN_ANIMATION_IDLE_START_FRAME;
    shaman_animated_sprite_idle.frame_count = SHAMAN_ANIMATION_IDLE_FRAME_COUNT;

    shaman_animated_sprite_attack_side := shaman_animated_sprite_base;
    shaman_animated_sprite_attack_side.first_frame = SHAMAN_ANIMATION_ATTACK_SIDE_START_FRAME;
    shaman_animated_sprite_attack_side.frame_count = SHAMAN_ANIMATION_ATTACK_SIDE_FRAME_COUNT;

    shaman_animated_sprite_attack_up := shaman_animated_sprite_base;
    shaman_animated_sprite_attack_up.first_frame = SHAMAN_ANIMATION_ATTACK_UP_START_FRAME;
    shaman_animated_sprite_attack_up.frame_count = SHAMAN_ANIMATION_ATTACK_UP_FRAME_COUNT;

    shaman_animated_sprite_attack_down := shaman_animated_sprite_base;
    shaman_animated_sprite_attack_down.first_frame = SHAMAN_ANIMATION_ATTACK_DOWN_START_FRAME;
    shaman_animated_sprite_attack_down.frame_count = SHAMAN_ANIMATION_ATTACK_DOWN_FRAME_COUNT;

    shaman_animated_sprite_summon := shaman_animated_sprite_base;
    shaman_animated_sprite_summon.first_frame = SHAMAN_ANIMATION_SUMMON_START_FRAME;
    shaman_animated_sprite_summon.frame_count = SHAMAN_ANIMATION_SUMMON_FRAME_COUNT;

    animations : [..] AnimatedSprite;
    
    array_add(*animations, shaman_animated_sprite_reveal);
    array_add(*animations, shaman_animated_sprite_idle);
    array_add(*animations, shaman_animated_sprite_attack_up);
    array_add(*animations, shaman_animated_sprite_attack_side);
    array_add(*animations, shaman_animated_sprite_attack_down);
    array_add(*animations, shaman_animated_sprite_summon);

    shaman := Shaman.{
        id        = shaman_id,
        pos       = pos,
        hp        = SHAMAN_STARTING_HP,
        state     = .REVEALING,
        direction = .NORTH,
        animations = animations,
        attack_cooldown_ms = 0,
        summon_cooldown_ms = SHAMAN_SUMMON_COOLDOWN_MS,
    };

    tile_id := get_tile_id_by_pos(pos);

    table_set(*shaman_id_to_index, shaman_id, shamans.count);
    array_add(*shamans, shaman);

    try_to_play_sound(SoundEffectType.SHAMAN_REVEAL, true);

    return shaman;
}

create_spider_queen :: (pos: Vector2) -> SpiderQueen {
    spider_queen_id := increment_then_read(*entity_id_counter);

    spider_queen_animated_sprite_base := AnimatedSprite.{
        texture           = spider_queen_texture,
        active            = false,
        first_frame       = 1,
        color             = WHITE,
        rotation          = 0.0,
        frame_count       = 8,
        frame_duration_ms = 150,
        timer_ms          = 0,
        loops             = true,
    };

    spider_queen_animated_sprite_reveal := spider_queen_animated_sprite_base;
    spider_queen_animated_sprite_reveal.first_frame = SPIDER_QUEEN_ANIMATION_REVEAL_START_FRAME;
    spider_queen_animated_sprite_reveal.frame_count = SPIDER_QUEEN_ANIMATION_REVEAL_FRAME_COUNT;
    spider_queen_animated_sprite_reveal.active = true;
    
    spider_queen_animated_sprite_idle := spider_queen_animated_sprite_base;
    spider_queen_animated_sprite_idle.first_frame = SPIDER_QUEEN_ANIMATION_IDLE_START_FRAME;
    spider_queen_animated_sprite_idle.frame_count = SPIDER_QUEEN_ANIMATION_IDLE_FRAME_COUNT;

    spider_queen_animated_sprite_attack_side := spider_queen_animated_sprite_base;
    spider_queen_animated_sprite_attack_side.first_frame = SPIDER_QUEEN_ANIMATION_ATTACK_SIDE_START_FRAME;
    spider_queen_animated_sprite_attack_side.frame_count = SPIDER_QUEEN_ANIMATION_ATTACK_SIDE_FRAME_COUNT;

    spider_queen_animated_sprite_attack_up := spider_queen_animated_sprite_base;
    spider_queen_animated_sprite_attack_up.first_frame = SPIDER_QUEEN_ANIMATION_ATTACK_UP_START_FRAME;
    spider_queen_animated_sprite_attack_up.frame_count = SPIDER_QUEEN_ANIMATION_ATTACK_UP_FRAME_COUNT;

    spider_queen_animated_sprite_attack_down := spider_queen_animated_sprite_base;
    spider_queen_animated_sprite_attack_down.first_frame = SPIDER_QUEEN_ANIMATION_ATTACK_DOWN_START_FRAME;
    spider_queen_animated_sprite_attack_down.frame_count = SPIDER_QUEEN_ANIMATION_ATTACK_DOWN_FRAME_COUNT;

    spider_queen_animated_sprite_summon := spider_queen_animated_sprite_base;
    spider_queen_animated_sprite_summon.first_frame = SPIDER_QUEEN_ANIMATION_SUMMON_START_FRAME;
    spider_queen_animated_sprite_summon.frame_count = SPIDER_QUEEN_ANIMATION_SUMMON_FRAME_COUNT;
    spider_queen_animated_sprite_summon.frame_duration_ms = SPIDER_QUEEN_ANIMATION_ATTACK_DOWN_FRAME_DURATION_MS;

    animations : [..] AnimatedSprite;
    
    array_add(*animations, spider_queen_animated_sprite_reveal);
    array_add(*animations, spider_queen_animated_sprite_idle);
    array_add(*animations, spider_queen_animated_sprite_attack_up);
    array_add(*animations, spider_queen_animated_sprite_attack_side);
    array_add(*animations, spider_queen_animated_sprite_attack_down);
    array_add(*animations, spider_queen_animated_sprite_summon);

    spider_queen := SpiderQueen.{
        id        = spider_queen_id,
        pos       = pos,
        hp        = SPIDER_QUEEN_STARTING_HP,
        state     = .REVEALING,
        direction = .SOUTH,
        animations = animations,
        attack_cooldown_ms = SPIDER_QUEEN_ATTACK_COOLDOWN_MS,
        summon_cooldown_ms = SPIDER_QUEEN_SUMMON_COOLDOWN_MS,
    };

    tile_id := get_tile_id_by_pos(pos);

    table_set(*spider_queen_id_to_index, spider_queen_id, spider_queens.count);
    array_add(*spider_queens, spider_queen);

    try_to_play_sound(SoundEffectType.SPIDER_QUEEN_REVEAL, true);

    return spider_queen;
}

create_spider :: (pos: Vector2) -> Spider {
    spider_id := increment_then_read(*entity_id_counter);

    spider_animated_sprite_base := AnimatedSprite.{
        texture           = spider_texture,
        active            = false,
        first_frame       = 1,
        color             = WHITE,
        rotation          = 0.0,
        frame_count       = 8,
        frame_duration_ms = 100,
        timer_ms          = 0,
        loops             = true,
    };

    spider_animated_sprite_idle := spider_animated_sprite_base;
    spider_animated_sprite_idle.first_frame = SPIDER_ANIMATION_IDLE_START_FRAME;
    spider_animated_sprite_idle.frame_count = SPIDER_ANIMATION_IDLE_FRAME_COUNT;
    spider_animated_sprite_idle.active = true;

    spider_animated_sprite_walk := spider_animated_sprite_base;
    spider_animated_sprite_walk.first_frame = SPIDER_ANIMATION_WALK_START_FRAME;
    spider_animated_sprite_walk.frame_count = SPIDER_ANIMATION_WALK_FRAME_COUNT;

    spider_animated_sprite_attack_up := spider_animated_sprite_base;
    spider_animated_sprite_attack_up.first_frame = SPIDER_ANIMATION_ATTACK_UP_START_FRAME;
    spider_animated_sprite_attack_up.frame_count = SPIDER_ANIMATION_ATTACK_UP_FRAME_COUNT;

    spider_animated_sprite_attack_down := spider_animated_sprite_base;
    spider_animated_sprite_attack_down.first_frame = SPIDER_ANIMATION_ATTACK_DOWN_START_FRAME;
    spider_animated_sprite_attack_down.frame_count = SPIDER_ANIMATION_ATTACK_DOWN_FRAME_COUNT;

    spider_animated_sprite_attack_side := spider_animated_sprite_base;
    spider_animated_sprite_attack_side.first_frame = SPIDER_ANIMATION_ATTACK_SIDE_START_FRAME;
    spider_animated_sprite_attack_side.frame_count = SPIDER_ANIMATION_ATTACK_SIDE_FRAME_COUNT;

    animations : [..] AnimatedSprite;
    
    array_add(*animations, spider_animated_sprite_idle);
    array_add(*animations, spider_animated_sprite_walk);
    array_add(*animations, spider_animated_sprite_attack_up);
    array_add(*animations, spider_animated_sprite_attack_down);
    array_add(*animations, spider_animated_sprite_attack_side);

    spider := Spider.{
        id        = spider_id,
        pos       = pos,
        hp        = SPIDER_STARTING_HP,
        state     = .DECIDING,
        direction = .NORTH,
        // tile_ids_on_path intentionally not set
        animations = animations,
        attack_cooldown_ms = SPIDER_ATTACK_COOLDOWN_MS,
    };

    tile_id := get_tile_id_by_pos(pos);

    table_set(*spider_id_to_index, spider_id, spiders.count);
    array_add(*spiders, spider);

    return spider;
}

create_outpost :: (pos: Vector2, is_home_base: bool) -> Outpost {
    outpost_id := increment_then_read(*entity_id_counter);

    outpost := Outpost.{
        id  = outpost_id,
        pos = pos,
        spawn_dwarf_cooldown_ms = DWARF_MINER_SPAWN_MS,
        is_home_base = is_home_base,
        hp = 1000,
        build_completion_percentage = ifx is_home_base then 1.0 else 0.0,
    };

    outpost_tile_id := get_tile_id_by_pos(outpost.pos);

    // Give a little breathing room with caves for the home base
    if is_home_base {
        BLOCKS_BEFORE_CAVES :: 10;
        for dy_idx: -BLOCKS_BEFORE_CAVES..BLOCKS_BEFORE_CAVES {
            for dx_idx: -BLOCKS_BEFORE_CAVES..BLOCKS_BEFORE_CAVES {
                // A circular clearing looks more natural
                if (dx_idx * dx_idx + dy_idx * dy_idx) > (BLOCKS_BEFORE_CAVES * BLOCKS_BEFORE_CAVES) {
                    continue;
                }

                neighbor_pos := Vector2.{ 
                    outpost.pos.x + (dx_idx * TILEMAP_GENERAL_WORLD_WIDTH), 
                    outpost.pos.y + (dy_idx * TILEMAP_GENERAL_WORLD_HEIGHT) 
                };
                
                found, neighbor_id := find_tile_id_by_pos(neighbor_pos);
                if found then set_tile_as_type(neighbor_id, .UNTOUCHED_DIRT, false, false);
            }
        }
    }

    // Dig out the tiles around the outpost (including the outpost tiles itself).
    // The outpost's canonical tile is the top left one, and its pos is the top
    // left of that tile. So, we step one tile northwest of that tile, and carve
    // out a 5 x 5 grid. The outpost takes up the center 3 x 3, and the 5 x 5 gives
    // it a little breathing room for dwarves to walk around.
    most_north_west_tile_id_to_carve_for_outpost := get_neighbor_tile_id_by_direction(outpost_tile_id, .NORTH_WEST);
    for col: 0..4 {
        for row: 0..4 {
            tile_id : s32 = xx (most_north_west_tile_id_to_carve_for_outpost + col + row * context.world_cols);
            set_tile_as_type(tile_id, .MINED, false, false);
            tile_prop : TileProperty = ifx is_home_base then .HOME_BASE_FLOOR else .OUTPOST_FLOOR;
            set_tile_property(tile_id, tile_prop);
        }
    }

    for col: 0..2 {
        for row: 0..2 {
            tile_id := outpost_tile_id + col + row * context.world_cols;
        }
    }

    table_set(*outpost_id_to_index, outpost_id, outposts.count);
    array_add(*outposts, outpost);

    return outpost;
}

game_over_if_touching_home_base :: (tile_id: s32) {
    kill_pos  := get_tile_pos_by_id(tile_id);
    kill_rect := Rectangle.{ kill_pos.x, kill_pos.y, TILEMAP_GENERAL_WORLD_WIDTH, TILEMAP_GENERAL_WORLD_HEIGHT };
    // PERF: can just save home base id at start up
    for outpost: outposts {
        if !outpost.is_home_base continue;

        home_base_rect := Rectangle.{ outpost.pos.x, outpost.pos.y, TILEMAP_GENERAL_WORLD_WIDTH * 3, TILEMAP_GENERAL_WORLD_HEIGHT * 3 };
        if CheckCollisionRecs(home_base_rect, kill_rect) {
            context.metagame.state = .GAME_OVER;
        }
    }
}

destroy_any_dynamite_touching_tile_id :: (tile_id: s32) {
    tile := get_tile_by_id(tile_id);
    if tile == null return;
    unset_tile_property(tile, TileProperty.HAS_DYNAMITE);
}

kill_particle_by_index :: (particle_index: s64) {
    particle_id_being_swapped := particles[particles.count - 1].id;
    particle_id_being_killed  := particles[particle_index].id;

    if particle_id_being_swapped != particle_id_being_killed {
        table_set(*particle_id_to_index, particle_id_being_swapped, particle_index);
    }
    table_remove(*particle_id_to_index, particle_id_being_killed);

    array_unordered_remove_by_index(*particles, particle_index);
}

kill_particle_by_id :: (particle_id: s32) {
    found, particle_index := table_find(*particle_id_to_index, particle_id);
    assert(found);
    kill_particle_by_index(particle_index);
}

get_neighbor_tile_id_by_direction :: (tile_id: s32, direction: Direction) -> s32 {
    dx := get_tile_direction_id_deltas(direction)[0];
    dy := get_tile_direction_id_deltas(direction)[1];
    return tile_id + dx + dy;
}

get_neighbor_tile_ids :: (tile_id: s32) -> [..] s32 {
    neighbor_tile_ids : [..] s32;
    neighbor_tile_ids.allocator = temp;

    for DIRECTIONS_CARDINAL {
        array_add(*neighbor_tile_ids, get_neighbor_tile_id_by_direction(tile_id, it));
    }

    return neighbor_tile_ids;
}

get_tile_by_id :: (tile_id: s32) -> *Tile {
    index_exists, tile_index := table_find(*context.tile_ids_to_index, tile_id);
    if (!index_exists) return null;

    return *context.tiles[tile_index];
}

// TODO: rename these as "by id" or something
is_tile_fully_mined :: (tile: Tile) -> bool {
    return tile.type == .MINED;
}

is_tile_cave :: (tile: Tile) -> bool {
    return tile.type == .CAVE;
}

is_tile_iron :: (tile: Tile) -> bool {
    return tile.type == .IRON;
}

is_tile_obsidian :: (tile: Tile) -> bool {
    return tile.type == .OBSIDIAN;
}

is_tile_wall :: (tile: Tile) -> bool {
    return tile.type == .WALL;
}

is_tile_hole :: (tile: Tile) -> bool {
    return tile.type == .HOLE;
}

is_tile_dirt :: (tile: Tile) -> bool {
    return tile.type == .UNTOUCHED_DIRT || tile.type == .TOUCHED_DIRT;
}

is_tile_fully_mined :: (tile_id: s32) -> bool {
    tile := get_tile_by_id(tile_id);
    if tile == null return false;
    return tile.type == .MINED;
}

is_tile_cave :: (tile_id: s32) -> bool {
    tile := get_tile_by_id(tile_id);
    if tile == null return false;
    return tile.type == .CAVE;
}

is_tile_iron :: (tile_id: s32) -> bool {
    tile := get_tile_by_id(tile_id);
    if tile == null return false;
    return tile.type == .IRON;
}

is_tile_obsidian :: (tile_id: s32) -> bool {
    tile := get_tile_by_id(tile_id);
    if tile == null return false;
    return tile.type == .OBSIDIAN;
}

is_tile_wall :: (tile_id: s32) -> bool {
    tile := get_tile_by_id(tile_id);
    if tile == null return false;
    return tile.type == .WALL;
}

is_tile_hole :: (tile_id: s32) -> bool {
    tile := get_tile_by_id(tile_id);
    if tile == null return false;
    return tile.type == .HOLE;
}

is_tile_dirt :: (tile_id: s32) -> bool {
    tile := get_tile_by_id(tile_id);
    if tile == null return true;
    return tile.type == .UNTOUCHED_DIRT || tile.type == .TOUCHED_DIRT;
}

is_tile_liquid :: (tile: Tile) -> bool {
    return (
        tile_has_property(tile, .LAVA_FLOWING)  ||
        tile_has_property(tile, .LAVA_STILL)    ||
        tile_has_property(tile, .WATER_FLOWING) ||
        tile_has_property(tile, .WATER_STILL)
    );
}

is_tile_liquid :: (tile: *Tile) -> bool {
    if tile == null return false;
    return is_tile_liquid(tile.*);
}

// Tile properties

tile_has_property :: (tile: Tile, tile_property: TileProperty) -> bool {
    return (tile.properties & tile_property) > 0;
}

tile_has_property :: (tile_id: s32, tile_property: TileProperty) -> bool {
    tile := get_tile_by_id(tile_id);
    if tile == null return false;
    return (tile.properties & tile_property) > 0;
}

set_tile_property :: (tile: *Tile, tile_property: TileProperty) {
    tile.properties |= tile_property;
}

set_tile_property :: (tile_id: s32, tile_property: TileProperty) -> tile_exists: bool {
    tile := get_tile_by_id(tile_id);
    if tile == null {
        assert_soft(false, "Tried to set a tile % property % but didn't find a tile.", tile_id, tile_property);
        return false;
    }

    tile.properties |= tile_property;
    return true;
}

unset_tile_property :: (tile: *Tile, tile_property: TileProperty) {
    tile.properties &= ~tile_property;
}

unset_tile_property :: (tile_id: s32, tile_property: TileProperty) -> tile_exists: bool {
    tile := get_tile_by_id(tile_id);
    if tile == null return false;
    tile.properties &= ~tile_property;
    return true;
}

set_tile_as_water_still :: (tile: *Tile) {
    unset_tile_property(tile, .WATER_FLOWING);
    set_tile_property(tile, .WATER_STILL);

    found, tile_index := table_find(*context.tile_ids_to_index, tile.id);
    assert(found);
    // This is an assumption that water turning into still would have previously been water flowing.
    array_unordered_remove_by_value(*tile_indices_water_flowing, tile_index);
    array_add(*tile_indices_water_still, tile_index);

    tile.animated_sprite = AnimatedSprite.{
        texture           = water_still_texture,
        active            = true,
        color             = WHITE,
        first_frame       = 1, 
        frame_count       = WATER_STILL_FRAME_COUNT,
        frame_duration_ms = WATER_STILL_FRAME_DURATION_MS,
        timer_ms          = WATER_STILL_FRAME_COUNT * WATER_STILL_FRAME_DURATION_MS, // Start at the end so it resets immediately so water starts flowing instantly
        loops             = true,
    };

    try_to_add_warning_and_alert_markers(tile.id, .WATER);
}

set_tile_as_water_still :: (tile_id: s32) {
    tile := get_tile_by_id(tile_id);
    if tile != null then set_tile_as_water_still(tile);
}

set_tile_as_water_flowing :: (tile: *Tile) {
    set_tile_property(tile, .WATER_FLOWING);

    found, tile_index := table_find(*context.tile_ids_to_index, tile.id);
    assert(found);
    array_add(*tile_indices_water_flowing, tile_index);

    tile.animated_sprite = AnimatedSprite.{
        texture           = water_flowing_texture,
        active            = true,
        color             = WHITE,
        first_frame       = 1,
        frame_count       = WATER_FLOWING_FRAME_COUNT,
        frame_duration_ms = WATER_FLOW_COOLDOWN_MS / WATER_FLOWING_FRAME_COUNT,
        timer_ms          = 0,
        loops             = true,
    };

    try_to_add_warning_and_alert_markers(tile.id, .WATER);
}

set_tile_as_water_flowing :: (tile_id: s32) {
    tile := get_tile_by_id(tile_id);
    if tile != null then set_tile_as_water_flowing(tile);
}

set_tile_as_lava_still :: (tile: *Tile) {
    unset_tile_property(tile, .LAVA_FLOWING);
    set_tile_property(tile, .LAVA_STILL);

    found, tile_index := table_find(*context.tile_ids_to_index, tile.id);
    assert(found);
    // This is an assumption that water turning into still would have previously been water flowing.
    array_unordered_remove_by_value(*tile_indices_lava_flowing, tile_index);
    array_add(*tile_indices_lava_still, tile_index);
    
    try_to_add_warning_and_alert_markers(tile.id, .LAVA);
}

set_tile_as_lava_still :: (tile_id: s32) {
    tile := get_tile_by_id(tile_id);
    if tile != null then set_tile_as_lava_still(tile);
}

set_tile_as_lava_flowing :: (tile: *Tile) {
    set_tile_property(tile, .LAVA_FLOWING);

    found, tile_index := table_find(*context.tile_ids_to_index, tile.id);
    assert(found);
    array_add(*tile_indices_lava_flowing, tile_index);

    tile.animated_sprite = AnimatedSprite.{
        texture           = lava_flowing_texture,
        active            = true,
        color             = WHITE,
        first_frame       = 1,
        frame_count       = LAVA_FLOWING_FRAME_COUNT,
        frame_duration_ms = LAVA_FLOW_COOLDOWN_MS / LAVA_FLOWING_FRAME_COUNT,
        timer_ms          = 0,
        loops             = true,
    };

    try_to_add_warning_and_alert_markers(tile.id, .LAVA);
}

set_tile_as_lava_flowing :: (tile_id: s32) {
    tile := get_tile_by_id(tile_id);
    if tile != null then set_tile_as_lava_flowing(tile);
}

is_tile_water_still :: (tile: Tile) -> bool {
    return tile_has_property(tile, .WATER_STILL);
}

is_tile_water_flowing :: (tile: Tile) -> bool {
    return tile_has_property(tile, .WATER_FLOWING);
}

is_tile_lava_still :: (tile: Tile) -> bool {
    return tile_has_property(tile, .LAVA_STILL);
}

is_tile_lava_flowing :: (tile: Tile) -> bool {
    return tile_has_property(tile, .LAVA_FLOWING);
}

is_tile_outpost_floor :: (tile: Tile) -> bool {
    return tile_has_property(tile, TileProperty.OUTPOST_FLOOR);
}

is_tile_home_base_floor :: (tile: Tile) -> bool {
    return tile_has_property(tile, TileProperty.HOME_BASE_FLOOR);
}

is_tile_encased :: (tile: Tile) -> bool {
    return tile_has_property(tile, TileProperty.ENCASED);
}

is_tile_dynamite :: (tile: Tile) -> bool {
    return tile_has_property(tile, TileProperty.HAS_DYNAMITE);
}

is_tile_treasure :: (tile: Tile) -> bool {
    return tile_has_property(tile, TileProperty.HAS_TREASURE);
}

is_tile_warning_water :: (tile: Tile) -> bool {
    return tile_has_property(tile, TileProperty.WATER_WARNING);
}

is_tile_alert_water :: (tile: Tile) -> bool {
    return tile_has_property(tile, TileProperty.WATER_ALERT);
}

is_tile_warning_lava :: (tile: Tile) -> bool {
    return tile_has_property(tile, TileProperty.LAVA_WARNING);
}

is_tile_alert_lava :: (tile: Tile) -> bool {
    return tile_has_property(tile, TileProperty.LAVA_ALERT);
}

is_tile_water_still :: (tile_id: s32) -> bool {
    return tile_has_property(tile_id, .WATER_STILL);
}

is_tile_water_flowing :: (tile_id: s32) -> bool {
    return tile_has_property(tile_id, .WATER_FLOWING);
}

is_tile_lava_still :: (tile_id: s32) -> bool {
    return tile_has_property(tile_id, .LAVA_STILL);
}

is_tile_lava_flowing :: (tile_id: s32) -> bool {
    return tile_has_property(tile_id, .LAVA_FLOWING);
}

is_tile_outpost_floor :: (tile_id: s32) -> bool {
    return tile_has_property(tile_id, TileProperty.OUTPOST_FLOOR);
}

is_tile_home_base_floor :: (tile_id: s32) -> bool {
    return tile_has_property(tile_id, TileProperty.HOME_BASE_FLOOR);
}

is_tile_encased :: (tile_id: s32) -> bool {
    return tile_has_property(tile_id, TileProperty.ENCASED);
}

is_tile_dynamite :: (tile_id: s32) -> bool {
    return tile_has_property(tile_id, TileProperty.HAS_DYNAMITE);
}

is_tile_treasure :: (tile_id: s32) -> bool {
    return tile_has_property(tile_id, TileProperty.HAS_TREASURE);
}

is_tile_warning_water :: (tile_id: s32) -> bool {
    return tile_has_property(tile_id, TileProperty.WATER_WARNING);
}

is_tile_alert_water :: (tile_id: s32) -> bool {
    return tile_has_property(tile_id, TileProperty.WATER_ALERT);
}

is_tile_warning_lava :: (tile_id: s32) -> bool {
    return tile_has_property(tile_id, TileProperty.LAVA_WARNING);
}

is_tile_alert_lava :: (tile_id: s32) -> bool {
    return tile_has_property(tile_id, TileProperty.LAVA_ALERT);
}

// TODO: entity kind, probably
is_tile_id_walkable_for_entity :: (tile_id: s32, entity_id: s32) -> bool {
    entities_on_tile := get_entities_on_tile(tile_id, true);
    if entities_on_tile.count > 1 return false;
    if entities_on_tile.count == 1 && entities_on_tile[0].id != entity_id return false;

    tile := get_tile_by_id(tile_id);
    if tile == null return false;

    if #complete tile.type == {
        case .MINED;           return true;

        case .UNTOUCHED_DIRT;  return false;
        case .TOUCHED_DIRT;    return false;
        case .CAVE;            return false;
        case .IRON;            return false;
        case .OBSIDIAN;        return false;
        case .WALL;            return false;
        case .HOLE;            return false;
    }
}

is_tile_mineable :: (tile_id: s32) -> bool {
    tile := get_tile_by_id(tile_id);
    if tile == null return true; // Null tiles are untouched, which is mineable

    if #complete tile.type == {
        case .UNTOUCHED_DIRT;  return true;
        case .TOUCHED_DIRT;    return true;
        case .IRON;            return true;
        case .WALL;            return true;

        case .MINED;           return false;
        case .CAVE;            return false;
        case .OBSIDIAN;        return false;
        case .HOLE;            return false;
    }
}

is_tile_id_walkable_or_mineable_for_entity :: (tile_id: s32, entity_id: s32) -> bool {
    return is_tile_id_walkable_for_entity(tile_id, entity_id) || is_tile_mineable(tile_id);
}

get_neighbor_tile_ids_of_type :: (tile_id: s32, tile_type: TileType) -> [..] s32 {
    neighbor_tile_ids : [..] s32;
    neighbor_tile_ids.allocator = temp;
    
    dx, dy : s32;

    for DIRECTIONS_COMPASS {
        dx = get_tile_direction_id_deltas(it)[0];
        dy = get_tile_direction_id_deltas(it)[1];

        neighbor_id := tile_id + dx + dy;

        should_add_neighbor_to_list := false;
        if #complete tile_type == {
            case .UNTOUCHED_DIRT;  should_add_neighbor_to_list = is_tile_dirt(neighbor_id);
            case .TOUCHED_DIRT;    should_add_neighbor_to_list = is_tile_dirt(neighbor_id);
            case .MINED;           should_add_neighbor_to_list = is_tile_fully_mined(neighbor_id);
            case .CAVE;            should_add_neighbor_to_list = is_tile_cave(neighbor_id);
            case .IRON;            should_add_neighbor_to_list = is_tile_iron(neighbor_id);
            case .OBSIDIAN;        should_add_neighbor_to_list = is_tile_obsidian(neighbor_id);
            case .WALL;            should_add_neighbor_to_list = is_tile_wall(neighbor_id);
            case .HOLE;            should_add_neighbor_to_list = is_tile_hole(neighbor_id);
        }

        if should_add_neighbor_to_list array_add(*neighbor_tile_ids, neighbor_id);
    }

    return neighbor_tile_ids;
}

handle_encasement :: (tile_id: s32) {
    encasing_obsidian_tile_ids_set: Table(s32, s32);
    did_encase := check_encasement(tile_id, *encasing_obsidian_tile_ids_set);

    // If we did encase a section, find the inside portion that is encased.
    // Start by casting a ray north, the first tile *needs* to be non-obsidian. If it isn't,
    // cast in the next cardinal direction. Once we find a cardinal direction that starts
    // with non-obsidian, go until out of bounds. Tally up the amount of times we intersect
    // *visited* obsidian tiles. If the crossings is odd, then this direction is inside the
    // encasement. If it is even, it is not.
    if did_encase {
        // We may have multiple directions of encasement. Consider a block being placed in
        // the middle of two, three, or even four diamonds that were only missing the spot
        // that was just placed.
        directions_of_encasement: [..] Direction;
        directions_of_encasement.allocator = temp;

        tile_pos := get_tile_pos_by_id(tile_id);
        dx, dy: float32;
        for i: 0..3 {
            dx = TILE_DIRECTION_DELTAS[i][0];
            dy = TILE_DIRECTION_DELTAS[i][1];

            multiplier := 1;
            encasing_hits := 0;
            should_continue_looking_in_this_direction := true;
            is_intersecting_encasing_tile := false;
            while should_continue_looking_in_this_direction {
                neighbor_pos := Vector2.{ tile_pos.x + dx * multiplier, tile_pos.y + dy * multiplier };
                found_neighbor, neighbor_id := find_tile_id_by_pos(neighbor_pos);

                if !found_neighbor { // Hit out of bounds
                    should_continue_looking_in_this_direction = false;
                } else if table_contains(*encasing_obsidian_tile_ids_set, neighbor_id) {
                    if multiplier == 1 {
                        // If we hit obsidian as the very first tile, it's cooked.
                        should_continue_looking_in_this_direction = false;
                    } else if !is_intersecting_encasing_tile {
                        is_intersecting_encasing_tile = true;
                        encasing_hits += 1;
                    }
                } else {
                    is_intersecting_encasing_tile = false;
                }
        
                multiplier += 1;
            }

            if encasing_hits % 2 == 1 then array_add(*directions_of_encasement, cast(Direction) i);
        }

        for directions_of_encasement {
            tile_to_start_encasing_id := tile_id;
            if it == .NORTH tile_to_start_encasing_id -= xx context.world_cols;
            if it == .SOUTH tile_to_start_encasing_id += xx context.world_cols;
            if it == .EAST  tile_to_start_encasing_id += 1;
            if it == .WEST  tile_to_start_encasing_id -= 1;

            try_to_encase_tiles(tile_to_start_encasing_id);
        }
    }
}

check_encasement :: (tile_id: s32, encasing_obsidian_tile_ids_set: *Table) -> (did_encase: bool) {
    encaseable_neighbor_ids := get_neighbor_tile_ids_of_type(tile_id, TileType.OBSIDIAN);
    hole_neighbor_ids       := get_neighbor_tile_ids_of_type(tile_id, TileType.HOLE);
    for hole_neighbor_ids array_add(*encaseable_neighbor_ids, it);

    // We need at least 2 adjacent obsidian tiles to form a loop
    if encaseable_neighbor_ids.count < 2 return false;

    found_any_loop := false;

    // Check pairs of neighbors to see if they connect through the existing wall.
    for i: 0..encaseable_neighbor_ids.count-2 {
        // Exclude the second neighbor from being within the orbit of the first.
        // This excludes neighbor patterns for which we couldn't have created a
        // new encasement.
        neighbor_ids_to_exclude := get_neighbor_tile_ids_of_type(encaseable_neighbor_ids[i], TileType.OBSIDIAN);

        for j: i+1..encaseable_neighbor_ids.count-1 {
            if array_find(neighbor_ids_to_exclude, encaseable_neighbor_ids[j]) continue;

            start_id := encaseable_neighbor_ids[i];
            end_id   := encaseable_neighbor_ids[j];

            // Run BFS to get an ordered array of tile IDs.
            found_at_least_one_hole, path := find_shortest_obsidian_path(start_id, end_id, tile_id);
            path_has_hole := found_at_least_one_hole || is_tile_hole(tile_id);
            if path.count > 0 && path_has_hole {
                cycle_points: [..] Vector2;
                cycle_points.allocator = temp;
                
                // Only build the cycle points first
                for tile: path {
                    array_add(*cycle_points, get_tile_pos_by_id(tile));
                }

                // If it actually has volume, THEN add it to the encasement table
                if check_interior_volume(cycle_points) > 0 {
                    for tile: path {
                        table_set(encasing_obsidian_tile_ids_set, tile, 1738);
                    }
                    found_any_loop = true;
                }
            }
        }
    }

    return found_any_loop;
}

// BFS of the two obsidian blocks neighboring 
find_shortest_obsidian_path :: (start_id: s32, end_id: s32, ignore_id: s32) -> found_at_least_one_hole: bool, path: [..] s32 {
    path: [..] s32;
    path.allocator = temp;

    found_at_least_one_hole := false;

    // Track which tiles we've seen so we don't loop infinitely
    visited: Table(s32, bool);
    visited.allocator = temp;
    // defer deinit(*visited);

    // Track the "parent" of each tile to reconstruct the path later
    came_from: Table(s32, s32);
    came_from.allocator = temp;
    // defer deinit(*came_from);

    // The BFS queue
    queue: [..] s32;
    queue.allocator = temp;
    // defer array_free(queue);

    // Initialize BFS with our starting neighbor
    array_add(*queue, start_id);
    table_set(*visited, start_id, true);

    found_path := false;

    while queue.count > 0 {
        curr_id := pop_front(*queue);

        // If we reached the target neighbor, we're done searching.
        if curr_id == end_id {
            found_path = true;
            break;
        }

        for DIRECTIONS_COMPASS {
            dx := get_tile_direction_id_deltas(it)[0];
            dy := get_tile_direction_id_deltas(it)[1];
            
            neighbor_id := curr_id + dx + dy; 

            // Don't step on the tile we just placed. If we could, then we wouldn't actually
            // be detecting any loops. Think about it.
            if neighbor_id == ignore_id continue;
            if !is_tile_obsidian(neighbor_id) && !is_tile_hole(neighbor_id) continue;
            if table_contains(*visited, neighbor_id) continue;

            if is_tile_hole(neighbor_id) found_at_least_one_hole = true;
            table_set(*visited, neighbor_id, true);
            table_set(*came_from, neighbor_id, curr_id);
            array_add(*queue, neighbor_id);
        }
    }

    // Reconstruct the path. This is important because the Shoelace thing needs the points to be in order.
    if found_path {
        // Walk backwards from end_id to start_id using our came_from map
        curr := end_id;
        while curr != start_id {
            array_add(*path, curr);
            
            success, parent := table_find(*came_from, curr);
            assert(success, "Path reconstruction failed to find parent!");
            curr = parent;
        }
        array_add(*path, start_id);
    }

    return found_at_least_one_hole, path;
}

check_interior_volume :: (cycle: [] Vector2) -> float {
    area: float = 0;
    n := cycle.count;
    
    // Shoelace Formula
    for i: 0..n-1 {
        j := (i + 1) % n;
        area += (cycle[i].x * cycle[j].y) - (cycle[j].x * cycle[i].y);
    }
    area = abs(area) / 2.0;

    // Pick's Theorem
    boundary_points := cast(float) n;
    interior_points := area - (boundary_points / 2.0) + 1.0;

    return interior_points;
}

try_to_encase_tiles :: (starting_tile_id: s32) {
    found_liquid: bool = false;
    hole_ids : [..] s32;
    hole_ids.allocator = temp;

    ids_processed: Table(s32, s32);
    ids_processed.allocator = temp;

    ids_to_process: [..] s32;
    ids_to_process.allocator = temp;

    encased_ids: [..] s32;
    encased_ids.allocator = temp;

    array_add(*ids_to_process, starting_tile_id);

    while ids_to_process.count > 0 {
        // Get the next id to process
        id := pop_front_unordered_fast(*ids_to_process);

        // Make sure the id is valid and hasn't already been processed
        id_already_processed := table_contains(*ids_processed, id);
        if id_already_processed continue;
        if is_tile_obsidian(id) continue;

        // We need to keep track of the holes that are involved in case this
        // does turn out to be an encasement, because we'll need to tint them
        // and their trenches.
        if is_tile_hole(id) {
            array_add(*hole_ids, id);
            continue;
        }

        // Check if this tile is liquid
        if is_tile_water_still(id) {
            found_liquid = true;
        }

        if is_tile_water_flowing(id) {
            found_liquid = true;
            set_tile_as_water_still(id);
        }

        if is_tile_lava_still(id) {
            found_liquid = true;
        }

        if is_tile_lava_flowing(id) {
            found_liquid = true;
            set_tile_as_lava_still(id);
        }

        // Mark it as processed and encased
        array_add(*encased_ids, id);
        table_set(*ids_processed, id, 1738);

        // Add neighbors as needing to be processed
        array_add(*ids_to_process, id - xx context.world_cols);
        array_add(*ids_to_process, id + xx context.world_cols);
        array_add(*ids_to_process, id + 1);
        array_add(*ids_to_process, id - 1);
    }

    // If we found a liquid, mark the tiles as encased
    if found_liquid {
        for tile_id: encased_ids {
            tile := get_tile_by_id(tile_id);
            
            // If the tile is undefined, that just means that it's an untouched dirt in the encasement.
            // Sloppy play from the player, but definitely allowed. Since the encasement tinting is a
            // property on a tile, we'll have to create a touched dirt tile in order to set that.
            if tile == null {
                set_tile_as_type(tile_id, .TOUCHED_DIRT, false, false);
                tile = get_tile_by_id(tile_id);
            }

            tile.properties |= TileProperty.ENCASED;
        }
        
        for hole_id: hole_ids {
            tile := get_tile_by_id(hole_id);
            assert_soft(tile != null, "No hole tile ids should be invalid here, this probably indicates a problem with the hole detection above");
            tile.properties |= TileProperty.ENCASED;
        }
    }
}

is_tile_spreadable :: (tile_id: s32) -> bool {
    tile := get_tile_by_id(tile_id);
    if tile == null return false;
    
    if #complete tile.type == {
        case .MINED; {
            return !is_tile_liquid(tile);
        }

        case .UNTOUCHED_DIRT;  return false;
        case .TOUCHED_DIRT;    return false;
        case .CAVE;            return false;
        case .IRON;            return false;
        case .OBSIDIAN;        return false;
        case .WALL;            return false;
        case .HOLE;            return false;
    }
}

are_all_neighbors_unable_to_be_spread_to :: (tile_id: s32) -> bool {
    north_tile_id : s32 = tile_id - xx context.world_rows;
    south_tile_id : s32 = tile_id + xx context.world_rows;
    east_tile_id  : s32 = tile_id + 1;
    west_tile_id  : s32 = tile_id - 1;

    is_neighbor_north_spreadable := is_tile_spreadable(north_tile_id);
    is_neighbor_south_spreadable := is_tile_spreadable(south_tile_id);
    is_neighbor_east_spreadable  := is_tile_spreadable(east_tile_id);
    is_neighbor_west_spreadable  := is_tile_spreadable(west_tile_id);

    return (
        !is_neighbor_north_spreadable &&
        !is_neighbor_south_spreadable &&
        !is_neighbor_east_spreadable &&
        !is_neighbor_west_spreadable
    );
}

try_to_set_cardinal_neighbors_as_flowing_tile_type :: (tile_id: s32, as_liquid: TileProperty) -> (directions_flowed: [4] bool) {
    directions_flowed := bool.[false, false, false, false];

    for DIRECTIONS_CARDINAL {
        neighbor_tile_id := get_neighbor_tile_id_by_direction(tile_id, it);
        neighbor_tile    := get_tile_by_id(neighbor_tile_id);
        if neighbor_tile == null continue;

        // If the tile is a wall and you are lava, damage it a bit.
        as_lava := as_liquid == .LAVA_STILL || as_liquid == .LAVA_FLOWING;

        if is_tile_wall(neighbor_tile_id) && as_lava {
            new_health : s16 = xx (get_tile_by_id(neighbor_tile_id).health - LAVA_DAMAGE_PER_HIT);

            if new_health <= 0 {
                set_tile_as_type(neighbor_tile_id, .MINED, false, false);
            } else {
                get_tile_by_id(neighbor_tile_id).health = new_health;
            }

            continue;
        }

        if is_tile_spreadable(neighbor_tile_id) {
            if as_liquid == .WATER_STILL   then set_tile_as_water_still(neighbor_tile_id);
            if as_liquid == .WATER_FLOWING then set_tile_as_water_flowing(neighbor_tile_id);
            if as_liquid == .LAVA_STILL    then set_tile_as_lava_still(neighbor_tile_id);
            if as_liquid == .LAVA_FLOWING  then set_tile_as_lava_flowing(neighbor_tile_id);
            directions_flowed[it_index] = true;
        }
    }

    return directions_flowed;
}

get_world_rect_from_pos :: inline (pos: Vector2, size: int = 1) -> Rectangle {
    return Rectangle.{
        pos.x, pos.y, xx (TILEMAP_GENERAL_WORLD_WIDTH * size), xx (TILEMAP_GENERAL_WORLD_HEIGHT * size),
    };
}

draw_path :: (path: Path) {
    start_pos := get_tile_pos_by_id(path.start_tile_id);
    end_pos   := get_tile_pos_by_id(get_path_end_tile_id(path));

    ARROW_SOURCE :: Rectangle.{
        2 * TILEMAP_GENERAL_TILE_WIDTH,
        0 * TILEMAP_GENERAL_TILE_HEIGHT,
        TILEMAP_GENERAL_TILE_WIDTH,
        TILEMAP_GENERAL_TILE_HEIGHT,
    };

    start_arrow_dest := Rectangle.{
        start_pos.x + TILEMAP_GENERAL_WORLD_WIDTH  * 0.5,
        start_pos.y + TILEMAP_GENERAL_WORLD_HEIGHT * 0.5,
        TILEMAP_GENERAL_WORLD_WIDTH,
        TILEMAP_GENERAL_WORLD_HEIGHT,
    };

    start_arrow_rotation := get_angle_from_north(start_pos, end_pos);

    DrawTexturePro(tilemap_texture_general, ARROW_SOURCE, start_arrow_dest, Vector2.{ TILEMAP_GENERAL_WORLD_WIDTH * 0.5, TILEMAP_GENERAL_WORLD_HEIGHT * 0.5 }, start_arrow_rotation,  WHITE);
    
    DrawLineEx(
        Vector2.{ start_pos.x + TILEMAP_GENERAL_WORLD_WIDTH * 0.5, start_pos.y + TILEMAP_GENERAL_WORLD_HEIGHT * 0.5 },
        Vector2.{ end_pos.x + TILEMAP_GENERAL_WORLD_WIDTH * 0.5, end_pos.y + TILEMAP_GENERAL_WORLD_HEIGHT * 0.5 },
        2.0,
        GREEN
    );

    END_SIDE_LENGTH :: 6.5;
    DrawRectangleV(
        Vector2.{
            end_pos.x + TILEMAP_GENERAL_WORLD_WIDTH * 0.5 - END_SIDE_LENGTH * 0.5,
            end_pos.y + TILEMAP_GENERAL_WORLD_WIDTH * 0.5 - END_SIDE_LENGTH * 0.5,
        },
        Vector2.{ END_SIDE_LENGTH, END_SIDE_LENGTH },
        GREEN
    );
}

draw_path_from_all_tile_ids :: (tile_ids: [] s32) {
    for tile_id: tile_ids {
        tile_pos    := get_tile_pos_by_id(tile_id);
        tile_rect   := get_world_rect_from_pos(tile_pos);
        tile_center := get_rect_center(tile_rect);

        DrawCircleV(tile_center, 2.0, PINK);
    }
}

get_paths :: (from_pos: Vector2, to_pos: Vector2) -> (path_1: Path, path_2: Path) {
    new_target_tile_rect := get_tile_rect_that_pos_is_within(get_world_width(), get_world_height(), TILEMAP_GENERAL_WORLD_WIDTH, TILEMAP_GENERAL_WORLD_HEIGHT, to_pos);
    new_target_tile_pos  := Vector2.{ new_target_tile_rect.x, new_target_tile_rect.y };
    new_target_tile_id   := get_tile_id_by_pos(new_target_tile_pos);

    tile_rect_mouse_started_on := get_tile_rect_that_pos_is_within(get_world_width(), get_world_height(), TILEMAP_GENERAL_WORLD_WIDTH, TILEMAP_GENERAL_WORLD_HEIGHT, from_pos);
    tile_pos_mouse_started_on  := get_rect_pos(tile_rect_mouse_started_on);
    tile_id_mouse_started_on   := get_tile_id_by_pos(tile_pos_mouse_started_on);

    // We need to separate the dx and dy
    dx := new_target_tile_rect.x - tile_rect_mouse_started_on.x;
    dy := new_target_tile_rect.y - tile_rect_mouse_started_on.y;
    
    // Check which one is larger, that'll be the first leg
    x_is_larger := abs(dx) > abs(dy);

    middle_tile_rect := Rectangle.{
        tile_rect_mouse_started_on.x + ifx x_is_larger then dx else 0,
        tile_rect_mouse_started_on.y + ifx x_is_larger then 0 else dy,
        TILEMAP_GENERAL_WORLD_WIDTH,
        TILEMAP_GENERAL_WORLD_HEIGHT,
    };
    middle_tile_pos := get_rect_pos(middle_tile_rect);
    middle_tile_id  := get_tile_id_by_pos(middle_tile_pos);

    end_tile_rect := Rectangle.{
        middle_tile_rect.x + ifx x_is_larger then 0 else dx,
        middle_tile_rect.y + ifx x_is_larger then dy else 0,
        TILEMAP_GENERAL_WORLD_WIDTH,
        TILEMAP_GENERAL_WORLD_HEIGHT,
    };
    end_tile_pos := get_rect_pos(end_tile_rect);
    end_tile_id  := get_tile_id_by_pos(end_tile_pos);

    path_1 := Path.{
        start_tile_id = tile_id_mouse_started_on,
        direction     = get_direction_of_vector(tile_pos_mouse_started_on, middle_tile_pos),
        tile_count    = get_tile_id_count_from_tile_to_tile_cardinal(tile_id_mouse_started_on, middle_tile_id),
    };

    path_2 := Path.{
        start_tile_id = middle_tile_id,
        direction     = get_direction_of_vector(middle_tile_pos, end_tile_pos),
        tile_count    = get_tile_id_count_from_tile_to_tile_cardinal(middle_tile_id, end_tile_id),
    };

    return path_1, path_2;
}

get_path_cost :: (path: Path) -> int {
    return path.tile_count * GOLD_COST_PATH_STEP;
}

get_path_end_tile_id :: (path: Path) -> s32 {
    dx := get_tile_direction_id_deltas(path.direction)[0];
    dy := get_tile_direction_id_deltas(path.direction)[1];

    return path.start_tile_id + xx (path.tile_count * dx) + xx (path.tile_count * dy);
}

get_tile_ids_on_path :: (path: Path) -> [..] s32 {
    tile_ids: [..] s32;
    tile_ids.allocator = temp;

    cursor: s32;
    for 0..path.tile_count {
        dx := get_tile_direction_id_deltas(path.direction)[0];
        dy := get_tile_direction_id_deltas(path.direction)[1];

        tile_id := path.start_tile_id + xx (it * dx) + xx (it * dy);

        array_add(*tile_ids, tile_id);
    }

    return tile_ids;
}

get_tile_id_count_from_tile_to_tile_cardinal :: (from_tile_id: s32, to_tile_id: s32) -> int {
    on_same_col, dir_col := are_tile_ids_on_same_world_column(from_tile_id, to_tile_id);
    on_same_row, dir_row := are_tile_ids_on_same_world_row(from_tile_id, to_tile_id);
    
    assert(on_same_col || on_same_row);

    if on_same_col {
        foo := abs(from_tile_id - to_tile_id) * context.world_cols_recip;
        return cast(int) foo;
    }

    if on_same_row {
        return cast(int) abs(from_tile_id - to_tile_id);
    }

    assert(false);
    return -1;
}

are_tile_ids_on_same_world_column :: (tile_id_a: s32, tile_id_b: s32) -> (same: bool, direction: Direction) {
    direction : Direction = ifx tile_id_a < tile_id_b then .NORTH else .SOUTH;
    same := abs(tile_id_a - tile_id_b) % context.world_cols == 0;
    return same, direction;
}

are_tile_ids_on_same_world_row :: (tile_id_a: s32, tile_id_b: s32) -> (same: bool, direction: Direction) {
    direction : Direction = ifx tile_id_a < tile_id_b then .WEST else .EAST;
    same := abs(tile_id_a - tile_id_b) < context.world_cols;
    return same, direction;
}

get_direction_of_vector :: (start_pos: Vector2, end_pos: Vector2) -> Direction {
    if      start_pos.x == end_pos.x && start_pos.y > end_pos.y  return .NORTH;
    else if start_pos.x == end_pos.x && start_pos.y < end_pos.y  return .SOUTH;
    else if start_pos.x < end_pos.x  && start_pos.y == end_pos.y return .EAST;
    else if start_pos.x > end_pos.x  && start_pos.y == end_pos.y return .WEST;
    else return .NORTH;
}

get_angle_from_north :: (start_pos: Vector2, end_pos: Vector2) -> float32 {
    if      start_pos.x == end_pos.x && start_pos.y > end_pos.y  return 0.0;   // north
    else if start_pos.x == end_pos.x && start_pos.y < end_pos.y  return 180.0; // south
    else if start_pos.x < end_pos.x  && start_pos.y == end_pos.y return 90.0;  // east
    else if start_pos.x > end_pos.x  && start_pos.y == end_pos.y return 270.0; // west
    else return 0.0;
}    

set_cave_as_mined :: (tile_id: s32, cave_type: CaveType, grant_points: bool, grant_gold: bool, tile_ids_of_cave: * [..] s32) {
    tile_type : TileType;

    if #complete cave_type == {
        case .EMPTY;
        case .SHAMAN;
        case .SPIDER_QUEEN;
        // TODO: spider cave?
            
        case .WATER;
            set_tile_as_water_still(tile_id);
        case .LAVA;
            set_tile_as_lava_still(tile_id);
        case .TREASURE;
            rng := random_get_within_range(0, 1);
            is_treasure := rng <= 0.333;
            if is_treasure then set_tile_property(tile_id, .HAS_TREASURE);
        case .GOBLIN;
            #if GOBLIN_SPAWN_ENABLED {
                rng := random_get_within_range(0, 1);
                is_goblin := rng <= 0.25;
                if is_goblin create_goblin(get_tile_pos_by_id(tile_id));
            }
    }

    set_tile_as_type(tile_id, .MINED, grant_points, grant_gold);
    array_add(tile_ids_of_cave, tile_id);

    // Recursively go through neighbors and set them as mined as well.
    for DIRECTIONS_CARDINAL {
        neighbor_id := get_neighbor_tile_id_by_direction(tile_id, it);

        if is_tile_cave(neighbor_id) {
            set_cave_as_mined(neighbor_id, cave_type, grant_points, grant_gold, tile_ids_of_cave);
        }
    }
}

set_tile_as_type :: (tile_id: s32, as_type : TileType, grant_points: bool, grant_gold: bool) {
    type_before_change : TileType;
    
    // TODO: use type_before_change
    tile_was_iron        := is_tile_iron(tile_id);
    tile_was_dirt        := !tile_was_iron && !is_tile_fully_mined(tile_id);
    tile_was_alert_water := is_tile_alert_water(tile_id);
    tile_was_alert_lava  := is_tile_alert_lava(tile_id);

    // Set the type to the new tile type.
    tile_exists, tile_index := table_find(*context.tile_ids_to_index, tile_id);
    if tile_exists {
        type_before_change = context.tiles[tile_index].type;
        context.tiles[tile_index].type = as_type;
    } else {
        new_tile := Tile.{
            id              = tile_id,
            pos             = get_tile_pos_by_id(tile_id),
            type            = as_type,
            health          = DIRT_HEALTH,       // TODO ?
            properties      = 0,
            animated_sprite = AnimatedSprite.{}, // TODO ?
            trench_directions_sides = 0,
            trench_directions_corners_mostly_crust  = 0,
            trench_directions_corners_mostly_dirt   = 0,
            trench_directions_corners_special_crust = 0,
            trench_directions_dark = 0,
            iron_twinkle_cooldown_ms = random_int_within_range(0, 5000),
        };

        table_set(*context.tile_ids_to_index, tile_id, context.tiles.count);
        tile_index = context.tiles.count;
        array_add(*context.tiles, new_tile);
    }

    tile := get_tile_by_id(tile_id);
    assert(tile != null);

    // TODO: shouldn't this only happen if the tile doesn't already exist?
    // 
    // Add tile index to chunk
    chunk := get_chunk_by_tile_id(tile.id);
    index_to_add := context.tiles.count - 1;
    array_add(*chunk.tile_indices, index_to_add);

    // Sanity check
    {
        chunk_index_max := -1;
        for chunk.tile_indices {
            if it > chunk_index_max then chunk_index_max = it;
        }
        assert(chunk_index_max < context.tiles.count);
    }

    if #complete type_before_change == {
        case .UNTOUCHED_DIRT;
        case .CAVE;
        case .MINED;
        case .WALL;
        case .OBSIDIAN;
        case .HOLE;
        case .IRON; {
            array_unordered_remove_by_value(*tile_indices_iron_ore, tile_index);
        }
        case .TOUCHED_DIRT;
    }

    if #complete as_type == {
        case .UNTOUCHED_DIRT; {
            update_trenches_if_necessary(tile_id);
        }
        case .CAVE; {
            update_trenches_if_necessary(tile_id);
        }
        case .MINED; {
            if tile_was_iron {
                if grant_gold {
                    context.game_state.gold += GOLD_FROM_MINE_IRON;
                    particle_create_gold_cost(tile.pos, GOLD_FROM_MINE_IRON, true);
                }

                if grant_points then context.game_state.points += POINTS_FROM_MINE_IRON;
            }

            if tile_was_dirt {
                if grant_gold {
                    context.game_state.gold += GOLD_FROM_MINE_DIRT;
                    particle_create_gold_cost(tile.pos, GOLD_FROM_MINE_DIRT, true);
                }

                if grant_points then context.game_state.points += POINTS_FROM_MINE_DIRT;
            }

            // TODO: It would be better if we had a parameter that explicitly was called mined_manually tbh.
            // Check whether this grants gold or not because that indicates whether or not it was mined manually.
            if grant_gold && tile_was_alert_water {
                create_alert(.WATER, tile.pos);
            }

            // TODO: It would be better if we had a parameter that explicitly was called mined_manually tbh.
            // Check whether this grants gold or not because that indicates whether or not it was mined manually.
            if grant_gold && tile_was_alert_lava {
                create_alert(.LAVA, tile.pos);
            }

            update_trenches_if_necessary(tile_id);
        }
        case .WALL; {
            update_trenches_if_necessary(tile_id);
        }
        case .OBSIDIAN;
        case .HOLE;
        case .IRON; {
            array_add(*tile_indices_iron_ore, tile_index);
        }
        case .TOUCHED_DIRT;
    }
}

// Flood fill
spawn_iron :: (starting_tile_id: s32) {
    IRON_VEIN_SIZE_MIN :: 8;
    IRON_VEIN_SIZE_MAX :: 15;

    size := cast(int) random_get_within_range(xx IRON_VEIN_SIZE_MIN, xx IRON_VEIN_SIZE_MAX);
    max_tile_id := context.world_cols * context.world_rows;

    ids_to_process: [..] s32;
    ids_to_process.allocator = temp;

    ids_processed_set: Table(s32, s32);
    ids_processed_set.allocator = temp;

    array_add(*ids_to_process, starting_tile_id);

    while ids_to_process.count > 0 && size > 0 {
        // Get the next id to process
        id := pop_front(*ids_to_process);

        // Make sure the id is valid and hasn't already been processed
        id_already_processed := table_contains(*ids_processed_set, id);
        if id_already_processed continue;
        if id <= 0 continue;
        if id > max_tile_id continue;

        // Mark the tile id as iron
        set_tile_as_type(id, .IRON, false, false);

        // Mark it as processed
        table_add(*ids_processed_set, id, 1738);
        size -= 1;

        // Add neighbors as needing to be processed
        array_add(*ids_to_process, xx (id - context.world_cols));
        array_add(*ids_to_process, xx (id + context.world_cols));
        array_add(*ids_to_process, id + 1);
        array_add(*ids_to_process, id - 1);
    }
}

detect_entity_within_radius :: (
    $T: Type,
    starting_tile_id: s32,
    max_depth: s32,
    tile_must_be_walkable: bool,
    entity_id_doing_the_searching: s32
) -> found: bool, entity: T, tile_id_path_to_dwarf: [..] s32
#modify { return uses_entity_with_as(cast(*Type_Info) T); }
{
    max_tile_id := context.world_cols * context.world_rows;
    empty_path: [..] s32; 

    Queue_Item :: struct {
        id: s32;
        depth: s32;
    }

    ids_to_process : [..] Queue_Item;
    ids_to_process.allocator = temp;

    came_from_map : Table(s32, s32);
    came_from_map.allocator = temp;

    tile_id_to_entity := entity_get_tile_id_to_entity(T);

    array_add(*ids_to_process, .{starting_tile_id, 0});
    table_set(*came_from_map, starting_tile_id, -1); 

    while ids_to_process.count > 0 {
        item  := pop_front(*ids_to_process);
        id    := item.id;
        depth := item.depth;

        if depth > max_depth        continue; 
        if id <= 0                  continue;
        if id > max_tile_id         continue;
        if !is_tile_fully_mined(id) continue;
        if tile_must_be_walkable && !is_tile_id_walkable_for_entity(id, entity_id_doing_the_searching) continue;

        detected, entity := table_find(tile_id_to_entity, id);
        if detected {
            path: [..] s32;
            path.allocator = temp;
            
            current_id := id;
            while current_id != starting_tile_id {
                array_add(*path, current_id);
                found_parent, parent_id := table_find(*came_from_map, current_id);
                if !found_parent break; 
                
                current_id = parent_id;
            }
            
            for i: 0..path.count / 2 - 1 {
                temp_val := path[i];
                path[i] = path[path.count - 1 - i];
                path[path.count - 1 - i] = temp_val;
            }
            
            return true, entity, path;
        }

        queue_neighbor :: (neighbor_id: s32, parent_id: s32, next_depth: s32) #expand {
            if !table_contains(*came_from_map, neighbor_id) {
                table_set(*came_from_map, neighbor_id, parent_id);
                array_add(*ids_to_process, .{neighbor_id, next_depth});
            }
        }

        // Add neighbors, incrementing the distance by 1
        queue_neighbor(id - xx context.world_rows, id, depth + 1);
        queue_neighbor(id + xx context.world_rows, id, depth + 1);
        queue_neighbor(id + 1, id, depth + 1);
        queue_neighbor(id - 1, id, depth + 1);
    }

    return false, T.{}, empty_path;
}

// TODO: general version that also returns the Type
find_cardinal_neighbor_entity :: (tile_id: s32, $T: Type) -> found_entity: bool, entity: *T, direction: Direction
#modify { return uses_entity_with_as(cast(*Type_Info) T); }
{
    tile_id_to_entity := entity_get_tile_id_to_entity(T);

    for DIRECTIONS_CARDINAL {
        neighbor_id := get_neighbor_tile_id_by_direction(tile_id, it);
        neighbor_has_entity, entity := table_find(tile_id_to_entity, neighbor_id);
        if neighbor_has_entity return true, entity, it;
    }

    return false, null, .CENTER;
}

find_line_of_sight_entity :: (tile_id: s32, $T: Type, line_of_sight_tile_count: int) -> bool, *T, tile_ids_path: [] s32
#modify { return uses_entity_with_as(cast(*Type_Info) T); }
{
    tile_id_to_entity := entity_get_tile_id_to_entity(T);

    for direction: DIRECTIONS_CARDINAL {
        tile_ids_path : [..] s32;
        tile_ids_path.allocator = temp;

        dx := get_tile_direction_id_deltas(direction)[0];
        dy := get_tile_direction_id_deltas(direction)[1];
        
        for distance_multiplier: 1..line_of_sight_tile_count {
            neighbor_id := tile_id + (distance_multiplier * dx) + (distance_multiplier * dy);
            array_add(*tile_ids_path, xx neighbor_id);

            neighbor_has_entity, entity := table_find(tile_id_to_entity, xx neighbor_id);
            if neighbor_has_entity return true, entity, tile_ids_path;

        }
    }

    return false, null, s32.[];
}

detect_tile_within_radius :: (
    starting_tile_id: s32,
    max_radius: s32,
    fn_that_determines_if_we_found_the_tile: (s32) -> bool,
    tile_must_be_walkable: bool,
    entity_id_doing_the_searching: s32
) -> found: bool, tile_id: s32, path: [] s32 {
    max_tile_id := context.world_cols * context.world_rows;

    ids_to_process: [..] s32;
    ids_to_process.allocator = temp;

    ids_processed_set: Table(s32, s32);
    ids_processed_set.allocator = temp;

    // Key is the current node, and the value is the predecessor.
    predecessors: Table(s32, s32);

    array_add(*ids_to_process, starting_tile_id);

    while ids_to_process.count > 0 {
        // Get the next id to process
        id := pop_front(*ids_to_process);

        // Make sure the id is valid and hasn't already been processed
        if table_contains(*ids_processed_set, id) continue;
        if id <= 0 continue;
        if id > max_tile_id continue;
        if tile_must_be_walkable && !is_tile_id_walkable_for_entity(id, entity_id_doing_the_searching) continue;
        if get_steps_between_tiles(id, starting_tile_id) > max_radius continue;

        // If thing is found, return
        if fn_that_determines_if_we_found_the_tile(id) {
            // Reconstruct the reverse path (from the target to the starting id).
            // We only have a table of predecessors, so we have to start with a
            // reverse path like this, but we easily reverse it to get the actual path.

            reverse_path : [..] s32;
            reverse_path.allocator = temp;

            final_path : [..] s32;
            final_path.allocator = temp;

            // Start from the id of iron we found.
            current_node_id := id;

            // Build the reverse path backwards by walking through the predecessor tree
            // until we no longer find any predecessors.
            while current_node_id != starting_tile_id {
                array_add(*reverse_path, current_node_id);
                next_predecessor_found, next_predecessor := table_find(*predecessors, current_node_id);
                assert(next_predecessor_found);
                current_node_id = next_predecessor;
            }
            array_add(*reverse_path, starting_tile_id);

            // Now reverse the reverse path to get the final path
            for 0..reverse_path.count-1 {
                array_add(*final_path, reverse_path[reverse_path.count-1 - it]);
            }

            return true, id, final_path;
        }

        // If not the thing, mark it as processed
        table_set(*ids_processed_set, id, 1738);

        neighbor_id_north := id - xx context.world_cols;
        neighbor_id_south := id + xx context.world_cols;
        neighbor_id_east  := id + 1;
        neighbor_id_west  := id - 1;

        // Add neighbors as needing to be processed
        array_add(*ids_to_process, neighbor_id_north);
        array_add(*ids_to_process, neighbor_id_south);
        array_add(*ids_to_process, neighbor_id_east);
        array_add(*ids_to_process, neighbor_id_west);

        // Add it to the predecessors table so we can reconstruct the path
        // if we eventually do find it.
        if !table_contains(*ids_processed_set, neighbor_id_north) then table_set(*predecessors, neighbor_id_north, id);
        if !table_contains(*ids_processed_set, neighbor_id_south) then table_set(*predecessors, neighbor_id_south, id);
        if !table_contains(*ids_processed_set, neighbor_id_east)  then table_set(*predecessors, neighbor_id_east, id);
        if !table_contains(*ids_processed_set, neighbor_id_west)  then table_set(*predecessors, neighbor_id_west, id);
    }

    return false, 0, .[];
}

// Determines how far away tiles are:
// identical tile ids ---------> 0
// cardinal neighbor tile ids -> 1
// diagonal neighbor tile ids -> 2
// etc.
get_steps_between_tiles :: (tile_id_a: s32, tile_id_b: s32) -> int {
    row_steps := abs(tile_id_b - tile_id_a) / context.world_rows;
    col_steps := abs(tile_id_b - tile_id_a) / context.world_cols;
    return row_steps + col_steps; 
}

derive_things_to_draw :: () {
    array_reset(*tiles_to_draw_this_frame);
    array_reset(*tile_indices_to_draw_this_frame_iron_ore);
    array_reset(*alerts_to_draw_this_frame);
    array_reset(*outposts_to_draw_this_frame);
    array_reset(*dwarves_to_draw_this_frame);
    array_reset(*goblins_to_draw_this_frame);
    array_reset(*shamans_to_draw_this_frame);
    array_reset(*spider_queens_to_draw_this_frame);
    array_reset(*spiders_to_draw_this_frame);
    array_reset(*paths_to_draw_this_frame);
    array_reset(*particles_to_draw_this_frame);

    derive_tiles_to_draw_this_frame :: () {
        for chunk: chunks {
            window_rect := Rectangle.{
                context.window_start.x,
                context.window_start.y,
                context.window_end.x - context.window_start.x,
                context.window_end.y - context.window_start.y
            };

            if CheckCollisionRecs(chunk.rect, window_rect) {
                // PERF: is this slow?
                for tile_index: chunk.tile_indices {
                    tile := context.tiles[tile_index];

                    array_add(*tiles_to_draw_this_frame, tile);

                    if tile.type == .IRON {
                        array_add(*tile_indices_to_draw_this_frame_iron_ore, tile_index);
                    }
                }
            }
        }
    }
    derive_tiles_to_draw_this_frame();

    derive_outposts_to_draw_this_frame :: () {
        for outpost: outposts {
            pos := outpost.pos;

            if pos.x + TILEMAP_GENERAL_WORLD_WIDTH  < context.window_start.x continue;
            if pos.x - TILEMAP_GENERAL_WORLD_WIDTH  > context.window_end.x   continue;
            if pos.y - TILEMAP_GENERAL_WORLD_HEIGHT > context.window_end.y   continue;
            if pos.y + TILEMAP_GENERAL_WORLD_HEIGHT < context.window_start.y continue;

            array_add(*outposts_to_draw_this_frame, outpost);
        }
    }
    derive_outposts_to_draw_this_frame();

    // Derive viewable dwarves
    derive_dwarves_to_draw_this_frame :: () {
        for dwarf: dwarves {
            pos := dwarf.pos;

            if pos.x + TILEMAP_GENERAL_WORLD_WIDTH < context.window_start.x continue;
            if pos.x - TILEMAP_GENERAL_WORLD_WIDTH > context.window_end.x continue;
            
            if pos.y - TILEMAP_GENERAL_WORLD_HEIGHT > context.window_end.y continue;
            if pos.y + TILEMAP_GENERAL_WORLD_HEIGHT < context.window_start.y continue;

            array_add(*dwarves_to_draw_this_frame, dwarf);
        }
    }
    derive_dwarves_to_draw_this_frame();

    // Derive viewable goblins
    derive_goblins_to_draw_this_frame :: () {
        for goblin: goblins {
            pos := goblin.pos;

            if pos.x + TILEMAP_GENERAL_WORLD_WIDTH < context.window_start.x continue;
            if pos.x - TILEMAP_GENERAL_WORLD_WIDTH > context.window_end.x continue;
            
            if pos.y - TILEMAP_GENERAL_WORLD_HEIGHT > context.window_end.y continue;
            if pos.y + TILEMAP_GENERAL_WORLD_HEIGHT < context.window_start.y continue;

            array_add(*goblins_to_draw_this_frame, goblin);
        }
    }
    derive_goblins_to_draw_this_frame();

    // Derive viewable shamans
    derive_shamans_to_draw_this_frame :: () {
        for shaman: shamans {
            pos := shaman.pos;

            if pos.x + TILEMAP_GENERAL_WORLD_WIDTH < context.window_start.x continue;
            if pos.x - TILEMAP_GENERAL_WORLD_WIDTH > context.window_end.x continue;
            
            if pos.y - TILEMAP_GENERAL_WORLD_HEIGHT > context.window_end.y continue;
            if pos.y + TILEMAP_GENERAL_WORLD_HEIGHT < context.window_start.y continue;

            array_add(*shamans_to_draw_this_frame, shaman);
        }
    }
    derive_shamans_to_draw_this_frame();

    // Derive viewable spider queens
    derive_spider_queens_to_draw_this_frame :: () {
        for spider_queen: spider_queens {
            pos := spider_queen.pos;

            if pos.x + TILEMAP_GENERAL_WORLD_WIDTH < context.window_start.x continue;
            if pos.x - TILEMAP_GENERAL_WORLD_WIDTH > context.window_end.x continue;
            
            if pos.y - TILEMAP_GENERAL_WORLD_HEIGHT > context.window_end.y continue;
            if pos.y + TILEMAP_GENERAL_WORLD_HEIGHT < context.window_start.y continue;

            array_add(*spider_queens_to_draw_this_frame, spider_queen);
        }
    }
    derive_spider_queens_to_draw_this_frame();

    // Derive viewable spiders
    derive_spiders_to_draw_this_frame :: () {
        for spider: spiders {
            pos := spider.pos;

            if pos.x + TILEMAP_GENERAL_WORLD_WIDTH < context.window_start.x continue;
            if pos.x - TILEMAP_GENERAL_WORLD_WIDTH > context.window_end.x continue;
            
            if pos.y - TILEMAP_GENERAL_WORLD_HEIGHT > context.window_end.y continue;
            if pos.y + TILEMAP_GENERAL_WORLD_HEIGHT < context.window_start.y continue;

            array_add(*spiders_to_draw_this_frame, spider);
        }
    }
    derive_spiders_to_draw_this_frame();

    // Derive viewable paths
    derive_paths_to_draw_this_frame :: () {
        for path: paths {
            start_tile_pos := get_tile_pos_by_id(path.start_tile_id);
            end_tile_pos   := get_tile_pos_by_id(get_path_end_tile_id(path));

            if (
                start_tile_pos.x  + TILEMAP_GENERAL_WORLD_WIDTH < context.window_start.x &&
                end_tile_pos.x    + TILEMAP_GENERAL_WORLD_WIDTH < context.window_start.x
            ) continue;

            if (
                start_tile_pos.x  - TILEMAP_GENERAL_WORLD_WIDTH > context.window_end.x &&
                end_tile_pos.x    - TILEMAP_GENERAL_WORLD_WIDTH > context.window_end.x
            ) continue;

            if (
                start_tile_pos.y  - TILEMAP_GENERAL_WORLD_WIDTH > context.window_end.y &&
                end_tile_pos.y    - TILEMAP_GENERAL_WORLD_WIDTH > context.window_end.y
            ) continue;
                
            if (
                start_tile_pos.y  + TILEMAP_GENERAL_WORLD_WIDTH < context.window_start.y &&
                end_tile_pos.y    + TILEMAP_GENERAL_WORLD_WIDTH < context.window_start.y
            ) continue;

            array_add(*paths_to_draw_this_frame, path);
        }
    }
    derive_paths_to_draw_this_frame();

    // Derive viewable particles
    derive_particles_to_draw_this_frame :: () {
        for particle: particles {
            if particle.position.x + TILEMAP_GENERAL_WORLD_WIDTH < context.window_start.x continue;
            if particle.position.x - TILEMAP_GENERAL_WORLD_WIDTH > context.window_end.x continue;
            
            if particle.position.y - TILEMAP_GENERAL_WORLD_HEIGHT > context.window_end.y continue;
            if particle.position.y + TILEMAP_GENERAL_WORLD_HEIGHT < context.window_start.y continue;
            
            array_add(*particles_to_draw_this_frame, particle);
        }
    }
    derive_particles_to_draw_this_frame();
}

reveal_cave_if_necessary :: (tile_id: s32, grant_points: bool, grant_gold: bool) -> revealed_cave: bool, cave_type: CaveType {
    check_is_neighbor_unreavealed_cave :: (tile_id: s32) -> found_cave_neighbor: bool, cave_neighbor_id: s32 {
        for DIRECTIONS_CARDINAL {
            neighbor_id := get_neighbor_tile_id_by_direction(tile_id, it);
            if is_tile_cave(neighbor_id) return true, neighbor_id;
        }

        return false, -1;
    }

    cave_type: CaveType;

    neighbor_is_unrevealed_cave, cave_tile_id := check_is_neighbor_unreavealed_cave(tile_id);
    if neighbor_is_unrevealed_cave {
        // TODO: tweak these chances
        //
        // First, decide what kind of cave this will be.
        // cave_type = cast(CaveType) cast(int) random_get_within_range(0, xx enum_count(CaveType));
        cave_type = .SPIDER_QUEEN;

        // Next, recursively reveal the tiles of the cave and spawn any alerts you might need.
        cave_tile_ids : [..] s32;
        set_cave_as_mined(cave_tile_id, cave_type, grant_points, grant_gold, *cave_tile_ids);

        if #complete cave_type == {
            case .EMPTY;        // no op
            case .WATER; {
                create_alert(.WATER, get_tile_pos_by_id(tile_id));
            }
            case .LAVA; {
                create_alert(.LAVA, get_tile_pos_by_id(tile_id));
            }
            case .TREASURE; {
                create_alert(.TREASURE, get_tile_pos_by_id(tile_id));
            }
            case .GOBLIN; {
                create_alert(.GOBLINS, get_tile_pos_by_id(tile_id));
            }
            case .SHAMAN; {
                create_alert(.SHAMAN, get_tile_pos_by_id(tile_id));

                is_cave_eligible_for_shaman, shaman_tile_id := do_tile_ids_form_a_rectangle_somewhere_within_them(cave_tile_ids, 2, 2);
                if is_cave_eligible_for_shaman {
                    shaman_tile_pos := get_tile_pos_by_id(shaman_tile_id);
                    create_shaman(shaman_tile_pos);
                } else {
                    // TODO: Instead of picking shaman and then checking, check first.
                    //
                    // If this was marked to be a shaman cave but it was too small, try something else. 
                    reveal_cave_if_necessary(tile_id, grant_points, grant_gold);
                }
            }
            case .SPIDER_QUEEN; {
                create_alert(.SPIDER_QUEEN, get_tile_pos_by_id(tile_id));

                is_cave_eligible_for_spider_queen, spider_queen_tile_id := do_tile_ids_form_a_rectangle_somewhere_within_them(cave_tile_ids, 4, 3);
                if is_cave_eligible_for_spider_queen {
                    spider_queen_tile_pos := get_tile_pos_by_id(spider_queen_tile_id);
                    create_spider_queen(spider_queen_tile_pos);
                } else {
                    // TODO: Instead of picking spider queen and then checking, check first.
                    //
                    // If this was marked to be a spider queen cave but it was too small, try something else. 
                    reveal_cave_if_necessary(tile_id, grant_points, grant_gold);
                }
            }
        }
    }

    return neighbor_is_unrevealed_cave, cave_type;
}

// TODO: it might be nice to know how many there are / get all of them.
do_tile_ids_form_a_rectangle_somewhere_within_them :: (tile_ids: [..] s32, size_x: int, size_y: int) -> (do_they_have_the_rectangle: bool, tile_id_of_top_left_of_rectangle: s32) {
    rectangle_area := size_x * size_y;
    tile_ids_to_check_as_top_left_corner := array_copy(tile_ids);
    while tile_ids_to_check_as_top_left_corner.count > rectangle_area {
        // Take the last element of the ids to check as our next potential top left corner.
        potential_top_left_tile_id := tile_ids_to_check_as_top_left_corner[tile_ids_to_check_as_top_left_corner.count - 1];
        
        // search for top right corner tile
        corresponding_top_right_tile_id_found := array_find(tile_ids, potential_top_left_tile_id + xx (size_x - 1));
        if !corresponding_top_right_tile_id_found {
            tile_ids_to_check_as_top_left_corner.count -= 1;
            continue;
        }

        // search for bottom left corner
        corresponding_bottom_left_tile_id_found := array_find(tile_ids, potential_top_left_tile_id + xx ((size_y - 1) * context.world_cols));
        if !corresponding_bottom_left_tile_id_found {
            tile_ids_to_check_as_top_left_corner.count -= 1;
            continue;
        }

        // search for bottom right corner
        corresponding_bottom_right_tile_id_found := array_find(tile_ids, potential_top_left_tile_id + xx (((size_y - 1) * context.world_cols) + (size_x - 1)));
        if !corresponding_bottom_right_tile_id_found {
            tile_ids_to_check_as_top_left_corner.count -= 1;
            continue;
        }

        return true, potential_top_left_tile_id;
    }

    return false, 0;
}

get_rect_center :: (rect: Rectangle) -> Vector2 {
    return Vector2.{ rect.x + rect.width * 0.5, rect.y + rect.height * 0.5 };
}

get_tile_rect_that_pos_is_within :: (world_width: int, world_height: int, tile_width: int, tile_height: int, pos_in_world: Vector2) -> Rectangle {
    grid_col := cast(int)(pos_in_world.x / tile_width);
    grid_row := cast(int)(pos_in_world.y / tile_height);

    // Calculate the top-left pixel position of that specific tile
    tile_x := grid_col * tile_width;
    tile_y := grid_row * tile_height;

    return Rectangle.{ xx tile_x, xx tile_y, xx tile_width, xx tile_height };
}

// Ok I admit it, I copy pasted this from Gemini I'M SORRY!!!
get_tile_pos_by_id :: (id: s32) -> Vector2 {
    // IDs are not zero-indexed, but pixel positions are, so we normalize this right off the bat.
    index := id - 1;

    // Bitwise AND (&) acts as Modulo to get the X column
    grid_x := index & context.world_cols_mask; 
    
    // Right Shift (>>) acts as Division to get the Y row
    grid_y := index >> context.world_cols_shift; 

    pixel_x := cast(float32) grid_x * TILE_WIDTH_F;
    pixel_y := cast(float32) grid_y * TILE_HEIGHT_F;

    return Vector2.{ pixel_x, pixel_y };
}

get_tile_id_by_pos :: (pos: Vector2) -> s32 {
    found_tile, tile_id := find_tile_id_by_pos(pos);
    assert(found_tile);
    return tile_id;
}

find_tile_id_by_pos :: (pos: Vector2) -> found_tile: bool, tile_id: s32 {
    grid_x := cast(s32) (pos.x * TILEMAP_GENERAL_WORLD_WIDTH_RECIPROCAL);
    grid_y := cast(s32) (pos.y * TILEMAP_GENERAL_WORLD_HEIGHT_RECIPROCAL);
    
    if grid_x < 0 || grid_x >= context.world_cols return false, 0;
    if grid_y < 0 || grid_y >= context.world_rows return false, 0;
    
    index : s32 = (grid_y * xx context.world_cols) + grid_x;
    
    return true, index + 1;
}

get_rect_pos :: (rect: Rectangle) -> Vector2 {
    return { rect.x, rect.y };
}

/**
 * frequency: how many blocks before the next gradient. The higher the frequency, the less blocks in between gradients
 */
perlin_noise_2d :: (desired_values: s32, starting_frequency: s32 = 1, starting_amplitude: float32 = 1.0, octaves: s32 = 1) -> perlin_2d: [] float {
    assert(desired_values > 0,     "You probably want a positive DESIRED_VALUES. If not, delete this assertion.");
    assert(starting_frequency > 0, "You probably want a positive starting_frequency. If not, delete this assertion.");
    assert(octaves > 0,            "You probably want a positive octaves. If not, delete this assertion.");
    assert(desired_values % starting_frequency == 0, "The perlin noise frequency must be a divisor of the number of desired values.");

    // TODO: temp allocator?
    results : [..] float;

    random_grid_gradients: [..] Vector2;
    random_grid_gradients.allocator = temp;

    for i: 0..(desired_values * desired_values - 1) {
        array_add(*results, 0.0);
    }

    for octave: 1..octaves {
        random_grid_gradients.count = 0;

        octave_factor       := pow(2.0, cast(float) octave - 1);
        amplitude           := starting_amplitude / octave_factor;
        frequency           := cast(int) (starting_frequency * octave_factor);
        blocks_per_section  := cast(int) (desired_values / frequency);
        max_raw_noise_value := blocks_per_section * sqrt(2) / 2;

        assert(blocks_per_section > 0, "Got zero blocks per section during 2d perlin noise generation. You probably have too many octaves.");
        
        for row: 0..frequency {
            for col: 0..frequency {
                gradient_x := random_get_within_range(-1.0, 1.0);
                gradient_y := random_get_within_range(-1.0, 1.0);
                gradient   := Vector2Normalize(Vector2.{ gradient_x, gradient_y });

                array_add(*random_grid_gradients, gradient);
            }
        }

        for row: 0..desired_values-1 {
            for col: 0..desired_values-1 {
                curr := Vector2.{ xx col, xx row };
                
                // The absolute coordinates of the current grid's corners that the point is within. 
                north_west := Vector2.{ xx (col - (col % blocks_per_section)), xx (row - (row % blocks_per_section)) }; 
                north_east := Vector2.{ xx (col - (col % blocks_per_section) + blocks_per_section), xx (row - (row % blocks_per_section)) };
                south_west := Vector2.{ xx (col - (col % blocks_per_section)), xx (row - (row % blocks_per_section) + blocks_per_section) };
                south_east := Vector2.{ xx (col - (col % blocks_per_section) + blocks_per_section), xx (row - (row % blocks_per_section) + blocks_per_section) };
                
                // The absolute distance between the current point and the grid's corners.
                north_west_delta := Vector2Subtract(north_west, curr);
                north_east_delta := Vector2Subtract(north_east, curr);
                south_west_delta := Vector2Subtract(south_west, curr);
                south_east_delta := Vector2Subtract(south_east, curr);

                // The indices of the array holding the gradient vectors for each of the grid corners.
                north_west_gradient_index := cast(int) ((north_west.x / blocks_per_section) + (north_west.y / blocks_per_section * (frequency + 1)));
                north_east_gradient_index := cast(int) ((north_east.x / blocks_per_section) + (north_east.y / blocks_per_section * (frequency + 1)));
                south_west_gradient_index := cast(int) ((south_west.x / blocks_per_section) + (south_west.y / blocks_per_section * (frequency + 1)));
                south_east_gradient_index := cast(int) ((south_east.x / blocks_per_section) + (south_east.y / blocks_per_section * (frequency + 1)));

                // The gradient vectors for each of the grid corners.
                north_west_gradient := random_grid_gradients[north_west_gradient_index];
                north_east_gradient := random_grid_gradients[north_east_gradient_index];
                south_west_gradient := random_grid_gradients[south_west_gradient_index];
                south_east_gradient := random_grid_gradients[south_east_gradient_index];

                // The dot product of each gradient vector with the corresponding distance vector.
                north_west_dot := dot_product(north_west_gradient, north_west_delta);
                north_east_dot := dot_product(north_east_gradient, north_east_delta);
                south_west_dot := dot_product(south_west_gradient, south_west_delta);
                south_east_dot := dot_product(south_east_gradient, south_east_delta);

                // Percent traveled the grid in each direction. So if 30% of the way through the x coords,
                // t_x would be 0.300000.
                t_x := abs((curr.x - north_west.x) / blocks_per_section);
                t_y := abs((curr.y - north_west.y) / blocks_per_section);

                north_lerp := lerp(north_west_dot, north_east_dot, smootherstep(t_x));
                south_lerp := lerp(south_west_dot, south_east_dot, smootherstep(t_x));
                perlin     := lerp(north_lerp, south_lerp, smootherstep(t_y));

                results[row * desired_values + col] += amplitude * (perlin / max_raw_noise_value);
            }
        }
    }

    return results;
}

smootherstep :: (x: float) -> float {
    if x <= 0.0 return 0.0;
    if x >= 1.0 return 1.0;
    return (6 * x * x * x * x * x) - (15 * x * x * x * x) + (10 * x * x * x); 
}

steepstep :: (x: float) -> float {
    if x >= 0.5 return 1.0;
    return x;
}

// TODO: infer return type or bake it or whatever
// TODO: would be cool to autogenerate these
entity_get_by_id :: (entity_kind: EntityKind, id: s32) -> (found: bool, entity: *Entity)
{
    entity_id_to_index : Table(s32, s64);
    if #complete entity_kind == {
        case .Outpost;     entity_id_to_index = outpost_id_to_index;
        case .Dwarf;       entity_id_to_index = dwarf_id_to_index;
        case .Goblin;      entity_id_to_index = goblin_id_to_index;
        case .Shaman;      entity_id_to_index = shaman_id_to_index;
        case .SpiderQueen; entity_id_to_index = spider_queen_id_to_index;
        case .Spider;      entity_id_to_index = spider_id_to_index;
    }

    found, index := table_find(*entity_id_to_index, id);

    if !found return false, null;

    entity := entity_get_by_index(entity_kind, index);
    
    return found, entity;
}

entity_get_by_index :: (entity_kind: EntityKind, index: s64) -> *Entity
{
    if #complete entity_kind == {
        case .Outpost;     return *(outposts[index]);
        case .Dwarf;       return *(dwarves[index]);
        case .Goblin;      return *(goblins[index]);
        case .Shaman;      return *(shamans[index]);
        case .SpiderQueen; return *(spider_queens[index]);
        case .Spider; return *(spiders[index]);
    }
}

// TODO: would be cool to autogenerate these
entity_get_kind_from_type :: (entity_type: Type) -> EntityKind
{
    if entity_type == {
        case Outpost;     return .Outpost;
        case Dwarf;       return .Dwarf;
        case Goblin;      return .Goblin;
        case Shaman;      return .Shaman;
        case SpiderQueen; return .SpiderQueen;
        case Spider;      return .Spider;
        case;
            assert_soft(false, "Missed entity type, probably");
            return .Dwarf;
    }
}

entity_direction_update :: (entity: *$T/interface Moveable) {
    if entity.direction == .EAST then entity.is_facing_left = false;
    if entity.direction == .WEST then entity.is_facing_left = true;
}

entity_kill_if_touching_liquid :: (entity_index: s64, $entity_type: Type) -> did_kill_entity: bool
#modify { return uses_entity_with_as(cast(*Type_Info) entity_type); }
{
    entity_array   := entity_get_array(entity_type);
    entity         := entity_array[entity_index];
    entity_tile_id := entity_get_canonical_tile_id(entity);
    entity_tile    := get_tile_by_id(entity_tile_id);

    return entity_kill_if_touching_liquid(entity_index, entity_tile, entity_type);
}

entity_kill_if_touching_liquid :: (entity_index: s64, entity_tile: *Tile, $entity_type: Type) -> did_kill_entity: bool
#modify { return uses_entity_with_as(cast(*Type_Info) entity_type); }
{
    if is_tile_liquid(entity_tile) {
        entity_kill_by_index(entity_index, entity_type);
        return true;
    }
    return false;
}

entity_set_direction_to_face_next_target :: (entity: *$T/interface Moveable) {
    assert_soft(entity.tile_ids_on_path.count > 0, "Tried setting entity % direction to face next target, but entity has no target.\n", entity.id);

    target_tile_id   := entity.tile_ids_on_path[0];
    previous_tile_id := get_previous_tile_id(entity);

    if      target_tile_id == previous_tile_id - xx context.world_rows entity.direction = .NORTH;
    else if target_tile_id == previous_tile_id + xx context.world_rows entity.direction = .SOUTH;
    else if target_tile_id == previous_tile_id + 1 entity.direction = .EAST;
    else if target_tile_id == previous_tile_id - 1 entity.direction = .WEST;
    else if target_tile_id != previous_tile_id assert(false);
}

entity_kill_by_index :: (entity_index: s64, $entity_type: Type) 
#modify { return uses_entity_with_as(cast(*Type_Info) entity_type); }
{
    entity_kind := entity_get_kind_from_type(entity_type);
    entity_array := entity_get_array(entity_type);
    entity_id_to_index := entity_get_id_to_index(entity_type);

    entity_being_swapped_id := entity_array[entity_array.count - 1].id;
    entity_being_killed_id  := entity_array[entity_index].id;
    entity_being_killed_pos := entity_array[entity_index].pos;

     // Anything that has to happen before de-registering them.
     if #complete entity_kind == {
        case .Dwarf;
            dwarf_being_kill := dwarves[entity_index];
            // PERF: do this not terribly
            //
            // Remove dwarf any outpost assignment lists
            if dwarf_being_kill.dwarf_type == .WARRIOR {
                for *outpost: outposts {
                    removed_count := array_unordered_remove_by_value(*outpost.dwarf_warrior_ids, entity_being_killed_id);
                    if removed_count > 0 break;
                }
            }

            particle_create_dwarf_death(entity_being_killed_pos);
        case .Goblin;
            particle_create_goblin_death(entity_being_killed_pos);
        case .Outpost;
            outpost_being_killed := outposts[entity_index];
            if outpost_being_killed.is_home_base {
                context.metagame.state = .GAME_OVER;
            }
        case .Shaman;
            particle_create_shaman_death(entity_being_killed_pos);
        case .SpiderQueen;
            particle_create_spider_queen_death(entity_being_killed_pos);
        case .Spider;
            // TODO: particle_create_spider_death(entity_being_killed_pos);
    }

    if entity_being_swapped_id != entity_being_killed_id {
        table_set(*entity_id_to_index, entity_being_swapped_id, entity_index);
    }
    table_remove(*entity_id_to_index, entity_being_killed_id);

    array_unordered_remove_by_index(*entity_array, entity_index);
}

// TODO: couldn't I actually just know which entity type this was based off of
// the id, since ids are unique across entity types?
entity_kill_by_id :: (entity_id: s32, $entity_type: Type) 
#modify { return uses_entity_with_as(cast(*Type_Info) entity_type); }
{
    entity_id_to_index := entity_get_id_to_index(entity_type);
    
    found, entity_index := table_find(*entity_id_to_index, entity_id);
    assert(found);
    entity_kill_by_index(entity_index, entity_type);
}

entity_get_array :: ($entity_type: Type) -> [..] entity_type 
#modify { return uses_entity_with_as(cast(*Type_Info) entity_type); }
{
    #if entity_type == {
        case Dwarf;       return dwarves;
        case Goblin;      return goblins;
        case Outpost;     return outposts;
        case Shaman;      return shamans;
        case SpiderQueen; return spider_queens;
        case Spider;      return spiders;
        case; #assert false, "Missing entity type, got %", entity_type;
    }
}

entity_get_id_to_index :: ($entity_type: Type) -> Table(s32, s64)
#modify { return uses_entity_with_as(cast(*Type_Info) entity_type); }
{
    entity_kind := entity_get_kind_from_type(entity_type);
    if #complete entity_kind == {
        case .Dwarf;       return dwarf_id_to_index;
        case .Goblin;      return goblin_id_to_index;
        case .Outpost;     return outpost_id_to_index;
        case .Shaman;      return shaman_id_to_index;
        case .SpiderQueen; return spider_queen_id_to_index;
        case .Spider;      return spider_id_to_index;
    }
}

entity_get_tile_id_to_entity :: ($entity_type: Type) -> *$R
#modify
{
    // First, make sure we're dealing with an Entity.
    if !uses_entity_with_as(cast(*Type_Info) entity_type) return false;

    // Next, we need to construct and set the return type, namely:
    //     Table(Key_Type = s32, Value_Type = *entity_type)
    // However, if we just construct a return type R as that, we get:
    //     Mismatching levels of indirection. Type wanted: Type; type given: *Type
    // because Table takes a Type for its Value_Type, not a pointer to a Type.
    //
    // So, we need to create a Type that is literally a pointer to a type.
    // However, if we try that:
    //     PointerType: Type = *entity_type;
    // we get the same issue:
    //     Mismatching levels of indirection. Type wanted: Type; type given: *Type
    // Because, in Jai a pointer to a Type isn't a Type!
    //
    // What to do? We _can_ type things as pointers to types, like in a struct or
    // a function. Let's try that:
    //     container_struct :: struct ($T: Type) { _: *T; } (T = entity_type);
    // we get the error:
    //     Cannot call a procedure that requires an auto-bake with a polymorph variable from a #modify directive,
    //     since that variable is not constant at compile-time during the polymorph. (It does become constant
    //     after the polymorph is done, which is how you usually think about it, but during the #modify, it is a
    //     mutable variable!).
    //     The declaration of argument 1 requires a value bake (it is declared with a $ before the identifier), but
    //     this expression is not a bakeable literal (its type is Type).
    // "that variable is not constant at compile-time during the polymorph". I believe this is what they mean by
    // "[polymorph variables in the type slot and parameter auto-bakes] need to all be solved in one step". They
    // simply aren't in a #modify directive.
    //
    // So, we need a way to _make_ that polymorph variable in the type slot constant at compile-time in this #modify.
    // We can do that with #dynamic_specialize. It can be applied to a polymorphic struct, which
    // tells the compiler "hey, treat my arguments as compile-time constants" (I think?). It returns a Type.
    // We can then get the type of its _ member with get_type, and finally construct the return type of the
    // function with that pointer type.

    // Create a throwaway struct, whose only member will be typed as a pointer to T.
    throwaway_struct_type: Type = #dynamic_specialize struct ($T: Type) { _: *T; } (T = entity_type);
    // Get its type info so we can inspect its members.
    info: *Type_Info_Struct = xx throwaway_struct_type;
    // Get the Type of its _ member, which is our desired *T.
    entity_type_ptr: Type = get_type(info.members[0].type);
    // Create the return Type using that *T, forcibly baking it with #dynamic_specialize
    R = #dynamic_specialize Table(Key_Type = s32, Value_Type = entity_type_ptr);
    return true;
}
{
    #if entity_type == {
        case Dwarf;       return *tile_id_to_dwarf;
        case Goblin;      return *tile_ids_to_goblins;
        case Outpost;     return *tile_ids_to_outposts;
        case Shaman;      return *tile_ids_to_shamans;
        case SpiderQueen; return *tile_ids_to_spider_queens;
        case Spider;      return *tile_ids_to_spiders;
        case; #assert false, "Missing entity type, got %", entity_type;
    }
}
