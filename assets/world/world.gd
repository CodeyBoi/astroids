extends Node2D
class_name World

const WRAPPING_MARGIN := 10.0

@onready var camera := $Camera2D
@onready var entities := $Entities
@onready var size: Vector2 = get_viewport().size


func _process(_delta: float) -> void:
	for entity in entities.get_children():
		if entity is Node2D:
			# Wrap around entity positions
			var pos_min = -WRAPPING_MARGIN
			var x_max = size.x / camera.zoom.x + WRAPPING_MARGIN
			var y_max = size.y / camera.zoom.y + WRAPPING_MARGIN
			entity.position.x = wrapf(entity.position.x, pos_min, x_max)
			entity.position.y = wrapf(entity.position.y, pos_min, y_max)
