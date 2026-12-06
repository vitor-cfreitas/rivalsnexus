


var atk = AT_FSTRONG;
var num = 1;

set_attack_value(atk, AG_SPRITE, sprite_get("fstrong"));
set_attack_value(atk, AG_HURTBOX_SPRITE, sprite_get("fstrong_hurt"));
set_attack_value(atk, AG_STRONG_CHARGE_WINDOW, 2);

//startup
set_window_value(atk, num, AG_WINDOW_LENGTH, 16);
set_window_value(atk, num, AG_WINDOW_ANIM_FRAMES, 1);
set_window_value(atk, num, AG_WINDOW_SFX, asset_get(""));
set_window_value(atk, num, AG_WINDOW_HAS_SFX, 1);
set_window_value(atk, num, AG_WINDOW_SFX_FRAME, 0);

//blip
num++;
set_window_value(atk, num, AG_WINDOW_LENGTH, 1);
set_window_value(atk, num, AG_WINDOW_ANIM_FRAMES, 1);
set_window_value(atk, num, AG_WINDOW_ANIM_FRAME_START, 1);

//active
num++;
set_window_value(atk, num, AG_WINDOW_LENGTH, 10);
set_window_value(atk, num, AG_WINDOW_ANIM_FRAMES, 1);
set_window_value(atk, num, AG_WINDOW_ANIM_FRAME_START, 1);

//end
num++;
set_window_value(atk, num, AG_WINDOW_LENGTH, 10);
set_window_value(atk, num, AG_WINDOW_ANIM_FRAMES, 1);
set_window_value(atk, num, AG_WINDOW_ANIM_FRAME_START, 2);
set_window_value(atk, num, AG_WINDOW_HAS_WHIFFLAG, 1);

set_attack_value(atk, AG_NUM_WINDOWS, num);




// Loop to generate the 4 linking hits (Frames 1, 3, 5, 7 of Window 3)
for (var i = 1; i <= 2; i++) {
    set_hitbox_value(atk, i, HG_HITBOX_TYPE, 1);
    set_hitbox_value(atk, i, HG_PRIORITY, 7);
    set_hitbox_value(atk, i, HG_WINDOW, 3);
    set_hitbox_value(atk, i, HG_WINDOW_CREATION_FRAME, (i - 1) * 2);
    set_hitbox_value(atk, i, HG_LIFETIME, 2);
    set_hitbox_value(atk, i, HG_HITBOX_X, 90); // Disjointed forward offset
    set_hitbox_value(atk, i, HG_HITBOX_Y, -30);
    set_hitbox_value(atk, i, HG_WIDTH, 90);
    set_hitbox_value(atk, i, HG_HEIGHT, 90);
    set_hitbox_value(atk, i, HG_DAMAGE, 1);
    set_hitbox_value(atk, i, HG_ANGLE, 150);
    set_hitbox_value(atk, i, HG_ANGLE_FLIPPER, 0);
    set_hitbox_value(atk, i, HG_BASE_KNOCKBACK, 8);
    set_hitbox_value(atk, i, HG_KNOCKBACK_SCALING, 0);
    set_hitbox_value(atk, i, HG_BASE_HITPAUSE, 3);
    set_hitbox_value(atk, i, HG_HITBOX_GROUP, i); // Unique group per hit
    set_hitbox_value(atk, i, HG_VISUAL_EFFECT, 22);
    set_hitbox_value(atk, i, HG_HIT_SFX, asset_get(i == 1 ? "sfx_absa_jab1" : "sfx_absa_jab2" ));
    
}

var i = 3; // Hit 3: Final Launcher
set_hitbox_value(atk, i, HG_HITBOX_TYPE, 1);
set_hitbox_value(atk, i, HG_PRIORITY, 7);
set_hitbox_value(atk, i, HG_WINDOW, 3);
set_hitbox_value(atk, i, HG_WINDOW_CREATION_FRAME, 9);
set_hitbox_value(atk, i, HG_LIFETIME, 2);
set_hitbox_value(atk, i, HG_HITBOX_X, 60);
set_hitbox_value(atk, i, HG_HITBOX_Y, -30);
set_hitbox_value(atk, i, HG_WIDTH, 90); // Slightly larger final burst
set_hitbox_value(atk, i, HG_HEIGHT, 90);
set_hitbox_value(atk, i, HG_SHAPE, 0);
set_hitbox_value(atk, i, HG_DAMAGE, 11);
set_hitbox_value(atk, i, HG_ANGLE, 361);
set_hitbox_value(atk, i, HG_BASE_KNOCKBACK, 7);
set_hitbox_value(atk, i, HG_KNOCKBACK_SCALING, 1.05);
set_hitbox_value(atk, i, HG_BASE_HITPAUSE, 10);
set_hitbox_value(atk, i, HG_HITBOX_GROUP, 5);
set_hitbox_value(atk, i, HG_HIT_SFX, asset_get("sfx_absa_kickhit"));

set_num_hitboxes(atk, 3);