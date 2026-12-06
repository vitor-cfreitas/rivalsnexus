var atk = AT_UAIR;
var num = 1;


set_attack_value(atk, AG_SPRITE, sprite_get("uair"));
set_attack_value(atk, AG_HURTBOX_SPRITE, sprite_get("uair_hurt"));
set_attack_value(atk, AG_HAS_LANDING_LAG, 1);
set_attack_value(atk, AG_LANDING_LAG, 7);
set_attack_value(atk, AG_CATEGORY, 1);

//startup
set_window_value(atk, num, AG_WINDOW_LENGTH, 10);
set_window_value(atk, num, AG_WINDOW_ANIM_FRAMES, 1);
set_window_value(atk, num, AG_WINDOW_SFX, asset_get("sfx_troupple_swipe"));
set_window_value(atk, num, AG_WINDOW_HAS_SFX, 1);
set_window_value(atk, num, AG_WINDOW_SFX_FRAME, 0);

//active
num++;
set_window_value(atk, num, AG_WINDOW_LENGTH, 6);
set_window_value(atk, num, AG_WINDOW_ANIM_FRAMES, 1);
set_window_value(atk, num, AG_WINDOW_ANIM_FRAME_START, 1);

//end
num++;
set_window_value(atk, num, AG_WINDOW_LENGTH, 12);
set_window_value(atk, num, AG_WINDOW_ANIM_FRAMES, 1);
set_window_value(atk, num, AG_WINDOW_ANIM_FRAME_START, 2);
set_window_value(atk, num, AG_WINDOW_HAS_WHIFFLAG, 1);

set_attack_value(atk, AG_NUM_WINDOWS, num);

var i = 1;
set_hitbox_value(atk, i, HG_HITBOX_TYPE, 2);
set_hitbox_value(atk, i, HG_PROJECTILE_SPRITE, sprite_get(""));
set_hitbox_value(atk, i, HG_PROJECTILE_MASK, -1);
set_hitbox_value(atk, i, HG_PROJECTILE_HSPEED, 0);
set_hitbox_value(atk, i, HG_PROJECTILE_VSPEED, -6);
set_hitbox_value(atk, i, HG_PROJECTILE_GRAVITY, 0);
set_hitbox_value(atk, i, HG_PROJECTILE_ENEMY_BEHAVIOR, 1);
set_hitbox_value(atk, i, HG_PROJECTILE_GROUND_BEHAVIOR, 0);
set_hitbox_value(atk, i, HG_PROJECTILE_WALL_BEHAVIOR, 0);
set_hitbox_value(atk, i, HG_PROJECTILE_AIR_FRICTION, 0);
set_hitbox_value(atk, i, HG_PROJECTILE_GROUND_FRICTION, 0);
set_hitbox_value(atk, i, HG_WINDOW, 2);
set_hitbox_value(atk, i, HG_WINDOW_CREATION_FRAME, 0);
set_hitbox_value(atk, i, HG_LIFETIME, 36);
set_hitbox_value(atk, i, HG_HITBOX_X, 0);
set_hitbox_value(atk, i, HG_HITBOX_Y, -60);
set_hitbox_value(atk, i, HG_WIDTH, 40);
set_hitbox_value(atk, i, HG_HEIGHT, 30);
set_hitbox_value(atk, i, HG_PRIORITY, 5);
set_hitbox_value(atk, i, HG_DAMAGE, 1);
set_hitbox_value(atk, i, HG_ANGLE, 90);
set_hitbox_value(atk, i, HG_BASE_KNOCKBACK, 3);
set_hitbox_value(atk, i, HG_KNOCKBACK_SCALING, 0);
set_hitbox_value(atk, i, HG_BASE_HITPAUSE, 0);
set_hitbox_value(atk, i, HG_HITPAUSE_SCALING, 0);
set_hitbox_value(atk, i, HG_HIT_LOCKOUT, 0);
set_hitbox_value(atk, i, HG_HIT_SFX, asset_get("sfx_absa_cloud_crackle"));


set_num_hitboxes(atk, 1);