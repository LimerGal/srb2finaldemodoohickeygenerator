extends Control

var hideit = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("hide"):
		position.y = 1000.0
		hideit = false
	if Input.is_action_just_pressed("show"):
		position.y = 0
		hideit = true		


func _on_check_box_toggled(toggled_on: bool) -> void:
	pass # Replace with function body.
