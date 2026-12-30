@tool
extends TextureButton

signal level_selected

@export var lvl_number: int = 0
@export var locked: bool = true:
	set(value):
		locked = value
		level_disabled() if locked else level_enabled()

func level_disabled() -> void: #nivel bloqueado
	level_update(true)
	
func level_enabled() -> void: #nivel desbloqueado
	level_update(false)

func level_update(value: bool) -> void: #Actualizar de locked a unlocked (o viceversa si hace falta)
	disabled = value
	$LvlNumber.visible = not value

func _on_pressed() -> void:
	level_selected.emit(lvl_number)
	print("Nivel ", lvl_number, " seleccionado")
	pass # Replace with function body.
