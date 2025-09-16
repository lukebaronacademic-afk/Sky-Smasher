extends Area2D

@onready var animation_player = $AnimationPlayer




func _on_body_shape_entered(_body_rid, _body, _body_shape_index, _local_shape_index):
	animation_player.play("break")

