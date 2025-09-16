extends Node2D

@onready var player = $Player
@onready var circular_motion = $CircularMotion
@onready var circular_motion_2 = $CircularMotion2
@onready var circular_motion_3 = $CircularMotion3

var in_motion = false
var current_attraction 


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	var player_x_pos = player.position.x 
	var player_y_pos = player.position.y 
	
	var but_x_pos
	var but_y_pos
	
	if current_attraction == 1 :
		but_x_pos = circular_motion.position.x + circular_motion.get_size().x 
		but_y_pos = circular_motion.position.y + circular_motion.get_size().y 
	elif current_attraction == 2 :
		but_x_pos = circular_motion_2.position.x + circular_motion.get_size().x 
		but_y_pos = circular_motion_2.position.y + circular_motion.get_size().y 
	elif current_attraction == 3 :
		but_x_pos = circular_motion_3.position.x + circular_motion.get_size().x 
		but_y_pos = circular_motion_3.position.y + circular_motion.get_size().y 
	
	if in_motion:
		var but_vector = Vector2(but_x_pos, but_y_pos)
		var player_vector = Vector2(player_x_pos, player_y_pos)
		var dist_x = player_x_pos - but_x_pos
		var dist_y = player_y_pos - but_y_pos
		
		var angle = but_vector.angle_to_point(player_vector)
		
		player.x_gravity = -500.0 * cos(angle) 
		player.y_gravity = -500.0 * sin(angle)



func _on_circular_motion_pressed():
	in_motion = true
	current_attraction = 1

func _on_circular_motion_2_pressed():
	in_motion = true
	current_attraction = 2


func _on_circular_motion_3_pressed():
	in_motion = true
	current_attraction = 3
