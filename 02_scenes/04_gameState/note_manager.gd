class_name NoteManager
extends Node2D

"
	- Preload de la escena
- Recibir el chart data (????)
- Indicar margen de error (bad/good/perfect)
- Preparar TODOS los enemigos antes de empezar el juego
- Detectar cuándo no quedan enemigos

Detecta el input del jugador y procesa en qué rango de timing lo ha hecho. 
Según el timing, manda a la escena/código de la nota que ejecute una función
 u otra (hit perfect, hit bad...). Se emitirá aquí el daño al jugador. 
(si no funciona aquí pasarlo a enemy.gd)
"
#signal note_hit
#signal song_finished(beat: float, hit_type: Enums.hitType, hit_error: float)

const ENEMY_SCENE = preload("res://02_scenes/01_characters/base_enemyv2.tscn")
#
const HIT_MARGIN_PERFECT = 0.05
const HIT_MARGIN_GOOD = 0.15
const HIT_MARGIN_BAD = 0.3
#

@export var chart: ChartData.Chart = ChartData.Chart.LVL1 #pillar la chart
@export var rhythm_manager: Conductor

#Array de enemigos
var _enemies: Array[Enemy] = []
var chart_data = ChartData.get_chart_data(chart) #pillar chart parte 2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	"Meter todas las notas en el array"
	
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _read_input_timing():
	var enemy := _enemies[0]

func _get_current_beat():
	return rhythm_manager.get_current_beat()
	
func _get_note_difference(note: Enemy):
	var current_beat = _get_current_beat()
	var beat_delta = current_beat - note.beat
	pass

func _finish_song():
	pass
