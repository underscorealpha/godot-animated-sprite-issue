extends CharacterBody2D
var walk_animation_frame: int = 0
var direction: Vector2 = Vector2.DOWN
@onready var sprite_leg: AnimatedSprite2D = $leg
@onready var sprite_body: AnimatedSprite2D = $body
var speed = 60
var direction_label = "up"
var DIRECTION_DICT = {
	"up": Vector2.UP, 
	"down": Vector2.DOWN,
	"right": Vector2.RIGHT,
	"left": Vector2.LEFT,
	"down_left": (Vector2.DOWN + Vector2.LEFT).normalized(),
	"down_right": (Vector2.DOWN + Vector2.RIGHT).normalized(),
	"up_left": (Vector2.UP + Vector2.LEFT).normalized(),
	"up_right": (Vector2.UP + Vector2.RIGHT).normalized()}

func _process(_delta: float) -> void:
	update_direction_label()
	update_animation()
	velocity = direction * speed
	move_and_slide()

func set_direction(dir: Vector2) -> void:
	direction = dir

func update_direction_label() -> void:
	var best_dot_product = 0
	var best_direction_label = direction_label
	for dir_label in DIRECTION_DICT:
		var dir = DIRECTION_DICT[dir_label]
		if direction.dot(dir) > best_dot_product:
			best_direction_label = dir_label
			best_dot_product = direction.dot(dir)
	direction_label = best_direction_label
	
func update_animation() -> void:
	if direction.length_squared() > 0.02:
		sprite_leg.play("walk_" + direction_label)
		sprite_body.play("walk_" + direction_label)
	else:
		sprite_leg.pause()
		sprite_body.pause()

func get_direction_label() -> String:
	return direction_label
	

func get_direction() -> Vector2:
	return direction
