extends Area2D

@onready var player=get_tree().current_scene.get_node("Player")
@onready var press_w=$W

func _process(_delta: float) -> void:
	if get_overlapping_bodies().has(player):
		press_w.visible=true
		if Input.is_action_just_pressed("up"):
			get_tree().current_scene.enter_level(get_tree().current_scene.level_number,get_tree().current_scene.screen_number+1)
	else: press_w.visible=false
