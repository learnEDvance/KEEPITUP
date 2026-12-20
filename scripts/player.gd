extends RigidBody2D

@export var plr_id: int=1
@export var Lk:StringName='p1L'
@export var Rk:StringName='p1R'
@export var Uk:StringName='p1U'
@export var texture:Texture2D
var grounded = false

func _ready():
	$Sprite2D.texture=texture
	print("alive")

func _physics_process(delta: float) -> void:
	var pxdir = Input.get_axis(Lk, Rk)
	apply_central_impulse(Vector2(pxdir * 1000, 0))

	if Input.is_action_just_pressed(Uk) and grounded:
		apply_central_impulse(Vector2(0, -30000))


func _on_body_entered(body: Node) -> void:
	if body.name == "botbound":
		grounded = true


func _on_body_exited(body: Node) -> void:
	if body.name == "botbound":
		grounded = false
