extends Label

var hideifaudionotplaying = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	text = $"../Control/TextEdit".text
	if hideifaudionotplaying == true:
		if $"../Node2D/talking".playing == false:
			visible = false
		else:
			visible = true
	else:
		visible = true

func _on_check_box_3_toggled(toggled_on: bool) -> void:
	hideifaudionotplaying = toggled_on
