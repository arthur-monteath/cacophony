extends OmniLight3D

@export var high := 5.0
@export var time_low := 0.4
@export var low := 1.0
@export var time_high := 0.6
@export var phase := 0.0
@export var on_low: bool = false

@onready var audio: AudioStreamPlayer3D = $audio

func _ready():
	var tw := create_tween()
	
	tw.set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_CUBIC)
	tw.set_loops()
	tw.tween_property(self, "light_energy", low, time_high).from(high).set_delay(phase)
	if on_low: tw.tween_callback(play_audio)
	tw.set_ease(Tween.EASE_OUT)
	tw.tween_property(self, "light_energy", high, time_low)
	if !on_low: tw.tween_callback(play_audio)


func play_audio():
	if audio:
		audio.play()
