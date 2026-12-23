
extends Area2D

@export_file("*.tscn") var target_scene_path: String

@export var prompt_text: String = "E - Enter"

@onready var prompt: Label = $Prompt

@export var target_spawn_position: Vector2 = Vector2.ZERO

var player_inside: bool = false


func _ready() -> void:
	prompt.text = prompt_text
	prompt.visible = false

	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


func _process(_delta: float) -> void:
	if player_inside and Input.is_action_just_pressed("interact"):
		if target_scene_path != "":
			GameState.set_player_spawn(target_spawn_position)
			get_tree().change_scene_to_file(target_scene_path)


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_inside = true
		prompt.visible = true


func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_inside = false
		prompt.visible = false
