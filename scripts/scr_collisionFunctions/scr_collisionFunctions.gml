#macro groundCheck (place_meeting_collision(x, y + vsp))

/// @desc Check if a flag is set
/// @param flags The combined flags
/// @param flagToCheck The flag to check
function isCollisionFlagSet(flags, flagToCheck) {
    return (flags & flagToCheck) == flagToCheck;
}

/// @desc Check if a collision has a special Collision Condition.
/// @param col_object The object to check.
function collision_canCollide(col_object) {
    if (!variable_instance_exists(col_object, "canCollide")) {
        return true;
    }

    return col_object.canCollide(col_object, id);
}

/// @desc Returns true if object collision collides with a given triangle
/// @param  {real} sx The x position to check for.
/// @param  {real} sy The y position to check for.
/// @param  {real} x1 x-coordinate of 1st point of triangle.
/// @param  {real} y1 y-coordinate of 1st point of triangle.
/// @param  {real} x2 x-coordinate of 2nd point of triangle.
/// @param  {real} y2 y-coordinate of 2nd point of triangle.
/// @param  {real} x3 x-coordinate of 3rd point of triangle.
/// @param  {real} y3 y-coordinate of 3rd point of triangle.
/// @returns {bool}

function triangle_meeting(sx, sy, x1, y1, x2, y2, x3, y3) {
	var old_x = x;
	var old_y = y;
	x = sx;
	y = sy;
	
	var result = (rectangle_in_triangle(bbox_left, bbox_top, bbox_right, bbox_bottom, x1, y1, x2, y2, x3, y3) > 0);
	x = old_x;
	y = old_y;	
	
	return result;
}

/// @function bbox_in_rectangle()
/// @description This function will check if an object's bounding box is in a rectangle's bounds.
function bbox_in_rectangle(obj, dx1, dy1, dx2, dy2) {	
	if (!instance_exists(obj)) {
		return false;
	}
	return rectangle_in_rectangle(obj.bbox_left, obj.bbox_top, obj.bbox_right, obj.bbox_bottom, dx1, dy1, dx2, dy2);
}

/// @desc Checks for Conveyor below object. Returns Conveyor hsp.
/// @returns {real} Conveyor hsp value.
function conveyorBelt_hsp() {
	if (place_meeting(x, y + 2, obj_conveyorBelt) && vsp >= 0 && grounded) {
		var rail_inst = instance_place(x, y + 2, obj_conveyorBelt);
		return (rail_inst.movespeed * sign(rail_inst.targetDirection));
	}
	return 0;
}

/// @desc Checks for Conveyor below object. Does the moving.
function scr_conveyorBeltKinematics() {
	useConveyorFlag = true;
	// Conveyor Belts
	var conveyor_hsp = conveyorBelt_hsp();
	if (abs(conveyor_hsp) > 0) {
		conveyorHsp = conveyor_hsp;
	} else if (abs(conveyor_hsp) <= 0) {
		conveyorHsp = approach(conveyorHsp, 0, grounded ? 0.75 : 0.5);
	}		
}

/// @function absfloor
/// @description Floors a value toward zero.
/// @param {real} val The value to floor.
/// @returns {real}
function absfloor(val) {
	return val > 0 ? floor(val) : ceil(val);
}

/// @function approach
/// @description Approaches the target value by a specified amount.
/// @param {real} value The current value.
/// @param {real} target The target value.
/// @param {real} amount The maximum amount to change.
/// @returns {real}
function approach(value, target, amount) {
	return value + clamp(target - value, -amount, amount);
}


/// @description Checks for collisions in the 8 pixels adjacent to the instance.
/// @param {object} obj The object to check for collisions with.
/// @returns {boolean} True if a collision is found, false otherwise.

function place_meeting_adjacent(obj) {
    // Check each adjacent pixel for a collision.
    return(    (place_meeting(x, y, obj)) // Ontop   
			|| (place_meeting(x - 1, y, obj))  // Left
			|| (place_meeting(x + 1, y, obj))  // Right
			|| (place_meeting(x, y - 1, obj))  // Top
			|| (place_meeting(x, y + 1, obj))  // Bottom
			|| (place_meeting(x - 1, y - 1, obj))  // Top-left
			|| (place_meeting(x + 1, y - 1, obj))  // Top-right
			|| (place_meeting(x - 1, y + 1, obj))  // Bottom-left
			|| (place_meeting(x + 1, y + 1, obj))); // Bottom-right
			
	// Forgive me, for I have sinned....
}

/// @description Checks for collisions in the 8 pixels adjacent to the instance.
/// @param {object} obj The object to check for collisions with.
/// @returns {boolean} True if a collision is found, false otherwise.

function place_meeting_collision_adjacent(_x, _y, exclude) {
    // Check each adjacent pixel for a collision.
    var old_x = x, old_y = y;
    x = _x;
    y = _y;
    var check = (    (place_meeting_collision(x, y, exclude)) // Ontop   
			|| (place_meeting_collision(x - 1, y, exclude))  // Left
			|| (place_meeting_collision(x + 1, y, exclude))  // Right
			|| (place_meeting_collision(x, y - 1, exclude))  // Top
			|| (place_meeting_collision(x, y + 1, exclude))  // Bottom
			|| (place_meeting_collision(x - 1, y - 1, exclude))  // Top-left
			|| (place_meeting_collision(x + 1, y - 1, exclude))  // Top-right
			|| (place_meeting_collision(x - 1, y + 1, exclude))  // Bottom-left
			|| (place_meeting_collision(x + 1, y + 1, exclude))); // Bottom-right
			
	x = old_x;
	y = old_y;
    return check;
}

function instance_place_slope(xx, yy, obj = obj_slope) {
    var _list = ds_list_create();
    var _check = 0;
    if (is_array(obj)) {
        for (var i = 0; i < array_length(obj); i++) {
           _check += instance_place_list_slopePlatform(xx, yy, obj, _list);
	       _check += instance_place_list_slope(xx, yy, obj, _list);
        }
    } else {
        _check += instance_place_list_slopePlatform(xx, yy, obj, _list); 
        _check += instance_place_list_slope(xx, yy, obj, _list);
    }
    
    var return_val = noone;
    if (_check > 0) {
        return_val = _list[| 0];
    }
    ds_list_destroy(_list);
    return return_val;

}


