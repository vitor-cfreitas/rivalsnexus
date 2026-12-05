var atk = AT_USPECIAL;

//////// ATTACK SETUP

set_attack_value(atk, AG_CATEGORY, 2);
set_attack_value(atk, AG_SPRITE, sprite_get("uspecial"));
set_attack_value(atk, AG_HURTBOX_SPRITE, sprite_get("uspecial_hurt"));


//////// WINDOWS

var i = 1;//Startup
set_window_value(atk, i, AG_WINDOW_LENGTH, 12);
set_window_value(atk, i, AG_WINDOW_ANIM_FRAMES, 1);
set_window_value(atk, i, AG_WINDOW_SFX, asset_get(""));
set_window_value(atk, i, AG_WINDOW_HAS_SFX, 1);
set_window_value(atk, i, AG_WINDOW_SFX_FRAME, 0);
set_window_value(atk, i, AG_WINDOW_TYPE, 0);

i++; //Charger
set_window_value(atk, i, AG_WINDOW_LENGTH, 1);
set_window_value(atk, i, AG_WINDOW_ANIM_FRAMES, 1);
set_window_value(atk, i, AG_WINDOW_SFX, asset_get(""));
set_window_value(atk, i, AG_WINDOW_HAS_SFX, 1);
set_window_value(atk, i, AG_WINDOW_SFX_FRAME, 0);
set_window_value(atk, i, AG_WINDOW_TYPE, 9);

i++; //Active
set_window_value(atk, i, AG_WINDOW_LENGTH, 2);
set_window_value(atk, i, AG_WINDOW_ANIM_FRAMES, 1);
set_window_value(atk, i, AG_WINDOW_HAS_SFX, 1);
set_window_value(atk, i, AG_WINDOW_SFX, asset_get("sfx_forsburn_combust"));
set_window_value(atk, i, AG_WINDOW_SFX_FRAME, 1);
set_window_value(atk, i, AG_WINDOW_TYPE, 0);

i++; //End
set_window_value(atk, i, AG_WINDOW_LENGTH, 1);
set_window_value(atk, i, AG_WINDOW_ANIM_FRAMES, 1);
set_window_value(atk, i, AG_WINDOW_SFX, asset_get(""));
set_window_value(atk, i, AG_WINDOW_HAS_SFX, 1);
set_window_value(atk, i, AG_WINDOW_SFX_FRAME, 0);
set_window_value(atk, i, AG_WINDOW_TYPE, 0);

//////// HITBOXES

//////// EFFECTS

set_attack_value(atk, AG_NUM_WINDOWS, i);
