
extends CharacterBody2D

@export var move_speed: float = 120.0

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

var last_facing: String = "down"


func _physics_process(_delta: float) -> void:
	var direction := Input.get_vector(
		"move_left",
		"move_right",
		"move_up",
        "move_down"
	)

	velocity = direction * move_speed

	if direction != Vector2.ZERO:
		update_facing(direction)
		play_animation("walk")
	else:
		play_animation("idle")

	move_and_slide()


func update_facing(direction: Vector2) -> void:
	if abs(direction.x) > abs(direction.y):
		last_facing = "right" if direction.x > 0 else "left"
	else:
		last_facing = "down" if direction.y > 0 else "up"

func _ready() -> void:
	if GameState.has_spawn_position:
		global_position = GameState.player_spawn_position
		GameState.has_spawn_position = false


func play_animation(state: String) -> void:
	var animation_name = state + "_" + last_facing

	if animated_sprite.sprite_frames == null:
		return

	if animated_sprite.sprite_frames.has_animation(animation_name):
		if animated_sprite.animation != animation_name:
			animated_sprite.play(animation_name)
