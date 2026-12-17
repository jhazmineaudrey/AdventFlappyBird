extends CharacterBody2D
class_name Player 
signal died

const FLAP_STRENGTH = -500.0

var started = false
var alive = true
var speed = 250.0
var gravity = 1500.0
@onready var speed_modifier_timer: Timer = $SpeedModifierTimer

func _physics_process(delta: float) -> void:
	if not alive:
		return
	if Input.is_action_just_pressed("Jump"):
		velocity.y = FLAP_STRENGTH
		started = true
		if speed_modifier_timer.is_stopped():
			speed_modifier_timer.start()
	if not started:
		return
		
	velocity.x = speed
	velocity.y += gravity * delta
	move_and_slide()
	
	$Sprite2D.rotation = clampf(velocity.y / 1000.0, -0.5, 0.8)
	
	if get_slide_collision_count() > 0:
		die()
		
func die() -> void:
	alive = false
	died.emit()


func _on_speed_modifier_timer_timeout() -> void:
	speed += 1
	gravity += 0.03
