if (!instance_exists(expies_owner)) {
	instance_destroy();
	exit;
}

expies_trap_lifetime--;
image_index = (image_index + 0.1) mod 2;

if (expies_trap_level == 1 && !expies_trap_owner_touched) {
	with (asset_get("oPlayer")) {
		if (id == other.expies_owner && point_distance(x, y, other.x, other.y) < 22) {
			expies_own_acid_timer = max(expies_own_acid_timer, 180);
			expies_adrenaline_timer = max(expies_adrenaline_timer, 240);
			other.expies_trap_owner_touched = true;
		}
	}
}

if (!expies_trap_triggered && !expies_trap_break_requested) {
	with (expies_owner) {
		if ((attack == AT_FSTRONG || attack == AT_USTRONG || attack == AT_DSTRONG)
		&& window == 1 && point_distance(x, y, other.x, other.y) < 36) {
			other.expies_trap_break_requested = true;
		}
	}
}

if (expies_trap_break_requested) {
	var dropped_scrap = instance_create(x, y - 10, "obj_article1");
	dropped_scrap.expies_scrap_owner = expies_owner;
	dropped_scrap.player_id = expies_owner;
	destroy = true;
}

if (!destroy && !expies_trap_triggered) {
	with (asset_get("oPlayer")) {
		if (id != other.expies_owner && state != PS_RESPAWN
		&& abs(x - other.x) < 20 && abs(y - other.y) < 38) {
			other.expies_trap_triggered = true;
		}
	}
}

if (expies_trap_triggered) {
	with (expies_owner) {
		expies_active_trap_level = other.expies_trap_level;
		set_hitbox_value(AT_DSPECIAL, 1, HG_DAMAGE, expies_active_trap_level == 3 ? 9 : expies_active_trap_level == 1 ? 4 : 6);
		set_hitbox_value(AT_DSPECIAL, 1, HG_BASE_KNOCKBACK, expies_active_trap_level == 3 ? 8 : 6);
		set_hitbox_value(AT_DSPECIAL, 1, HG_KNOCKBACK_SCALING, expies_active_trap_level == 3 ? 0.8 : 0.55);
		create_article_hitbox(AT_DSPECIAL, 1, round(other.x), round(other.y - 16));
		expies_active_trap_level = 0;
		set_hitbox_value(AT_DSPECIAL, 1, HG_DAMAGE, 6);
		set_hitbox_value(AT_DSPECIAL, 1, HG_BASE_KNOCKBACK, 6);
		set_hitbox_value(AT_DSPECIAL, 1, HG_KNOCKBACK_SCALING, 0.55);
	}
	destroy = true;
}

if (expies_trap_lifetime <= 0) destroy = true;

if (destroy) {
	if (instance_exists(expies_owner)) {
		with (expies_owner) {
			if (expies_trap_id == other.id) expies_trap_id = noone;
		}
	}
	instance_destroy();
}
