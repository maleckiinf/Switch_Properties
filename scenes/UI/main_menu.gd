extends Node2D

var speed_rotation_cube = 0.1
var levels_visible := false
var sound_slider := false

var master_index := AudioServer.get_bus_index("Master")
@export var sound_value = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Box.rotate_y(speed_rotation_cube * delta)
	
	if $Button_manager/Sound_Slider.value != sound_value:
		sound_value = $Button_manager/Sound_Slider.value
		AudioServer.set_bus_volume_db(master_index, sound_value)
		$AudioStreamPlayer3D.play()
		print("change")
	

func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/levels/level_01.tscn")


func _on_levels_pressed() -> void:
	levels_visible = !levels_visible
	levels_show_hide()
	
	sound_slider = false
	
	sound_slider_show_hide()
	


func _on_options_pressed() -> void:
	levels_visible = false
	levels_show_hide()
	
	sound_slider = !sound_slider
	sound_slider_show_hide()
	
	
	
	
	
	print($Button_manager/Sound_Slider.value)
	print(AudioServer.get_bus_volume_db(master_index))
	#var value = db_to_linear(AudioServer.get_bus_volume_db(master_index))
	


func _on_quit_pressed() -> void:
	get_tree().quit()
	

func sound_slider_show_hide():
	
	if sound_slider:
		$Button_manager/Sound_Label.show()
		$Button_manager/Sound_Slider.show()
	else:
		$Button_manager/Sound_Label.hide()
		$Button_manager/Sound_Slider.hide()


func levels_show_hide():
	
	if levels_visible:
		$Button_manager/Levels_1_4.show()
		$Button_manager/Levels_5_8.show()
	else:
		$Button_manager/Levels_1_4.hide()
		$Button_manager/Levels_5_8.hide()
	


func _on__pressed( lvl: int) -> void:
	
	get_tree().change_scene_to_file("res://scenes/levels/level_0"+ str(lvl) + ".tscn")
