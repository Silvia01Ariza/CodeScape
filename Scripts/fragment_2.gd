extends TextureRect


var dragging = false
var current_slot = ""


func _gui_input(event):

	if event is InputEventMouseButton:

		if event.button_index == MOUSE_BUTTON_LEFT:

			dragging = event.pressed


	if event is InputEventMouseMotion and dragging:

		global_position = get_global_mouse_position() - size / 2


func _process(_delta):

	if !dragging:

		check_slots()


func check_slots():

	var slots = get_tree().get_nodes_in_group("slots")


	for slot in slots:

		if get_global_rect().intersects(slot.get_global_rect()):

			global_position = slot.global_position

			current_slot = slot.name.to_lower()
