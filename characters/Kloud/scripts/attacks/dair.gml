var atk = AT_DAIR;
var num = 1;


set_attack_value(atk, AG_SPRITE, sprite_get("dair"));
set_attack_value(atk, AG_HURTBOX_SPRITE, sprite_get("dair_hurt"));
set_attack_value(atk, AG_HAS_LANDING_LAG, 1);
set_attack_value(atk, AG_LANDING_LAG, 6);
set_attack_value(atk, AG_CATEGORY, 1);

//startup
set_window_value(atk, num, AG_WINDOW_LENGTH, 15);
set_window_value(atk, num, AG_WINDOW_ANIM_FRAMES, 1);
set_window_value(atk, num, AG_WINDOW_SFX, asset_get("sfx_troupple_swipe"));
set_window_value(atk, num, AG_WINDOW_HAS_SFX, 1);
set_window_value(atk, num, AG_WINDOW_SFX_FRAME, 0);

//active
num++;
set_window_value(atk, num, AG_WINDOW_LENGTH, 4);
set_window_value(atk, num, AG_WINDOW_ANIM_FRAMES, 1);
set_window_value(atk, num, AG_WINDOW_ANIM_FRAME_START, 1);

//end
num++;
set_window_value(atk, num, AG_WINDOW_LENGTH, 9);
set_window_value(atk, num, AG_WINDOW_ANIM_FRAMES, 1);
set_window_value(atk, num, AG_WINDOW_ANIM_FRAME_START, 2);
set_window_value(atk, num, AG_WINDOW_HAS_WHIFFLAG, 1);

set_attack_value(atk, AG_NUM_WINDOWS, num);

var i = 1;
set_hitbox_value(atk, i, HG_HITBOX_TYPE, 1);
set_hitbox_value(atk, i, HG_HITBOX_GROUP, 1);
set_hitbox_value(atk, i, HG_WINDOW, 2);
set_hitbox_value(atk, i, HG_WINDOW_CREATION_FRAME, 0);
set_hitbox_value(atk, i, HG_LIFETIME, 4);
set_hitbox_value(atk, i, HG_HITBOX_X, 0);
set_hitbox_value(atk, i, HG_HITBOX_Y, 30);
set_hitbox_value(atk, i, HG_WIDTH, 40);
set_hitbox_value(atk, i, HG_HEIGHT, 40);
set_hitbox_value(atk, i, HG_PRIORITY, 5);
set_hitbox_value(atk, i, HG_DAMAGE, 8);
set_hitbox_value(atk, i, HG_ANGLE, 270);
set_hitbox_value(atk, i, HG_BASE_KNOCKBACK, 6);
set_hitbox_value(atk, i, HG_KNOCKBACK_SCALING, .5);
set_hitbox_value(atk, i, HG_BASE_HITPAUSE, 5);
set_hitbox_value(atk, i, HG_HITPAUSE_SCALING, .5);
set_hitbox_value(atk, i, HG_HIT_SFX, asset_get("sfx_absa_kickhit"));


set_num_hitboxes(atk, 1);