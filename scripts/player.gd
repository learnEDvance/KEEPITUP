
extends RigidBody2D

var grounded = false

func _ready():
	print("alive")


func _physics_process(delta: float) -> void:
	var pxdir = Input.get_axis("p1L", "p1R")
	apply_central_impulse(Vector2(pxdir * 1000, 0))

	if Input.is_action_just_pressed("p1U") and grounded:
		apply_central_impulse(Vector2(0, -30000))


func _on_body_entered(body: Node) -> void:
	if body.name == "botbound":
		grounded = true


func _on_body_exited(body: Node) -> void:
	if body.name == "botbound":
		grounded = false
