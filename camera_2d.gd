extends Camera2D

var player

var level_bounds:=Rect2(Vector2(-5000,-2000),Vector2(6000,3500))
var direction:=Vector2i(1,-1)
var target:Vector2

func _process(_delta: float) -> void:
	
	var half_view_size = get_viewport_rect().size / (2.0 * zoom)
	
	var top_left = level_bounds.position + half_view_size
	var bottom_right = level_bounds.end - half_view_size
	
	target=player.global_position+Vector2(direction.x*600,direction.y*300)
	
	if target.x<top_left.x: target.x=top_left.x
	if target.y<top_left.y: target.y=top_left.y
	if target.x>bottom_right.x: target.x=bottom_right.x
	if target.y>bottom_right.y: target.y=bottom_right.y
	if half_view_size.x*2>level_bounds.size.x: target.x=level_bounds.get_center().x
	if half_view_size.y*2>level_bounds.size.y: target.y=level_bounds.get_center().y
	
	global_position=lerp(global_position,target,0.3)
