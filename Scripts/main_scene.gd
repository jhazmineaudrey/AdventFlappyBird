extends Node2D
@onready var player: CharacterBody2D = $Player
@onready var borders: StaticBody2D = $Borders

func _process(delta: float) -> void:
	borders.position.x = player.position.x
