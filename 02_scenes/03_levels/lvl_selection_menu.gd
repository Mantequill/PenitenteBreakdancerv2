extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	level_setup()
	connect_levels()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func level_setup():
	for i in $Levels.get_children():
		i.lvl_number = i.get_index() + 1
		i.locked = true
	$Levels.get_child(0).locked = false #activar solo nivel 1

func connect_levels():
	for i in $Levels.get_children():
		i.connect("level_selected", loadScene)
		
func loadScene(level_number: int):
	var next_level: String = "res://02_scenes/03_levels/lvl"+ str(level_number) + ".tscn"
	if FileAccess.file_exists(next_level): 
		get_tree().change_scene_to_file(next_level)
