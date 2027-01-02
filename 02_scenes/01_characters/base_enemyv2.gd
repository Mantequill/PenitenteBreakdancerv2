extends Node2D

@onready var rhythmManager = $"../../rhythm_manager" # manejador de ritmo. Se implementa así para implementar la instancia específica de rhythm manager y no el archivo sin más
#@onready var player = $"../player" # ídem
@onready var sprite = $enemySprite
@onready var animPlayer = $enemyAnimPlayer
#@onready var attackHitbox = $enemySprite/AttackHitbox
#@onready var attackDuration = $attackDurationTimer
@onready var telegraphSfx = $telegraph
@onready var metronomeSfx = $metronome

@export var attackStartBeat: int = 0 #pulso en que se empieza a atacar

### variables usadas en el patrón de ataque
var attackState = 0 # 0 = no atacando; 1 = telegrafiando; 2 = atacando
var attackNumber = 0 #nº de ataque dentro del patrón
var currentAttackFigure = 0 #figura cuyo timer triggereará este ataque.
###
var side: int
### patrones de ataque
@export var basePattern = [1,1,1,1] # negra negra corchea negra negra
var attackLength = 4 #cuántos pulsos dura el ataque (se podría calcular pero no creo que merezca la pena

signal attacked(side) # señal que se emite al atacar
signal requestTimer(requestedTimer) # pedir al rhythm_manager que se ponga un timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	rhythmManager.beat.connect(on_beat) #se recibe posición en canción
	rhythmManager.measure.connect(on_measure) #se recibe posición en compás
	rhythmManager.attackSignal.connect(trigger_attack_pattern) # se recibe señal de atacar

func squash():
	pass
	#animPlayer.play("bobbing_anim")
	#sprite.play("00_idle")

func hit():
	#telegraphSfx.play()
	emit_signal("attacked", side)
	#attackDuration.start()
	sprite.play("01_attacking")
	#attackDuration.start()


func telegraph():
	sprite.play("02_telegraph")
	#attackDuration.start()
	telegraphSfx.play()
	
func trigger_attack_pattern(attackPattern = basePattern):
	
	match attackState: #esto es lo mismo que hacer una cadena de ifs
		0:
			return
		1:
			telegraph()
		2:
			hit()
	request_timer(attackPattern)

	#calcular timer para próximo ataque
func request_timer(attackPattern):
	if attackNumber < len(attackPattern):
		currentAttackFigure = attackPattern[attackNumber-1]
		if currentAttackFigure == 1: #negra
			emit_signal("requestTimer", "crochet")

		if currentAttackFigure == 2: #corchea
			emit_signal("requestTimer", "quaver")

		if currentAttackFigure == 3: #semicorchea
			emit_signal("requestTimer", "semiquaver")

		attackNumber +=1
		
		
	#if attackNumber == len(attackPattern) - 1: # en el último ataque no se manda señal
		#currentAttackFigure = attackPattern[attackNumber]
		#attackNumber +=1
	else:
		attackNumber = 0
		attackState = 0

func _on_attack_duration_timer_timeout() -> void:
	sprite.play("00_idle")

func on_beat(currentBeat): # el _ en currentBeat es para que deje de dar por culo con la alarma de que no se llama a la variable
	metronomeSfx.play()
	if currentBeat == attackStartBeat-1: 
		attackState = 1
		attackNumber = 0
		trigger_attack_pattern(basePattern) #se llama desde el inicio
	if currentBeat == attackStartBeat + attackLength - 1: 
		attackNumber = 0
		trigger_attack_pattern(basePattern) #se llama desde el inicio
		attackState = 2 #se empieza a atacar
		#squash()
	if attackState == 0:
		pass
		#squash()

func on_measure(_currentMeasure):
	pass
# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass
