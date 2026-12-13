extends Area2D

@onready var sprite=$AnimatedSprite2D
@onready var explosion=$Explosion
@onready var audio=$Explode_audio
var dead=false
var timer=0.3
var velocity=20000
var direction
var stop=false
var def_position

func _ready() -> void:
	def_position=position

func die(dir:Vector2):
	collision_layer=0
	direction=dir
	dead=true

func _process(delta: float) -> void:
	if dead:
		timer-=delta
		position+=direction*velocity*timer*delta
		if timer<=0:
			dead=false
			sprite.visible=false
			explosion.visible=true
			explosion.play("Explode")
			audio.play()

func respawn():
	position=def_position
	sprite.visible=true
	explosion.visible=false
	set_collision_layer_value(4,true)
