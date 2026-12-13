extends CharacterBody2D

@onready var main=get_tree().current_scene
@onready var sprite=$AnimatedSprite2D
@onready var area=$Area2D
@onready var radius=$Explosion_radius
@onready var player=main.get_node("Player")
var stop=false
var destroyed_block=false
var default_position
var dont_respawn=true

const DEF_TIMER=0.3
var timer=DEF_TIMER
const DEATH_TIMER=0.1

@onready var explosion=$Explosion
@onready var audio=$Explode_audio
var dead=false
var launch_velocity=5000
var direction

func _ready() -> void:
	default_position=position

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		timer=DEF_TIMER
		sprite.play("Jump")
	else:
		timer-=delta
		sprite.play("Crouch")
		if timer<=0:
			velocity.y=-1234
	if stop:
		velocity=Vector2.ZERO
	if area.has_overlapping_bodies():
		for plyr in area.get_overlapping_bodies():
			if not player.dead and player.power<4: 
				if main.level_number==1 and main.screen_number==5:
					if player.death_count==0:
						player.get_node("CanvasLayer").write([["Look","See? Totally superior!"]])
					else: player.get_node("CanvasLayer").write([["Crazy","Finally! I'll be free of you rampaging through here!"]])
				player.die()
	
	move_and_slide()

func die(dir:Vector2):
	collision_layer=0
	direction=dir
	dead=true
	timer=DEATH_TIMER
	collision_layer=0
	area.collision_mask=0

func _process(delta: float) -> void:
	if dead:
		timer-=delta
		if timer<=0: timer=0
		position+=direction*launch_velocity*(timer+1)*delta
		if get_slide_collision_count()>0:
			dead=false
			sprite.visible=false
			explosion.visible=true
			explosion.play("Explode")
			audio.play()
			for block in radius.get_overlapping_bodies():
				if block.is_in_group("breakable"):
					block.die()
					destroyed_block=true
			if destroyed_block==false:
				if main.level_number==1 and main.screen_number==5:
					player.get_node("CanvasLayer").write([["Surprised","...\nHe was supposed to be [rainbow]indestructible!!"],["._.","It's fine tho, I have another one.\nJust don't [wave]aim it at that metal block."]])
				await explosion.animation_finished
				dont_respawn=false
				respawn()
			else:
				if main.level_number==1 and main.screen_number==5:
					player.get_node("CanvasLayer").write([["Surprised","...\nHe was supposed to be [rainbow]indestructible!!"],["Crazy","You blew up that [wave]metal block[/wave] too... Fine!\nGo down there. If you dare..."]])
				dont_respawn=false

func respawn():
	if not dont_respawn:
		dont_respawn=true
		stop=false
		position=default_position
		sprite.visible=true
		explosion.visible=false
		set_collision_layer_value(4,true)
		area.set_collision_mask_value(2,true)
