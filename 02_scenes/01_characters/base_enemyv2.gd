extends Node2D

@onready var rhythmManager = $"../../rhythm_manager" # manejador de ritmo. Se implementa así para implementar la instancia específica de rhythm manager y no el archivo sin más
@onready var player = $"../player" # ídem
@onready var sprite = $enemySprite
@onready var animPlayer = $enemyAnimPlayer
@onready var attackHitbox = $enemySprite/AttackHitbox
@onready var attackDuration = $attackDurationTimer

@export var attackStartBeat: int = 5 #pulso en que se empieza a atacar

### variables usadas en el patrón de ataque
var isAttacking = false #si se está atacando ahora mismo
var attackNumber = 0 #nº de ataque dentro del patrón
var currentAttackFigure = 0 #figura cuyo timer triggereará este ataque.
###

### patrones de ataque
var basePattern = [1,1,2,1,1] # negra corchea semicorchea negra corchea semicorchea

signal attacked() # señal que se emite al atacar
signal requestTimer(requestedTimer) # pedir al rhythm_manager que se ponga un timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	rhythmManager.beat.connect(on_beat) #se recibe posición en canción
	rhythmManager.measure.connect(on_measure) #se recibe posición en compás
	rhythmManager.attackSignal.connect(trigger_attack_pattern) # se recibe señal de atacar

func squash():
	animPlayer.play("bobbing_anim")

func hit():
	emit_signal("attacked")
	attackHitbox.visible = true 
	attackDuration.start()

func trigger_attack_pattern(attackPattern = basePattern):
	#pegar
	hit()
	#calcular timer para próximo ataque
	if attackNumber < len(attackPattern):
		currentAttackFigure = attackPattern[attackNumber]
		if currentAttackFigure == 1: #negra
			emit_signal("requestTimer", "crochet")
		if currentAttackFigure == 2: #corchea
			emit_signal("requestTimer", "quaver")
		if currentAttackFigure == 3: #semicorchea
			emit_signal("requestTimer", "semiquaver")
		attackNumber +=1
	else:
		attackNumber = 0
		isAttacking = false

func _on_attack_duration_timer_timeout() -> void:
	attackHitbox.visible = false

func on_beat(currentBeat): # el _ en currentBeat es para que deje de dar por culo con la alarma de que no se llama a la variable
	if currentBeat == attackStartBeat:
		trigger_attack_pattern(basePattern) #se llama desde el inicio
		isAttacking = true
	if not isAttacking:
		squash()

func on_measure(_currentMeasure):
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass
