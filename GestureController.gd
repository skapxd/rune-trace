extends Node2D

@onready var line_2d: Line2D = $Line2D
@onready var label: Label = $CanvasLayer/Label

var recognizer: DollarRecognizer
var points: Array[Vector2] = []
var is_drawing: bool = false

func _ready():
	recognizer = DollarRecognizer.new()
	# Optional: Customize Line2D appearance if not set in editor
	if line_2d:
		line_2d.width = 10.0
		line_2d.default_color = Color.CYAN
		line_2d.begin_cap_mode = Line2D.LINE_CAP_ROUND
		line_2d.end_cap_mode = Line2D.LINE_CAP_ROUND
		line_2d.joint_mode = Line2D.LINE_JOINT_ROUND

func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				start_drawing(event.position)
			else:
				stop_drawing()
	elif event is InputEventMouseMotion and is_drawing:
		continue_drawing(event.position)

func start_drawing(pos: Vector2):
	is_drawing = true
	points.clear()
	line_2d.clear_points()
	add_point(pos)
	label.text = "Drawing..."

func continue_drawing(pos: Vector2):
	# Add point only if it's some distance away to avoid clutter? 
	# The recognizer resamples anyway, so raw input is fine.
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

func add_point(pos: Vector2):
	points.append(pos)
	line_2d.add_point(pos)
