// draw_hud will draw things on the hud.
user_event(11);

var scrap_x = temp_x + 24;
var scrap_y = temp_y + 6;
draw_set_color(c_black);
draw_rectangle(scrap_x - 1, scrap_y - 1, scrap_x + 34, scrap_y + 8, false);

for (var scrap_i = 0; scrap_i < 3; scrap_i++) {
	draw_set_color(scrap_i < expies_scrap ? make_color_rgb(220, 166, 72) : make_color_rgb(70, 70, 70));
	draw_rectangle(scrap_x + scrap_i * 11, scrap_y, scrap_x + scrap_i * 11 + 8, scrap_y + 6, false);
}

if (expies_adrenaline_timer > 0) {
	draw_set_color(make_color_rgb(220, 64, 48));
	draw_text(scrap_x + 38, scrap_y - 1, "CRIT");
}

draw_set_color(c_white);