extends Node2D
@onready var char: CharacterBody2D = $character

func _process(_delta: float) -> void:
	char.set_direction(Input.get_vector("left", "right", "up", "down"))
