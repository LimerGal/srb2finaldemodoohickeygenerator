extends Button


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_FileDialog_file_selected(path):
	var file = FileAccess.open(path, FileAccess.READ)
	var data = file.get_buffer(file.get_length())
	file.close()

	var temp_path = "user://temp.ogg"
	var temp_file = FileAccess.open(temp_path, FileAccess.WRITE)
	temp_file.store_buffer(data)
	temp_file.close()

	var audio_stream = AudioStreamMP3.load_from_file(temp_path)
	$"../../Node2D/talking".stream = audio_stream

func _on_pressed() -> void:
	$FileDialog.popup_centered()
