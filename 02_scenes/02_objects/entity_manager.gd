extends Node2D

@onready var player = $player # no se puede hacer preload porque necesito referenciar la instancia concreta de jugador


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

signal newEnemySpawned(enemy) #se emite señal cada vez que se spawnea enemigo.

func _ready() -> void:
	player.parried.connect(on_player_parried) # esta función se llama cada vez que el jugador hace parry
	spawn_enemy(baseEnemy, rightAttLoc.position) # se spawnea enemigo base en punto de spawn derecho

func spawn_enemy(enemyType, spawnPosition = Vector2(0,0) ):
	var newEnemy = enemyType.instantiate() #se instancia el tipo de enemigo
	newEnemy.position = spawnPosition #determinar posición de spawn
	add_child(newEnemy) #se añade a la pantalla
	newEnemy.attacked.connect(on_enemy_attacked) #se conecta su señal
	emit_signal("newEnemySpawned", newEnemy)

func on_player_parried():
	playerParryTime = Time.get_unix_time_from_system() # tiempo actual
	parryTimeDifference = abs(playerParryTime - enemyAttackTime) # calcular diferencia entre momento de ataque de enemigo y parry
	if parryTimeDifference < gracePeriodSeconds: # comprobar si la diferencia es menor al tiempo de gracia
		print("success")
		perfectSfx.play()
	else:
		print("fail")
		badSfx.play()
	
func on_enemy_attacked():
	enemyAttackTime = Time.get_unix_time_from_system() #tiempo actual
