extends Node2D

@export var moisture := 0.0

func update_visual():
	var color := Color(0.5, 0.25, 0.1)  # dry brown
	if moisture > 0.25:
		color = Color(0.3, 0.7, 0.3)  # greenish if moist
	elif moisture > 0.2:
		color = Color(0.5, 0.5, 0.1)  # yellowish if dry
	$ColorRect.color = color
