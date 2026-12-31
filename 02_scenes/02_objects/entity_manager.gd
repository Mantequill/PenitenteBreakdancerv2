extends Node2D

@onready var player = $player # no se puede hacer preload porque necesito referenciar la instancia concreta de jugador
@onready var parriedTimer = $playerParried
@onready var enemyAttackedTimer = $enemyAttacked
var parrying: int = 0
var enemyAttacking: int = 0
var successfulParry: bool = false

# estético
@onready var vignette = $MainCam/CanvasLy/Vignette

#sfx
@onready var failedParrySFX = $SFX/PbdAttackBadV01
@onready var successfulParrySFX = $SFX/PbdAttackGoodV01
@onready var noneParrySFX = $SFX/PbdAttackNoneV01


#####lista de enemigos
var baseEnemy = preload("res://02_scenes/01_characters/base_enemyv2.tscn")
######

var enemyAttackTime: float # momento en que atacó enemigo por última vez
var playerParryTime: float # momento en que se hizo parry por última vez
var parryTimeDifference: float # diferencia de tiempo entre el ataque y el parry

var spawningBeat: Array = [15, 30, 35] # hay que suscribir al reportBeat del rhythm manager

@onready var perfectSfx = $sounds/perfectSfx
@onready var goodSfx = $sounds/goodSfx
@onready var badSfx = $sounds/badSfx
@onready var nullSfx = $sounds/nullSfx

@export var gracePeriodSeconds = 0.2 # distancia máxima entre parry y ataque donde se considera exitoso

@onready var leftAttLoc = $leftAttackMarker # punto de spawn izquierdo
@onready var rightAttLoc = $rightAttackMarker # punto de spawn derecho
@onready var sideArray = [leftAttLoc, leftAttLoc, rightAttLoc]

signal newEnemySpawned(enemy) #se emite señal cada vez que se spawnea enemigo.

func _process(_delta):
	if enemyAttacking != 0:
		if parrying == enemyAttacking:
			successfulParry = true
		
	
func _ready() -> void:
	player.parried.connect(on_player_parried) # esta función se llama cada vez que el jugador hace parry
	spawn_enemy(baseEnemy, 2, 5) # se spawnea enemigo base en punto de spawn derecho
	spawn_enemy(baseEnemy, 1, 17)
	parriedTimer.set_wait_time(gracePeriodSeconds)

func spawn_enemy(enemyType, spawnSide, startingBeat):
	var newEnemy = enemyType.instantiate() #se instancia el tipo de enemigo
	newEnemy.position = sideArray[spawnSide].position #determinar posición de spawn
	newEnemy.side = spawnSide
	newEnemy.attackStartBeat = startingBeat
	add_child(newEnemy) #se añade a la pantalla
	newEnemy.attacked.connect(on_enemy_attacked) #se conecta su señal
	emit_signal("newEnemySpawned", newEnemy)

func on_player_parried(side):
	parrying = side
	parriedTimer.start()
	#playerParryTime = Time.get_unix_time_from_system() # tiempo actual
	#parryTimeDifference = abs(playerParryTime - enemyAttackTime) # calcular diferencia entre momento de ataque de enemigo y parry
	#if parryTimeDifference < gracePeriodSeconds: # comprobar si la diferencia es menor al tiempo de gracia
		#print("success")
	#else:
		#print("fail")
		# 
	
func on_enemy_attacked(receivedSide):
	enemyAttacking = receivedSide
	enemyAttackedTimer.start()
	#enemyAttackTime = Time.get_unix_time_from_system() #tiempo actual

func _on_player_parried_timeout() -> void:
	parrying = 0
	player.sprite.play("idle")

func _on_enemy_attacked_timeout() -> void:
	if successfulParry:
		successful_parry()
	else:

		get_hurt()
	enemyAttacking = false # enemigo deja de atacar
	successfulParry = false # como ya se hizo la comprobación se resetea esto


func successful_parry():
	print("success")
	successfulParrySFX.play()
	pass
func get_hurt():
	print("fail")
	vignette.material.set_shader_parameter("MainAlpha", 0.75)
	failedParrySFX.play()
	pass
