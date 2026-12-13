extends CharacterBody2D

@onready var timer_bar=$CanvasLayer/Timer
var camera
@onready var grapple_area=$Area2D
@onready var grapple_sprite=$Grapple_sprite
@onready var bash_arrow=$Bash_arrow
@onready var explosion=$Explosion
@onready var crouch_checker=$Crouch_checker
@onready var hitbox=$CollisionShape2D
@onready var sprite=$Sprite2D
@onready var wheel=$Wheel
@onready var line=$Line2D
@onready var power_down=$Power_down
@onready var scrape=$Scrape
@onready var explode_audio=$Explode_audio
@onready var g_launch=$Grapple_launch
@onready var g_impact=$Grapple_impact

var cranked_up:=false
var g_launch_played=false
var stop_timer=false

const ACCELERATION=10000 #per second
const DECELERATION=4000 #per second

var speed:=1500.0
var jump_velocity:= -1800.0
var gravity_mult:=6.0
var timer:=10.0
var power:=0
var direction
var facing_direction:=1
var grapple_target=null
var grapple_distance:=0.0

var slide:=false
const DEF_SLIDE_TIMER:=0.6
var slide_timer:=DEF_SLIDE_TIMER
var grappling:=false
var dead:=false
var death_timer:float
var exploded:=false
var death_count:=0

const DEF_COYOTE:=0.1
var coyote:float
const DEF_WALLYOTE:=0.1
var wallyote:float
const WALL_SLIDE=50
var bar_position:=0.0
var zoom:=0.3
var sprite_time:=0.0
var wobble_speed:=3.0

const SPEEDS:=[
	[1200,-1500],
	[1500,-1800],
	[1800,-2000],
	[2000,-2200],
]

#func _ready() -> void:
	#await spawn()

func _process(delta: float) -> void:
	if facing_direction==-1:
		sprite.flip_h=true
		wheel.flip_h=true
	else:
		sprite.flip_h=false
		wheel.flip_h=false
	sprite_time+=delta
	sprite.position.y=sin(sprite_time * wobble_speed) * 6.0
	bar_position=lerp(bar_position,timer,0.1)
	@warning_ignore("integer_division")
	power=int(bar_position)/10
	timer_bar.timer.value=bar_position-power*10
	timer_bar.color=power
	@warning_ignore("integer_division")
	if int(timer)/10<power and not power_down.playing:
		power_down.play()
	if Input.is_action_just_pressed("retry") or (bar_position<=0 and death_timer<=0):
		die(false)
	
func _physics_process(delta: float) -> void:
	death_timer-=delta
	if dead:
		sprite.visible=false
		wheel.visible=false
		if not exploded:
			exploded=true
			explosion.visible=true
			explosion.play("Explode")
			explode_audio.play()
		if death_timer<=0:
			respawn()
	else:
		if not stop_timer:
			timer-=delta
		if not SPEEDS.size()<=power:
			speed=SPEEDS[power][0]
			jump_velocity=SPEEDS[power][1]
		zoom=lerp(zoom,0.4 if power==0 else 0.3*exp(-0.05*bar_position/10),0.1)
		camera.zoom=Vector2(zoom,zoom)
		#print(power)
		
		#movement
		#GRAPPLE
		grapple_area.rotation = get_local_mouse_position().angle()
		if not grappling and power>=4 and Input.is_action_just_pressed("grapple"):
			if grapple_area.has_overlapping_areas() or grapple_area.has_overlapping_bodies():
				var min_dist=99999999
				for enemy in grapple_area.get_overlapping_areas() + grapple_area.get_overlapping_bodies():
					var query=PhysicsRayQueryParameters2D.create(global_position,enemy.global_position)
					query.collision_mask=1
					if get_world_2d().direct_space_state.intersect_ray(query).is_empty() and enemy.is_in_group("grappleable"):
						grappling=true
						g_launch_played=false
						grapple_distance=0.0
						if (enemy.position-position).length()<min_dist:
							min_dist=(enemy.position-position).length()
							grapple_target=enemy
		if grappling:
			grapple_target.stop=true
			if not g_launch_played:
				g_launch_played=true
				g_launch.play()
			sprite.play("Grapple")
			velocity=Vector2.ZERO
			grapple_sprite.visible=true
			facing_direction=1 if grapple_target.position.x>position.x else -1
			if grapple_distance<(grapple_target.position-position).length():
				grapple_distance=move_toward(grapple_distance,(grapple_target.position-position).length(),8000*delta)
				grapple_sprite.position=(grapple_target.position-position).normalized()*grapple_distance
				
				line.visible=true
				line.clear_points()
				line.add_point(Vector2(13,38))
				line.add_point(grapple_sprite.position)
			else:
				if not (grapple_target.position-position).length()<300:
					velocity=(grapple_target.position-position).normalized()*4000
					
					line.clear_points()
					line.add_point(Vector2(13,38))
					line.add_point(grapple_sprite.position)
				else:
					line.clear_points()
					line.add_point(Vector2(13*facing_direction,38))
					line.add_point(grapple_sprite.position)
					stop_timer=true
					bash_arrow.visible=true
					bash_arrow.position=(grapple_target.position-position)
					bash_arrow.look_at(get_global_mouse_position())
					if not Input.is_action_pressed("grapple"):
						position=grapple_target.position
						velocity=get_local_mouse_position().normalized()*5000
						grappling=false
						grapple_sprite.visible=false
						bash_arrow.visible=false
						line.visible=false
						g_impact.play()
						grapple_target.die(-1*get_local_mouse_position().normalized())
						stop_timer=false
				grapple_sprite.position=(grapple_target.position-position)
				
		
		
		#NON-GRAPPLE
		coyote-=delta
		wallyote-=delta
		if not grappling:
			line.visible=false
			grapple_sprite.visible=false
			bash_arrow.visible=false
			if is_on_floor(): 
				coyote=DEF_COYOTE
				if slide:
					if not scrape.playing: scrape.play(0.1)
			else: scrape.stop()
			if is_on_floor() and Input.is_action_just_pressed("down"): 
				slide=true
				sprite.play("Slide")
				wobble_speed=0
				wheel.visible=false
				slide_timer=DEF_SLIDE_TIMER
				hitbox.shape.size.y=129
				hitbox.position.y=73
			elif (not Input.is_action_pressed("down") or slide_timer==0) and not crouch_checker.has_overlapping_bodies(): 
				slide=false
				sprite.play("Idle")
				scrape.stop()
				wobble_speed=3
				wheel.visible=true
				hitbox.shape.size.y=275
				hitbox.position.y=0
			if is_on_wall(): wallyote=DEF_WALLYOTE
			if Input.is_action_just_pressed("jump"):
				if coyote>0:
					coyote=0
					velocity.y = jump_velocity
				elif wallyote>0:
					wallyote=0
					velocity.y = jump_velocity
					velocity.x = get_wall_normal().x*2000
			
			if not is_on_floor():
				if velocity.y<0 and Input.is_action_pressed("jump"): gravity_mult=6
				else: gravity_mult=12
				velocity += get_gravity() * gravity_mult * delta
				if velocity.y<0 and Input.is_action_just_released("jump"): velocity/=2
				if is_on_wall() and velocity.y>WALL_SLIDE and not Input.is_action_pressed("down"): velocity.y=WALL_SLIDE

			direction = Input.get_axis("left", "right")
			if power==0 and not slide:
				sprite.play("Idle")
				wobble_speed=3
			if direction:
				facing_direction=direction
				if not is_on_floor() and abs(velocity.x)>speed and direction==sign(velocity.x):
					pass
				else:
					velocity.x = move_toward(velocity.x,speed*direction,ACCELERATION*delta)
				wheel.play("Wheel")
				if power>0 and not slide:
					sprite.play("Walk")
					wobble_speed=9
				if power>3 and not slide:
					sprite.play("Run")
					wobble_speed=16
			elif is_on_floor():
				velocity.x = move_toward(velocity.x,0,DECELERATION*delta)
			if not direction:
				wheel.pause()
			if slide:
				if is_on_floor():
					slide_timer-=delta
					if slide_timer<=0: slide_timer=0
					print(slide_timer)
					if slide_timer>DEF_SLIDE_TIMER*0.7:
						velocity.x = facing_direction * speed * 2
					else: velocity.x = facing_direction * speed * 1.6 * (slide_timer+0.1) / (DEF_SLIDE_TIMER-0.2)
				else: slide_timer=DEF_SLIDE_TIMER

		
		#check breakable wall
		var test_collision=KinematicCollision2D.new()
		if test_move(global_transform,Vector2(velocity.x*delta,0),test_collision):
			var collider=test_collision.get_collider()
			if collider.is_in_group("breakable") and power>=collider.strength:
				collider.die()
		
			
		move_and_slide()

func collect_crank(value):
	@warning_ignore("integer_division")
	timer=int(timer)/5*5+value

func die(natural=true):
	scrape.stop()
	velocity=Vector2.ZERO
	dead=true
	grappling=false
	exploded=false
	death_timer=1.5
	if natural: death_count+=1

func spawn():
	death_count=0
	position=get_tree().current_scene.current_level.get_node("Spawn_point").position
	dead=false
	grappling=false
	timer=10
	sprite.visible=true
	wheel.visible=true

func respawn():
	position=get_tree().current_scene.current_level.get_node("Spawn_point").position
	dead=false
	grappling=false
	death_timer=1
	timer=10
	sprite.visible=true
	wheel.visible=true
