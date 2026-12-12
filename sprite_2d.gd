extends AnimatedSprite2D

var isout = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func pullitout():
	frame = 0
	visible = true
	play("default")

func pullitin():
	frame = 3
	visible = true
	play_backwards("default")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("hand"):
		isout = !isout
		if isout:
			pullitout()
		else:
			pullitin()


func _on_animation_finished() -> void:
	if not isout:
		visible = false
