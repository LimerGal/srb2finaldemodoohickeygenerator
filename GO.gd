extends Button

var pausetoggled = false
var bgmtoggled = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	$"..".position.y = 1000.0
	if pausetoggled:
		await get_tree().create_timer(2.0).timeout
	$"../../Node2D/talking".play()
	if bgmtoggled:
		$"../../bpm".play()


func _on_check_box_toggled(toggled_on: bool) -> void:
	pausetoggled = toggled_on


func _on_check_box_2_toggled(toggled_on: bool) -> void:
	bgmtoggled = toggled_on
