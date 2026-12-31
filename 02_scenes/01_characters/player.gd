extends Node2D

signal parried(direction) #señal al pulsar botón de parry
@onready var sprite = $sprites
@onready var animPlayer = $animPlayer
@onready var parryCooldownTimer = $parryCooldown

var isParryOnCooldown: bool = false # checkear si el parry está en cooldown
# ^^^^^^^^^^^^^^^^^^^^^ no implementado aún pero a nivel de diseño quizás se debería hacer que
# si se falla el parry, el cooldown sea mayor que si es exitoso (para no spamearlo)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void: 
	if Input.is_action_just_pressed("parry_left") and (isParryOnCooldown == false): #comprobar si se acaba de pulsar el botón de parry y no está en cooldown
		parry(1)
		sprite.play("left")
		
		isParryOnCooldown = true
		parryCooldownTimer.start()
		
	if Input.is_action_just_pressed("parry_right") and (isParryOnCooldown == false): #comprobar si se acaba de pulsar el botón de parry y no está en cooldown
		parry(2)
		sprite.play("right")
		
		isParryOnCooldown = true
		parryCooldownTimer.start()

func parry(direction):
	animPlayer.play("Parry")
	emit_signal("parried", direction)

func _on_parry_cooldown_timeout() -> void:
	isParryOnCooldown = false
