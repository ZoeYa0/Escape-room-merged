extends Node2D
@onready var actual_hint: Label = $ActualHint
@onready var system_answer: Sprite2D = $SystemAnswer

func _ready() -> void:
	visible = false
	
func _on_close_button_pressed() -> void:
	visible = false


func _on_show_hint_pressed() -> void:
	print("Current room:", Events.current_room)
	visible = true
	if system_answer:
		system_answer.visible = false

	match Events.current_room:
		1:#sun
			if Events.rooms["room1"]["hints"] < 3:
				Events.rooms["room1"]["hints"] += 1
			match Events.rooms["room1"]["hints"]:
				1:
					actual_hint.text = tr("HINTS_1.1")
				2:
					actual_hint.text = tr("HINTS_1.2")
				3:
					actual_hint.text = tr("HINTS_1.3")
		2:#virus
			if Events.rooms["room2"]["hints"] < 3:
				Events.rooms["room2"]["hints"] += 1
			match Events.rooms["room2"]["hints"]:
				1:
					actual_hint.text = tr("HINTS_2.1")
				2:
					actual_hint.text = tr("HINTS_2.2")
				3:
					actual_hint.text = tr("HINTS_2.3")
		3:#stickkynotes
			if Events.rooms["room3"]["hints"] < 3:
				Events.rooms["room3"]["hints"] += 1
			match Events.current_stickynote:
				null:
					actual_hint.text = tr("HINTS_3.0")
				1:
					actual_hint.text = tr("HINTS_3.1")
				2:
					actual_hint.text = tr("HINTS_3.2")
				3:
					actual_hint.text = tr("HINTS_3.3")
				4:
					actual_hint.text = tr("HINTS_3.4")
		4:#systemboard
			if Events.rooms["room4"]["hints"] < 2 and Events.room2_part2 == false:
				Events.rooms["room4"]["hints"] += 1
			elif Events.room2_part2 == true and Events.rooms["room4"]["hints"] < 4:
				Events.rooms["room4"]["hints"] += 1
			match Events.rooms["room4"]["hints"]:
				1:
					actual_hint.text = 'Aha, toch te ingewikkeld? Jullie moeten eerst het volume van de lucht berekenen die op de sensor drukt (h × b × l), voor het geval jullie de formule even kwijt waren. Vervolgens gebruiken jullie de dichtheid en het gevonden volume om de massa van de lucht te bepalen. Als laatste vullen jullie die massa in de functieformule in om de y-waarde te vinden — dat is de spanning. '
				2:
					actual_hint.text = '2.4V'
				3:
					actual_hint.text = 'De vier draadjes moeten de drukshakelaar, En-poort, comparator en zoemer verbinden. Hoe? Zoek maar zelf uit. '
				4:
					system_answer.visible = true
		5:#protein
			if Events.rooms["room5"]["hints"] < 3:
				Events.rooms["room5"]["hints"] += 1
			match Events.rooms["room5"]["hints"]:
			
				1:
					actual_hint.text = tr("HINTS_5.1")
				2:
					actual_hint.text = tr("HINTS_5.2")
				3:
					actual_hint.text = tr("HINTS_5.3")
					
