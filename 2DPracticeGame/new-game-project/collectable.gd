class_name Collectable extends Node2D


func _on_area_2d_area_entered(player_area):
	player_area.get_parent().touch_grass(self)
	


func _on_area_2d_area_exited(player_area):
	player_area.get_parent().touch_grass(null)
