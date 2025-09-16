extends CharacterBody2D
@onready var click_audio = $ClickAudio
@onready var land_audio = $LandAudio


const SPEED = 50.0
const JUMP_VELOCITY = -150.0

# Get the gravity from the project settings to be synced with RigidBody nodes.

var y_gravity = 500.0
var x_gravity = 0.0
var onGround = true

func _on_gravity_on_top_pressed():
	
		y_gravity = -500.0
		x_gravity = 0.0;

func _on_gravity_on_bottom_pressed():
	
		y_gravity = 500.0
		x_gravity = 0.0;
		
func _on_gravity_on_left_pressed():
	
		y_gravity = 0.0
		x_gravity = -500.0;

func _on_gravity_on_right_pressed():
	
		y_gravity = 0.0
		x_gravity = 500.0;


func _physics_process(delta):
	
	if Input.is_action_just_pressed("gravity_select"):
		click_audio.play()
		
	if is_on_ceiling() or is_on_floor() or is_on_wall():
		if not onGround:
			land_audio.play()
		onGround = true
	else:
		onGround = false
	
	velocity.y += y_gravity * delta
	velocity.x += x_gravity * delta
	
	# Gravity mode 
	if Input.is_action_pressed("gravity_mode"):
		Engine.time_scale = 0.1
	else:
		Engine.time_scale = 1

	# Vertical movement when gravity is vertical
	if (is_on_ceiling() or is_on_floor()) and y_gravity != 0:
		if Input.is_action_just_pressed("jump"):
			velocity.y = JUMP_VELOCITY
		if Input.is_action_just_pressed("duck"):
			velocity.y = -JUMP_VELOCITY
	
		# Horizontal movement when gravity is vertical
		var direction = Input.get_axis("move_left", "move_right")
		if direction:
			velocity.x = direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
			
	# Vertical movement when gravity is horizontal
	if is_on_wall() and x_gravity != 0:
		var direction = Input.get_axis("jump", "duck")
		if direction:
			velocity.y = direction * SPEED
		else:
			velocity.y = move_toward(velocity.y, 0, SPEED)
		
		# Horizontal movement when gravity is horizontal
		if Input.is_action_just_pressed("move_left"):
			velocity.x = JUMP_VELOCITY
		if Input.is_action_just_pressed("move_right"):
			velocity.x = -JUMP_VELOCITY
	

	move_and_slide()


