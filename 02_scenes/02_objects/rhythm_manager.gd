class_name Conductor
extends Node

@onready var entityManager = $"../entityManager"

@export var bpm: int = 120 #beats per minute
@export var measures: int = 4 # tiempos por compás
@export var song: AudioStreamPlayer

signal beat(position) #reports song position in beats in every beat
signal measure(position) #reports measure (posición en el compás) de cada beat
signal attackSignal()

###
var secondsPerBeat: float
var songPosition: float = 0.0
var songPositionInBeats: int = 0
var beatsBeforeStart: int = 0
var lastReportedBeat: int = 0
var currentMeasure: int = 0
###

### figuras
var crochetDuration: float = 1 #para 60bpm. La duración exacta se calcula según el BPM en el ready
var quaverDuration: float = 0.5
var semiquaverDuration: float = 0.25
###

##input detection
var timeOffBeat: float = 0.0
var bestPossible: float = 0.0
###

@onready var figureTimer = $figure_timers/figure_timer
@onready var startTimer = $start_timer

func _ready() -> void:
	secondsPerBeat = 60.0/bpm # determinar bpm
	###
	crochetDuration = secondsPerBeat # duración negra
	quaverDuration = secondsPerBeat * 0.5 # duración corchea
	semiquaverDuration = secondsPerBeat * 0.25 # duración semicorchea
	###
	entityManager.newEnemySpawned.connect(subscribe_to_newEnemy_requests)
	
	song.play() #iniciar canción


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	songPosition = song.get_playback_position() + AudioServer.get_time_since_last_mix() #song position in seconds?
	songPosition -= AudioServer.get_output_latency() #compensar posible latencia
	songPositionInBeats = int(floor(songPosition / secondsPerBeat)) + beatsBeforeStart #flooring it makes us get last beat which we already passed
	_report_beat()

func subscribe_to_newEnemy_requests(newEnemy):
	newEnemy.requestTimer.connect(timer_request)
	
func _report_beat():
	if lastReportedBeat < songPositionInBeats: #check current beat hasn't been reported yet
		if currentMeasure > measures: #loop currentMeasure to restart compás
			currentMeasure = 1
		$debugLabel.text = "measure: " + str(currentMeasure) + "\nbeat:"+str(songPositionInBeats)
		emit_signal("beat", songPositionInBeats)
		emit_signal("measure", currentMeasure)
		lastReportedBeat = songPositionInBeats
		currentMeasure += 1

func play_with_beat_offset(num=0): # how many beats before song actually starts playing. Should default to 0
	beatsBeforeStart = num
	startTimer.wait_time = secondsPerBeat
	startTimer.start()

func play_from_beat(startingBeat, offset): # utility function. plays song from inputted beat
	song.play() #plays song
	song.seek(startingBeat * secondsPerBeat) #fast forwards song to selected beat
	beatsBeforeStart = offset
	
	currentMeasure = startingBeat % measures #aligns beats with starting beat

func _on_start_timer_timeout() -> void:
	songPositionInBeats += 1
	if songPositionInBeats < beatsBeforeStart - 1 :
		startTimer.start()
	elif songPositionInBeats == beatsBeforeStart - 1 :
		startTimer.wait_time = startTimer.wait_time - (AudioServer.get_time_to_next_mix() + AudioServer.get_output_latency())
		startTimer.start()
	else:
		song.play()
		startTimer.stop()
	_report_beat()

func timer_request(figure): #Se requestea el timer desde el enemigo.
	if figure == "crochet":
		figureTimer.set_wait_time(crochetDuration)
	if figure == "quaver":
		figureTimer.set_wait_time(quaverDuration)
	if figure == "semiquaver":
		figureTimer.set_wait_time(quaverDuration)
	
	figureTimer.start( ) 

func _on_figure_timer_timeout() -> void:
	emit_signal("attackSignal")
