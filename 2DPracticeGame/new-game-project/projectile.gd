class_name Projectile extends Node2D

var VELOCITY = 500
var damage_amount = 5

func _physics_process(delta):
	position += VELOCITY * delta * Vector2.LEFT
	if position.x < 0:
		queue_free()

func _on_area_2d_area_entered(player_area):
	player_area.get_parent().damage_taken(damage_amount)
	queue_free()
