extends Node2D

@onready var player = %Player
var player_lane
var dash_speed : int = 7000


func _process(_delta: float) -> void:
	player_lane = player.current_lane 
	print(player_lane)
	


func _on_areaswitch_1_area_entered(area: Area2D) -> void: # LEFT ONE
	if area.is_in_group("player"):
		if player_lane == 0:
			player.current_lane =  player.Lanes.CENTER
			

			player.velocity.x = dash_speed


		elif player_lane == 1:
			player.current_lane = player.Lanes.LEFT
			
			player.velocity.x = -dash_speed
			

		player.move_and_slide()


func _on_areaswitch_2_area_entered(area: Area2D) -> void: # RIGHT ONE
	if area.is_in_group("player"):
		if player_lane == 1:
			player.current_lane = player.Lanes.RIGHT
			

			player.velocity.x = dash_speed

		elif player_lane == 2:
			player.current_lane = player.Lanes.CENTER
			
			player.velocity.x = -dash_speed
			

		player.move_and_slide()
