extends Node2D

@onready var line_2d: Line2D = $Line2D
@onready var label: Label = $CanvasLayer/Label
@onready var rune_image: TextureRect = $CanvasLayer/RuneImage
@onready var rune_list: HBoxContainer = $CanvasLayer/RuneDockPanel/RuneList

var recognizer: DollarRecognizer
var points: Array[Vector2] = []
var is_drawing: bool = false

# Dictionary to map gesture names to image paths
var rune_textures: Dictionary = {
	"fire-1": "res://assets/fire-1.png",
	"wind-1": "res://assets/wind-1.png",
	"water-1": "res://assets/water-1.png",
	"rock-1": "res://assets/rock-1.png",
	"dark-1": "res://assets/dark-1.png",
	"luz-1": "res://assets/luz-1.png"
}

func _ready():
	recognizer = DollarRecognizer.new()
	if line_2d:
		line_2d.width = 10.0
		line_2d.default_color = Color.CYAN
		line_2d.begin_cap_mode = Line2D.LINE_CAP_ROUND
		line_2d.end_cap_mode = Line2D.LINE_CAP_ROUND
		line_2d.joint_mode = Line2D.LINE_JOINT_ROUND
	
	populate_rune_list()

func populate_rune_list():
	for rune_name in rune_textures:
		var path = rune_textures[rune_name]
		if ResourceLoader.exists(path):
			var texture = load(path)
			var texture_rect = TextureRect.new()
			texture_rect.texture = texture
			texture_rect.expand_mode = 2 # EXPAND_KEEP_ASPECT_CENTERED
			texture_rect.stretch_mode = 5 # STRETCH_KEEP_ASPECT_CENTERED
			texture_rect.custom_minimum_size = Vector2(80, 80)
			texture_rect.tooltip_text = rune_name
			rune_list.add_child(texture_rect)
		else:
			print("Warning: Rune texture not found for ", rune_name, " at ", path)

func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				start_drawing(event.position)
			else:
				stop_drawing()
	elif event is InputEventMouseMotion and is_drawing:
		continue_drawing(event.position)
	elif event is InputEventKey and event.pressed and event.keycode == KEY_SPACE:
		print_last_gesture_data()

func start_drawing(pos: Vector2):
	is_drawing = true
	points.clear()
	line_2d.clear_points()
	# Clear the previous result image and text
	rune_image.texture = null
	label.text = "Drawing..."
	add_point(pos)

func continue_drawing(pos: Vector2):
	if points.size() > 0 and pos.distance_to(points.back()) < 5.0:
		return
	add_point(pos)

func stop_drawing():
	if not is_drawing:
		return
	is_drawing = false
	
	if points.size() < 10:
		label.text = "Too short."
		return

	var result = recognizer.recognize(points)
	var accuracy = int(result.Score * 100)
	
	label.text = "Shape: %s\nAccuracy: %d%%" % [result.Name, accuracy]
	
	# Display the image if it exists
	if accuracy > 70: # Only show if reasonably accurate
		show_rune_image(result.Name)

func show_rune_image(gesture_name: String):
	if rune_textures.has(gesture_name):
		var path = rune_textures[gesture_name]
		if ResourceLoader.exists(path):
			var texture = load(path)
			rune_image.texture = texture
		else:
			print("Image not found at: ", path)

func add_point(pos: Vector2):
	points.append(pos)
	line_2d.add_point(pos)

func print_last_gesture_data():
	if points.is_empty():
		print("Dibuja algo primero.")
		return
	
	var sb = PackedStringArray()
	for p in points:
		sb.append("Vector2(%.1f,%.1f)" % [p.x, p.y])
	
	var data_str = ",".join(sb)
	print("\n--- COPIA Y PEGA ESTO EN load_built_in_gestures() ---")
	print('add_gesture("NOMBRE_DE_TU_RUNA", [%s])' % data_str)
	print("-----------------------------------------------------\n")
