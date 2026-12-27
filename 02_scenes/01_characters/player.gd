extends Node2D

signal parried #señal al pulsar botón de parry

@onready var animPlayer = $animPlayer
@onready var parryCooldownTimer = $parryCooldown

var isParryOnCooldown: bool = false # checkear si el parry está en cooldown
# ^^^^^^^^^^^^^^^^^^^^^ no implementado aún pero a nivel de diseño quizás se debería hacer que
# si se falla el parry, el cooldown sea mayor que si es exitoso (para no spamearlo)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void: 
	if Input.is_action_just_pressed("parry") and (isParryOnCooldown == false): #comprobar si se acaba de pulsar el botón de parry y no está en cooldown
		parry()
		isParryOnCooldown = true
		parryCooldownTimer.start()

func parry():
	animPlayer.play("Parry")
	emit_signal("parried")

func _on_parry_cooldown_timeout() -> void:
	isParryOnCooldown = false
