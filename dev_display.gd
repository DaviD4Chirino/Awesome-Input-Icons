extends Control

@onready var grid = %GridContainer

func _ready() -> void:
	randomize_icons()


func randomize_icons() -> void:
	var folders := [
		'res://assets/icons/playstation',
		'res://assets/icons/xbox',
		'res://assets/icons/keyboard_and_mouse',
	]
	var all_icons: Array[String] = []
	# GDScript is messing with me
	for path in folders:
		var icons := ResourceLoader.list_directory(path)
		for icon in icons:
			all_icons.append(
				'%s/%s' % [path, icon]
			)
	for child in grid.get_children():
		var tex_rect := child as TextureRect
		tex_rect.texture = ResourceLoader.load(all_icons.pick_random())

	await RenderingServer.frame_post_draw
	take_screenshot(Vector2i(1920, 1080))

func take_screenshot(target_size: Vector2i) -> void:
	var window: Window = get_window()
	var original_size: Vector2i = window.size
	window.size = target_size
	await RenderingServer.frame_post_draw
	var img: Image = get_viewport().get_texture().get_image()
	img.save_png("res://screenshot2.png")
	window.size = original_size
