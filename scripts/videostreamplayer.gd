extends VideoStreamPlayer

@export var first_video_length := 31
@export var second_video_length := 75

var first_video = preload("res://other assets/elize drugged.ogv")
var second_video = preload("res://other assets/WhatsApp Video 2025-12-15 at 21.32.39.ogv")

var playing_first := true
var fallback_running := false

func _ready():
	AudioServer.set_bus_mute(1, true)

	finished.connect(_on_video_finished)

	_play_first_video()
	_start_fallback(first_video_length)

func _play_first_video():
	playing_first = true
	stop()
	stream = first_video
	play()

func _play_second_video():
	playing_first = false
	stop()
	stream = second_video
	play()

func _on_video_finished():
	if playing_first:
		_play_second_video()
		_start_fallback(second_video_length)
	else:
		_go_to_next_scene()

func _start_fallback(seconds: float):
	if fallback_running:
		return

	fallback_running = true
	await get_tree().create_timer(seconds).timeout
	fallback_running = false

	# If video froze and never emitted "finished"
	if is_playing():
		_on_video_finished()

func _go_to_next_scene():
	get_tree().change_scene_to_file("res://scenes/room_4.tscn")
	AudioServer.set_bus_mute(1, false)

func _on_skip_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/room_4.tscn")
	AudioServer.set_bus_mute(1, false)
