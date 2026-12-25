extends RigidBody2D
const plrjaan=preload('res://scripts/player.gd')
func _ready() -> void:
	pass
func _process(delta: float) -> void:
	pass
func _on_body_entered(body: Node2D) -> void:
	if body.name=='botbound':
		get_tree().change_scene_to_file('res://scenes/gameover.tscn')
	if body is plrjaan:
		var plr=body as plrjaan
		apply_central_impulse(Vector2(sign(global_position.x-plr.global_position.x)*400,-	300))
func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
		state.linear_velocity=state.linear_velocity.limit_length(1000)
