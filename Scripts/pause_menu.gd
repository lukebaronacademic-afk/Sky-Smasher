extends Control

func _ready():
	$AnimationPlayer.play("RESET")

func resume():
	get_tree().paused = false
	$AnimationPlayer.play_backwards("blur")

func pause():
	get_tree().paused = true
	$AnimationPlayer.play("blur")

func testExc():
	if Input.is_action_just_pressed("pause") and get_tree().paused == false:
		pause()
	elif Input.is_action_just_pressed("pause") and get_tree().paused == true:
		resume()


func _on_resume_pressed():
	if get_tree().paused == true:
		resume()


func _on_restart_pressed():
	if get_tree().paused == true:
		resume()
		$AnimationPlayer.play("RESET")
		get_tree().reload_current_scene()


func _on_quit_pressed():
	if get_tree().paused == true:
		get_tree().quit()

func _process(delta):
	testExc()
