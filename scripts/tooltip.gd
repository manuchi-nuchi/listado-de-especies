extends TextureRect

var opacity_tween: Tween = null
@export var fade_duration: float = 0.3
@export var tooltip: PanelContainer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	tooltip.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
	
func toogle(on: bool):
	if on:
		tooltip.show()
		tooltip.modulate.a = 0.0
		tween_opcaity(1.0)
	else:
		tooltip.modulate.a = 1.0
		await tween_opcaity(0.0).finished
		tooltip.hide()

func tween_opcaity(to: float):
	if opacity_tween:
		opacity_tween.kill()
	opacity_tween = get_tree().create_tween()
	opacity_tween.tween_property(tooltip, 'modulate:a', to, fade_duration)
	return opacity_tween
