////// The Following Functions are extra function you might like. /// ///

/// @function wave
/// @description Returns a value that oscillates between two bounds over a specified duration.
/// @param {real} from The minimum value.
/// @param {real} to The maximum value.
/// @param {real} duration The oscillation duration in seconds.
/// @param {real} offset The phase offset.
/// @param {real} [time=global.CurrentTime] The current time in milliseconds.
/// @returns {real}
function wave(from, to, duration, offset, time = current_time) {
	var amplitude = (to - from) / 2;

	return from + amplitude + sin((((time * 0.001) + duration * offset) / duration) * 2 * pi) * amplitude;
}

/// @function wrap
/// @description Wraps a value within an inclusive range.
/// @param {real} value The value to wrap.
/// @param {real} min_value The minimum bound.
/// @param {real} max_value The maximum bound.
/// @returns {real}
function wrap(value, min_value, max_value) {
	var lower_bound = min(min_value, max_value);
	var upper_bound = max(min_value, max_value);
	var range = upper_bound - lower_bound + 1;

	return (((value - lower_bound) % range) + range) % range + lower_bound;
}

/// @function sprite_animation_end
/// @description Returns whether a sprite animation has reached its end.
/// @param {real} [ind=sprite_index] The sprite index.
/// @param {real} [img=image_index] The current image index.
/// @param {real} [i_end=sprite_get_number(ind)] The animation end index.
/// @param {real} [i_spd=image_speed] The image playback speed.
/// @returns {bool}
function sprite_animation_end(ind = sprite_index, img = image_index, i_end = sprite_get_number(ind), i_spd = image_speed) {
	return (img + i_spd * sprite_get_speed(ind) / (sprite_get_speed_type(ind) == spritespeed_framespergameframe ? 1 : game_get_speed(gamespeed_fps)) >= i_end);
}


/// @function floor_ext
/// @description Floors a value to a specified precision.
/// @param {real} val The value to floor.
/// @param {real} amt The precision multiplier.
/// @returns {real}
function floor_ext(val, amt) {
	return floor(val * amt) / amt;
}

/// @function ceil_ext
/// @description Ceils a value to a specified precision.
/// @param {real} val The value to ceil.
/// @param {real} amt The precision multiplier.
/// @returns {real}
function ceil_ext(val, amt) {
	return ceil(val * amt) / amt;
}

/// @function round_ext
/// @description Rounds a value to a specified precision.
/// @param {real} val The value to round.
/// @param {real} amt The precision multiplier.
/// @returns {real}
function round_ext(val, amt) {
	return round(val * amt) / amt;
}

/// @function lerp_snap
/// @description Lerps toward a target or snaps when within a threshold.
/// @param {real} val1 The starting value.
/// @param {real} val2 The target value.
/// @param {real} amount The interpolation amount.
/// @param {real} [threshold=2] The snapping threshold.
/// @returns {real}
function lerp_snap(val1, val2, amount, threshold = 2) {
	var result = lerp(val1, val2, amount);
	return abs(val2 - val1) < threshold ? val2 : result;
}
