


var atk = AT_USTRONG;
var num = 1;

set_attack_value(atk, AG_SPRITE, sprite_get("ustrong"));
set_attack_value(atk, AG_HURTBOX_SPRITE, sprite_get("ustrong_hurt"));
set_attack_value(atk, AG_STRONG_CHARGE_WINDOW, 2);

//startup
set_window_value(atk, num, AG_WINDOW_LENGTH, 15);
set_window_value(atk, num, AG_WINDOW_ANIM_FRAMES, 1);
set_window_value(atk, num, AG_WINDOW_SFX, asset_get("sfx_absa_cloud_crackle"));
set_window_value(atk, num, AG_WINDOW_HAS_SFX, 1);
set_window_value(atk, num, AG_WINDOW_SFX_FRAME, 0);

//charge
num++;
set_window_value(atk, num, AG_WINDOW_LENGTH, 1);
set_window_value(atk, num, AG_WINDOW_ANIM_FRAMES, 1);
set_window_value(atk, num, AG_WINDOW_ANIM_FRAME_START, 1);

//active
num++;
set_window_value(atk, num, AG_WINDOW_LENGTH, 15);
set_window_value(atk, num, AG_WINDOW_ANIM_FRAMES, 1);
set_window_value(atk, num, AG_WINDOW_ANIM_FRAME_START, 1);

//end
num++;
set_window_value(atk, num, AG_WINDOW_LENGTH, 20);
set_window_value(atk, num, AG_WINDOW_ANIM_FRAMES, 1);
set_window_value(atk, num, AG_WINDOW_ANIM_FRAME_START, 2);
set_window_value(atk, num, AG_WINDOW_HAS_WHIFFLAG, 1);

set_attack_value(atk, AG_NUM_WINDOWS, num);




var i = 1; // Hold in Mid Top
set_hitbox_value(atk, i, HG_HITBOX_TYPE, 1);
set_hitbox_value(atk, i, HG_PRIORITY, 7);
set_hitbox_value(atk, i, HG_WINDOW, 3);
set_hitbox_value(atk, i, HG_WINDOW_CREATION_FRAME, 1);
set_hitbox_value(atk, i, HG_LIFETIME, 3);
set_hitbox_value(atk, i, HG_HITBOX_X, 0); // Disjointed forward offset
set_hitbox_value(atk, i, HG_HITBOX_Y, -90);
set_hitbox_value(atk, i, HG_WIDTH, 45);
set_hitbox_value(atk, i, HG_HEIGHT, 45);
set_hitbox_value(atk, i, HG_DAMAGE, 1);
set_hitbox_value(atk, i, HG_ANGLE, 270);
set_hitbox_value(atk, i, HG_ANGLE_FLIPPER, 0);
set_hitbox_value(atk, i, HG_BASE_KNOCKBACK, 1);
set_hitbox_value(atk, i, HG_KNOCKBACK_SCALING, 0);
set_hitbox_value(atk, i, HG_BASE_HITPAUSE, 10);
set_hitbox_value(atk, i, HG_HITBOX_GROUP, 1); 
set_hitbox_value(atk, i, HG_HIT_SFX, asset_get("sfx_absa_kickhit")); 


i++; // Pull in Left Bottom
set_hitbox_value(atk, i, HG_HITBOX_TYPE, 1);
set_hitbox_value(atk, i, HG_PRIORITY, 7);
set_hitbox_value(atk, i, HG_WINDOW, 3);
set_hitbox_value(atk, i, HG_WINDOW_CREATION_FRAME, 1);
set_hitbox_value(atk, i, HG_LIFETIME, 3);
set_hitbox_value(atk, i, HG_HITBOX_X, -30); 
set_hitbox_value(atk, i, HG_HITBOX_Y, -15);
set_hitbox_value(atk, i, HG_WIDTH, 60);
set_hitbox_value(atk, i, HG_HEIGHT, 60);
set_hitbox_value(atk, i, HG_DAMAGE, 1);
set_hitbox_value(atk, i, HG_ANGLE, 60);
set_hitbox_value(atk, i, HG_ANGLE_FLIPPER, 0);
set_hitbox_value(atk, i, HG_BASE_KNOCKBACK, 8);
set_hitbox_value(atk, i, HG_KNOCKBACK_SCALING, 0);
set_hitbox_value(atk, i, HG_BASE_HITPAUSE, 5);
set_hitbox_value(atk, i, HG_HITBOX_GROUP, 1); 
set_hitbox_value(atk, i, HG_HIT_SFX, asset_get("sfx_absa_kickhit")); 

i++; // Pull in Right Bottom
set_hitbox_value(atk, i, HG_HITBOX_TYPE, 1);
set_hitbox_value(atk, i, HG_PRIORITY, 7);
set_hitbox_value(atk, i, HG_WINDOW, 3);
set_hitbox_value(atk, i, HG_WINDOW_CREATION_FRAME, 1);
set_hitbox_value(atk, i, HG_LIFETIME, 3);
set_hitbox_value(atk, i, HG_HITBOX_X, 30); 
set_hitbox_value(atk, i, HG_HITBOX_Y, -15);
set_hitbox_value(atk, i, HG_WIDTH, 60);
set_hitbox_value(atk, i, HG_HEIGHT, 60);
set_hitbox_value(atk, i, HG_DAMAGE, 1);
set_hitbox_value(atk, i, HG_ANGLE, 120);
set_hitbox_value(atk, i, HG_ANGLE_FLIPPER, 0);
set_hitbox_value(atk, i, HG_BASE_KNOCKBACK, 8);
set_hitbox_value(atk, i, HG_KNOCKBACK_SCALING, 0);
set_hitbox_value(atk, i, HG_BASE_HITPAUSE, 5);
set_hitbox_value(atk, i, HG_HITBOX_GROUP, 1);
set_hitbox_value(atk, i, HG_HIT_SFX, asset_get("sfx_absa_kickhit"));     

i++; // Burst out
set_hitbox_value(atk, i, HG_HITBOX_TYPE, 1);
set_hitbox_value(atk, i, HG_PRIORITY, 7);
set_hitbox_value(atk, i, HG_WINDOW, 3);
set_hitbox_value(atk, i, HG_WINDOW_CREATION_FRAME, 5);
set_hitbox_value(atk, i, HG_LIFETIME, 10);
set_hitbox_value(atk, i, HG_HITBOX_X, 0);
set_hitbox_value(atk, i, HG_HITBOX_Y, -75);
set_hitbox_value(atk, i, HG_WIDTH, 60); // Slightly larger final burst
set_hitbox_value(atk, i, HG_HEIGHT, 60);
set_hitbox_value(atk, i, HG_SHAPE, 0);
set_hitbox_value(atk, i, HG_DAMAGE, 11);
set_hitbox_value(atk, i, HG_ANGLE, 90);
set_hitbox_value(atk, i, HG_BASE_KNOCKBACK, 9);
set_hitbox_value(atk, i, HG_KNOCKBACK_SCALING, 1.05);
set_hitbox_value(atk, i, HG_BASE_HITPAUSE, 10);
set_hitbox_value(atk, i, HG_EFFECT, 11);
set_hitbox_value(atk, i, HG_HITBOX_GROUP, 5);

set_num_hitboxes(atk, i);