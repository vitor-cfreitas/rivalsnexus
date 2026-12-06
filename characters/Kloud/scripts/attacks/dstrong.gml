var atk = AT_DSTRONG;
var num = 1;

set_attack_value(atk, AG_SPRITE, sprite_get("dstrong"));
set_attack_value(atk, AG_HURTBOX_SPRITE, sprite_get("dstrong_hurt"));
set_attack_value(atk, AG_STRONG_CHARGE_WINDOW, 1);

//startup
set_window_value(atk, num, AG_WINDOW_LENGTH, 8);
set_window_value(atk, num, AG_WINDOW_ANIM_FRAMES, 1);
set_window_value(atk, num, AG_WINDOW_SFX, asset_get("sfx_absa_cloud_crackle"));
set_window_value(atk, num, AG_WINDOW_HAS_SFX, 1);
set_window_value(atk, num, AG_WINDOW_SFX_FRAME, 0);

//active
num++;
set_window_value(atk, num, AG_WINDOW_LENGTH, 16);
set_window_value(atk, num, AG_WINDOW_ANIM_FRAMES, 1);
set_window_value(atk, num, AG_WINDOW_ANIM_FRAME_START, 1);
set_window_value(atk, num, AG_WINDOW_SFX, asset_get("sfx_absa_uair"));
set_window_value(atk, num, AG_WINDOW_HAS_SFX, 1);
set_window_value(atk, num, AG_WINDOW_SFX_FRAME, 9);

//end
num++;
set_window_value(atk, num, AG_WINDOW_LENGTH, 16);
set_window_value(atk, num, AG_WINDOW_ANIM_FRAMES, 1);
set_window_value(atk, num, AG_WINDOW_ANIM_FRAME_START, 2);
set_window_value(atk, num, AG_WINDOW_HAS_WHIFFLAG, 1);

set_attack_value(atk, AG_NUM_WINDOWS, num);


var i = 1; // Push Left Bottom
set_hitbox_value(atk, i, HG_HITBOX_TYPE, 1);
set_hitbox_value(atk, i, HG_PRIORITY, 7);
set_hitbox_value(atk, i, HG_WINDOW, 3);
set_hitbox_value(atk, i, HG_WINDOW_CREATION_FRAME, 0);
set_hitbox_value(atk, i, HG_LIFETIME, 7);
set_hitbox_value(atk, i, HG_HITBOX_X, 45); 
set_hitbox_value(atk, i, HG_HITBOX_Y, -15);
set_hitbox_value(atk, i, HG_WIDTH, 60);
set_hitbox_value(atk, i, HG_HEIGHT, 45);
set_hitbox_value(atk, i, HG_DAMAGE, 10);
set_hitbox_value(atk, i, HG_ANGLE, 361);
set_hitbox_value(atk, i, HG_ANGLE_FLIPPER, 0);
set_hitbox_value(atk, i, HG_BASE_KNOCKBACK, 8);
set_hitbox_value(atk, i, HG_KNOCKBACK_SCALING, 1);
set_hitbox_value(atk, i, HG_BASE_HITPAUSE, 5);
set_hitbox_value(atk, i, HG_HITBOX_GROUP, 1); 

i++; // Push in Right Bottom
set_hitbox_value(atk, i, HG_HITBOX_TYPE, 1);
set_hitbox_value(atk, i, HG_PRIORITY, 7);
set_hitbox_value(atk, i, HG_WINDOW, 3);
set_hitbox_value(atk, i, HG_WINDOW_CREATION_FRAME, 0);
set_hitbox_value(atk, i, HG_LIFETIME, 7);
set_hitbox_value(atk, i, HG_HITBOX_X, -45); 
set_hitbox_value(atk, i, HG_HITBOX_Y, -15);
set_hitbox_value(atk, i, HG_WIDTH, 60);
set_hitbox_value(atk, i, HG_HEIGHT, 45);
set_hitbox_value(atk, i, HG_DAMAGE, 10);
set_hitbox_value(atk, i, HG_ANGLE, 361);
set_hitbox_value(atk, i, HG_ANGLE_FLIPPER, 5);
set_hitbox_value(atk, i, HG_BASE_KNOCKBACK, 8);
set_hitbox_value(atk, i, HG_KNOCKBACK_SCALING, 1);
set_hitbox_value(atk, i, HG_BASE_HITPAUSE, 5);
set_hitbox_value(atk, i, HG_HITBOX_GROUP, 1); 



set_num_hitboxes(atk, i);