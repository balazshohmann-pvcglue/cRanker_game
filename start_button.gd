extends CanvasLayer

@onready var main=$".."
@onready var space=$Space
@onready var title=$Name
@onready var smile=$Smile
@onready var crank=$"../CrankAudio"

var can_start=false
var DEF_TIMER=3.0
var timer=DEF_TIMER
var TIMER_2=1.0
var sprite_time=0.0
var default_y_pos
var starting=false

func _ready() -> void:
	default_y_pos=title.position.y

func _process(delta: float) -> void:
	timer-=delta
	if timer<=0:
		if not starting:
			can_start=true
			space.visible=true
		else:
			main.make_player()
			main.enter_level(1,0)
			queue_free()
			
	sprite_time+=delta
	title.position.y=sin(sprite_time * 2) * 12.0+default_y_pos

func _unhandled_input(event: InputEvent) -> void:
	if can_start and event is InputEventKey and event.is_action_pressed("ui_accept"):
		main.pause=true
		starting=true
		timer=TIMER_2
		smile.visible=true
		crank.play()
