move = (keyboard_check(vk_right) - keyboard_check(vk_left));
if (move == image_xscale) {
	movespeed = approach(movespeed, 10, 1);
} else {
	movespeed = approach(movespeed, 0, 1);
	if (move == -image_xscale) {
		movespeed = approach(movespeed, 0, 1);
		if (movespeed <= 0) {
			image_xscale = move;
		}
	}
}
hsp = image_xscale * movespeed;
if (keyboard_check_pressed(ord("Z"))) { 
	vsp = -10;
}
scr_conveyorBeltKinematics();