extends Node

signal room_lit
signal show_crank
signal generator_powered
signal tube_clicked

var current_room := 1
var language
var is_dragging = false
var rooms = {
	"room1": {"time": 0, "wrong": 0, "hints": 0},
	"room2": {"time": 0, "wrong": 0, "hints": 0},
	"room3": {"time": 0, "wrong": 0, "hints": 0},
	"room4": {"time": 0, "wrong": 0, "hints": 0},
	"room5": {"time": 0, "wrong": 0, "hints": 0},
}
#-----------ROOM 1 sun
var puzzle_solved = false
#-----------ROOM 2 virus
var virus
var correct_sequence: Array = ['1','3','4','2']
var player_sequence: Array = []

signal reset_lights
signal lights_solved

func register_press(button_id: String) -> void:
	player_sequence.append(button_id)

	# Only check once the sequence is complete
	if player_sequence.size() < correct_sequence.size():
		return

	if player_sequence == correct_sequence:
		lights_solved.emit()
	else:
		reset_sequence()

	player_sequence.clear()

func reset_sequence() -> void:
	player_sequence.clear()
	reset_lights.emit()
	rooms["room3"]["wrong"] +=1
	

#-----------ROOM 5
var current_stickynote = null
#---------escape room 2
var room2_part2 = false
var room5_part2 = false
