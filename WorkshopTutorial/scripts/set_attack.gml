// set_attack is a script that runs before an attack is ran. Essentially in-game frame 0 of any attack.
user_event(13);

expies_scrap_dropped = false;

if (attack == AT_NSPECIAL) {
	expies_nspecial_level = 0;
	set_hitbox_value(AT_NSPECIAL, 1, HG_DAMAGE, 3);
	set_hitbox_value(AT_NSPECIAL, 1, HG_WIDTH, 90);
	set_hitbox_value(AT_NSPECIAL, 1, HG_PROJECTILE_SPRITE, spr_nspecial_proj);
	set_hitbox_value(AT_NSPECIAL, 1, HG_PROJECTILE_MASK, spr_nspecial_proj);
	set_hitbox_value(AT_NSPECIAL, 1, HG_PROJECTILE_HSPEED, 18);
	set_attack_value(AT_NSPECIAL, AG_MUNO_ATTACK_NAME, "Scrap Toss");

	if (expies_scrap >= 3) {
		expies_scrap -= 3;
		expies_nspecial_level = 3;
		set_hitbox_value(AT_NSPECIAL, 1, HG_DAMAGE, 8);
		set_hitbox_value(AT_NSPECIAL, 1, HG_WIDTH, 112);
		set_hitbox_value(AT_NSPECIAL, 1, HG_PROJECTILE_SPRITE, spr_shrapnel_proj);
		set_hitbox_value(AT_NSPECIAL, 1, HG_PROJECTILE_MASK, spr_shrapnel_proj);
		set_hitbox_value(AT_NSPECIAL, 1, HG_PROJECTILE_HSPEED, 14);
		set_attack_value(AT_NSPECIAL, AG_MUNO_ATTACK_MISC, "Spends 3 Scrap to throw a heavy shrapnel bomb.");
	} else if (expies_scrap > 0) {
		expies_scrap--;
		expies_nspecial_level = 1;
		set_hitbox_value(AT_NSPECIAL, 1, HG_DAMAGE, 5);
		set_hitbox_value(AT_NSPECIAL, 1, HG_WIDTH, 80);
		set_hitbox_value(AT_NSPECIAL, 1, HG_PROJECTILE_SPRITE, spr_molotov_proj);
		set_hitbox_value(AT_NSPECIAL, 1, HG_PROJECTILE_MASK, spr_molotov_proj);
		set_hitbox_value(AT_NSPECIAL, 1, HG_PROJECTILE_HSPEED, 12);
		set_attack_value(AT_NSPECIAL, AG_MUNO_ATTACK_MISC, "Spends 1 Scrap to throw an acid flask that poisons on hit.");
	} else {
		set_attack_value(AT_NSPECIAL, AG_MUNO_ATTACK_MISC, "Throws a light scrap bolt. Collect Scrap to upgrade it.");
	}
}

if (attack == AT_DSPECIAL) expies_trap_placed = false;

if (attack == AT_FSTRONG) {
	set_window_value(AT_FSTRONG, 1, AG_WINDOW_LENGTH, expies_adrenaline_timer > 0 ? 5 : 6);
	set_hitbox_value(AT_FSTRONG, 1, HG_KNOCKBACK_SCALING, expies_adrenaline_timer > 0 ? 1.21 : 1.1);
} else if (attack == AT_USTRONG) {
	set_window_value(AT_USTRONG, 1, AG_WINDOW_LENGTH, expies_adrenaline_timer > 0 ? 3 : 4);
	set_hitbox_value(AT_USTRONG, 1, HG_KNOCKBACK_SCALING, expies_adrenaline_timer > 0 ? 1.32 : 1.2);
} else if (attack == AT_DSTRONG) {
	set_window_value(AT_DSTRONG, 1, AG_WINDOW_LENGTH, expies_adrenaline_timer > 0 ? 7 : 8);
	set_hitbox_value(AT_DSTRONG, 1, HG_KNOCKBACK_SCALING, expies_adrenaline_timer > 0 ? 1.43 : 1.3);
}