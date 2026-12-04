// update is a script that runs whatever code is in here every in-game frame.
user_event(14);

var expies_damage = get_player_damage(player);
if (expies_damage < 100) expies_critical_triggered = false;
if (expies_damage >= 100 && !expies_critical_triggered) {
	expies_critical_triggered = true;
	expies_adrenaline_timer = max(expies_adrenaline_timer, 240);
}

if (expies_own_acid_timer > 0 && !hitpause) {
	expies_own_acid_timer--;
	if (expies_own_acid_timer mod 60 == 0) take_damage(player, player, 1);
}

if (expies_adrenaline_timer > 0 && !hitpause) {
	expies_adrenaline_timer--;
	if (expies_adrenaline_timer mod 30 == 0) take_damage(player, player, 1);
}

with (asset_get("oPlayer")) {
	if ("expies_acid_timer" in self && expies_acid_timer > 0
	&& expies_acid_owner == other.id && !hitpause) {
		expies_acid_timer--;
		if (expies_acid_timer mod 60 == 0) take_damage(player, other.player, 1);
		if (expies_acid_timer <= 0) expies_acid_owner = noone;
	}
}
