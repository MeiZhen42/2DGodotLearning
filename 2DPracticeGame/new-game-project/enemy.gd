extends Node2D

var VELOCITY = 250
var worldBorders = Rect2(20, 20, 1132, 628)
var DIRECTION = 1.0 # move only on the y-axis

#for instantiating projectile scene ---> see inspector on the enemy node
@export var projectile_scene: PackedScene

signal projectile_signal(projectile_instance: Projectile)

func _physics_process(delta):
#position += Vector2.DOWN * VELOCITY * delta
# percent chance of movement change per frame
	#if randf() < 0.05:
		#DIRECTION *= -1
	position.y += DIRECTION * VELOCITY * delta
	
	if position.y < worldBorders.position.y:
		position.y = 20
	
	if position.y > worldBorders.end.y:
		position.y = 628

# randomize enemy movement based on time passed
func _on_timer_timeout():
	DIRECTION *= -1
	$movementTimer.wait_time = randf_range(.25, 3.5)

#instantiate projectile
func fire_projectile() -> void:
	var projectile_instance = projectile_scene.instantiate()
	projectile_instance.position = position
	emit_signal("projectile_signal", projectile_instance)
