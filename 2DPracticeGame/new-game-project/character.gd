extends AnimatedSprite2D

var VELOCITY = 500
var worldBorders = Rect2(20, 20, 1132, 628)

func _physics_process(delta) -> void: #void = this function doesn't send any data back to called-object
	#delta = how much time has passed since physics_process has run
	var moving = false
	if Input.is_action_pressed("ui_down"):
		moving = true
		position += VELOCITY * delta * Vector2.DOWN
		play("forward")
	if Input.is_action_pressed("ui_up"):
		moving = true
		position += VELOCITY * delta * Vector2.UP
		play("back")
	if Input.is_action_pressed("ui_left"):
		moving = true
		position += VELOCITY * delta * Vector2.LEFT
		play("sideways")
		flip_h = true
	if Input.is_action_pressed("ui_right"):
		moving = true
		position += VELOCITY * delta * Vector2.RIGHT
		play("sideways")
		flip_h = false
	if not moving:
		stop()

	if position.x < worldBorders.position.x:
		position.x = 20
	
	if position.y < worldBorders.position.y:
		position.y = 20
	
	if position.x > worldBorders.end.x:
		position.x = 1132
	
	if position.y > worldBorders.end.y:
		position.y = 628

func damage_taken(damage_amount):
	#print(damage_amount, " damage taken")
	print("%s%d" %["Damage taken: ", damage_amount])
