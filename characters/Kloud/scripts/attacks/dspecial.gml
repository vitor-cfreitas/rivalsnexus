var atk = AT_DSPECIAL;

set_attack_value(atk, AG_CATEGORY, 2); // Works on ground and air
set_attack_value(atk, AG_SPRITE, sprite_get("dspecial"));
set_attack_value(atk, AG_HURTBOX_SPRITE, sprite_get("dspecial_hurt"));
set_attack_value(atk, AG_NUM_WINDOWS, 3);

var i = 1; // Startup
set_window_value(atk, i, AG_WINDOW_LENGTH, 6);
set_window_value(atk, i, AG_WINDOW_ANIM_FRAMES, 2);
set_window_value(atk, i, AG_WINDOW_TYPE, 0);

i = 2; // Checking
set_window_value(atk, i, AG_WINDOW_LENGTH, 24);
set_window_value(atk, i, AG_WINDOW_ANIM_FRAMES, 3);
set_window_value(atk, i, AG_WINDOW_ANIM_FRAME_START, 2);
set_window_value(atk, i, AG_WINDOW_TYPE, 0);

i = 3; // Whiff
set_window_value(atk, i, AG_WINDOW_LENGTH, 24);
set_window_value(atk, i, AG_WINDOW_ANIM_FRAMES, 3);
set_window_value(atk, i, AG_WINDOW_ANIM_FRAME_START, 5);
set_window_value(atk, i, AG_WINDOW_TYPE, 0);

i = 4; // Counter Strike
set_window_value(atk, i, AG_WINDOW_LENGTH, 6);
set_window_value(atk, i, AG_WINDOW_ANIM_FRAMES, 4);
set_window_value(atk, i, AG_WINDOW_ANIM_FRAME_START, 8);
set_window_value(atk, i, AG_WINDOW_TYPE, 0);
set_window_value(atk, i, AG_WINDOW_SFX, asset_get("sfx_absa_boltcloud"));
set_window_value(atk, i, AG_WINDOW_HAS_SFX, 1);
set_window_value(atk, i, AG_WINDOW_SFX_FRAME, 0);
set_window_value(atk, i, AG_WINDOW_INVINCIBILITY, 1); // Invincible during counter strike

////// COUNTER KNOCKBACK
num = 1;

set_hitbox_value(atk, num, HG_HITBOX_TYPE, 1);
set_hitbox_value(atk, num, HG_HITBOX_GROUP, 0);
set_hitbox_value(atk, num, HG_WINDOW, 4);
set_hitbox_value(atk, num, HG_LIFETIME, 6);
set_hitbox_value(atk, num, HG_WIDTH, 60);
set_hitbox_value(atk, num, HG_HEIGHT, 60);
set_hitbox_value(atk, num, HG_PRIORITY, 5);
set_hitbox_value(atk, num, HG_DAMAGE, 4);
set_hitbox_value(atk, num, HG_ANGLE, 361);
set_hitbox_value(atk, num, HG_ANGLE_FLIPPER, 6);
set_hitbox_value(atk, num, HG_BASE_KNOCKBACK, 5);
set_hitbox_value(atk, num, HG_KNOCKBACK_SCALING, .5);
set_hitbox_value(atk, num, HG_BASE_HITPAUSE, 6);
set_hitbox_value(atk, num, HG_HITPAUSE_SCALING, .5);
set_hitbox_value(atk, num, HG_HIT_SFX, asset_get("sfx_zap"));

set_num_hitboxes(atk, num);


