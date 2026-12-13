extends Area2D

@onready var audio=get_tree().current_scene.get_node("CrankAudio")
@onready var player=get_tree().current_scene.get_node("Player")
@export var value=10

var collected:=false

func _physics_process(_delta: float) -> void:
	if get_overlapping_bodies().has(player) and not collected:
		collected=true
		player.collect_crank(value)
		audio.pitch_scale=randf_range(0.9,1.2)
		audio.play()
		
		visible = false
		$CollisionShape2D.set_deferred("disabled", true)

func respawn():
	collected=false
	visible=true
	$CollisionShape2D.set_deferred("disabled", false)
