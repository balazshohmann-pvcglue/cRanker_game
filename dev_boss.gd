extends StaticBody2D

@onready var sprite=$AnimatedSprite2D
@onready var explosion=$Explosion
@onready var explode_audio=$AudioStreamPlayer
@onready var cutscene_key=$"../Cutscene_key"

var hurt=0
var offset=0
var def_position
var hurt_timer=0.2

func _ready() -> void:
	def_position=position

func die():
	if hurt<2:
		hurt+=1
		offset=hurt*5000
		hurt_timer=0.2
	else:
		explosion.visible=true
		sprite.visible=false
		explosion.play("explode")
		explode_audio.play()
		cutscene_key.visible=true
		

func respawn():
	print("respwan")
	hurt=0
	offset=0
	position.x=def_position.x

func _process(delta: float) -> void:
	position.x=lerp(position.x,def_position.x+offset,0.6*delta)
	hurt_timer-=delta
	if hurt_timer>0:
		sprite.play("._.")
	elif hurt==0:
		sprite.play("Crazy")
	else: sprite.play("Hurt")
		
