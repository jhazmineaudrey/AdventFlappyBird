extends Node

const icicles_scene = preload("uid://2x4uha6ua1vs")
const SPACING = 450.0
const SPAWN_AHEAD = 1500.0
const GAP_Y_MIN = 205.0
const GAP_Y_MAX = 435.0
#the lowest and highest the centre of the gap can be.
#(the playable area is from y=64 to y=576, our gap is 220 tall,
#and i left a 30px margin so the gap never touches the floor or ceiling)

var next_icicle_x = 900.0
var icicle_list = []

var score = 0 
var game_over = false
var can_restart = false 

@onready var player = $Player
@onready var borders = $Borders
@onready var score_label = $UI/ScoreLabel 
@onready var message_label = $UI/MessageLabel

func _ready() -> void: 
	player.died.connect(_on_player_died)

func _process(_delta: float) -> void:
	borders.position.x = player.position.x
	
	if player.started and not game_over:
		message_label.hide()

	while next_icicle_x < player.position.x + SPAWN_AHEAD:
		spawn_icicles(next_icicle_x)
		next_icicle_x += SPACING

	#delete the oldest icicles once they're way behind santa.
	#(they're stored oldest first, so we only ever need to check the first one!)
	if icicle_list.size() > 0 and icicle_list[0].position.x < player.position.x - 1000.0:
		icicle_list.pop_front().queue_free()
		
	if can_restart and Input.is_action_just_pressed("Jump"):
		get_tree().reload_current_scene()
	
	if can_restart and Input.is_action_just_pressed("Jump"):
		get_tree().reload_current_scene()

func spawn_icicles(x: float) -> void:
	var icicles = icicles_scene.instantiate()
	icicles.position = Vector2(x, randf_range(GAP_Y_MIN, GAP_Y_MAX))
	#randf_range picks a random decimal number between the two we give it
	add_child(icicles)
	icicle_list.append(icicles)
	icicles.scored.connect(_on_scored)

func _on_scored() -> void:
	score += 1
	score_label.text = str(score)

func _on_player_died() -> void:
	game_over = true
	message_label.text = "oh no, the reindeer are not impressed :(\npress space to try again"
	message_label.show()
	await get_tree().create_timer(0.5).timeout
	can_restart = true
