extends CollisionShape2D




func _on_goal_body_entered(body):
	get_tree().change_scene_to_file("res://Scenes/level_9.tscn")
