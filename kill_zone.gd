extends Area2D

@onready var main=get_tree().current_scene
@onready var player=main.get_node("Player")

func _process(_delta: float) -> void:
	if get_overlapping_bodies().has(player):
		if not player.dead and player.death_timer<0:
			if main.level_number==1 and main.screen_number==0:
				if player.death_count==0:
					player.get_node("CanvasLayer").write([["Talk","Oh yeah, I forgot to mention:\nMind the gap! You should try jumping over it next time!"]])
				else: player.get_node("CanvasLayer").write([["Stare","Mind the gap!"]])
			if main.level_number==1 and main.screen_number==3:
				if player.death_count==0:
					player.get_node("CanvasLayer").write([["Uwu","Did you know? I'f you jump while sliding, you keep your momentum."]])
				else: player.get_node("CanvasLayer").write([["Crazy","Pro tip: you can jump while sliding to go further!"]])
			if main.level_number==1 and main.screen_number==4:
				if player.death_count==0:
					player.get_node("CanvasLayer").write([["Uwu","Hey. Have you tried jumping while sliding before? The experience takes you places."]])
				else: player.get_node("CanvasLayer").write([["Sus","It's painful to see you fail so many times here. Try pressing S and Space at the same time, maybe that will help."]])
			player.die()
			
