class_name Conductor #necesario ponerle su propia clase para luego referencias
extends Node

@export var is_paused: bool = false #para menú de pausa

@export_group("Song params") #Parámetros que cambian en cada canción
@export var bpm: float = 120
@export var song_offset: int = 0
@export var song: AudioStreamPlayer

var is_playing: bool = false

#
var songPosition: float = 0.0
var songPositionInBeats: int = 0
var secondsPerBeat: float = 60.0/bpm # determinar bpm
#

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	##songPosition = song.get_playback_position() + AudioServer.get_time_since_last_mix() #song position in seconds?
	#songPosition -= AudioServer.get_output_latency() #compensar posible latencia
	#songPositionInBeats = int(floor(songPosition / secondsPerBeat)) + song_offset #flooring it makes us get last beat which we already passed

func _play(): #al comenzar
	song.play()
	is_playing = true
	
func _stop():
	song.stop()
	is_playing = false

"NO TERMINADO :(("
func _get_current_beat(): #necesario para la pausa blablabla
	pass
	
