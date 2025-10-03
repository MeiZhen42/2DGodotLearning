extends Node2D

func _ready():
	$enemy.projectile_signal.connect(fired_projectile) # connects to projectile signal in enemy script

func fired_projectile(projectile_instance: Projectile):
	$bullets.add_child(projectile_instance) # projectile shows in scene now
