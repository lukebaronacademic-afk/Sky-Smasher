extends Node2D

@onready var player = $Player
@onready var circular_motion = $CircularMotion

var in_motion = false
# Called when the node enters the scene tree for the first time.
func _ready():

	pass # Replace with function body.
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	var player_x_pos = player.position.x 
	var player_y_pos = player.position.y 
	
	var but_x_pos = circular_motion.position.x + circular_motion.get_size().x 
	var but_y_pos = circular_motion.position.y + circular_motion.get_size().y 
	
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

 

func _on_gravity_on_right_pressed():
	in_motion = false
