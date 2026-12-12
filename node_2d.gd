extends Node2D

const VU_COUNT = 16
const FREQ_MAX = 11050.0
const MIN_DB = 60.0

var spectrum
var getFrame = 0.0
var audioQueue = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spectrum = AudioServer.get_bus_effect_instance(1,0)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	# calculate soudn volume for lip sync
	var hzOffset = 1.5
	var hz = hzOffset * FREQ_MAX / VU_COUNT
	var prevHz = (hzOffset-1.0) * FREQ_MAX / VU_COUNT
	
	var magnitude = spectrum.get_magnitude_for_frequency_range(hz,prevHz).length()
	var volume = (clampf((MIN_DB + linear_to_db(magnitude)) / MIN_DB, 0, 1))
	getFrame = lerp(getFrame,snappedf(volume,0.1),delta*16.0)
	$talking2.frame = round(getFrame*6.0)
	if Input.is_action_just_pressed("from the waste lands to the highways") and $talking2.animation == "talk":
		$talking2.play("talko")
	elif Input.is_action_just_pressed("from the waste lands to the highways") and $talking2.animation == "talko":
		$talking2.play("talk")

	if !$talking.playing:
		volume = 0.0
		# queue next audio
		if audioQueue.size() > 0:
			$talking.stream = audioQueue[0]
			$talking.play()
			audioQueue.pop_front()
