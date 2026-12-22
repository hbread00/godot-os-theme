extends Panel

const THEMES: Array[Array] = [
	[null, preload("res://base.tres")],
	[preload("res://metro/light.tres"), preload("res://metro/dark.tres")],
	[preload("res://fluent/light.tres"), preload("res://fluent/dark.tres")],
	[preload("res://aqua/light.tres"), preload("res://aqua/dark.tres")],
	[preload("res://breeze/light.tres"), preload("res://breeze/dark.tres")],
	[preload("res://material/light.tres"), preload("res://material/dark.tres")],
	[preload("res://adwaita/light.tres"), preload("res://adwaita/dark.tres")],
]


func _ready() -> void:
	_update_theme()
	%File.set_item_submenu_node(1, %File.get_node("Recent"))
	var menu: PopupMenu = %Menu.get_popup()
	menu.index_pressed.connect(menu.toggle_item_checked)
	for hex: String in ["#ff0000", "#ff7f00", "#ffff00", "#00ff00", "#00ffff", "#0000ff", "#8b00ff"]:
		%Picker.add_preset(Color(hex))
	_fill_tree(%Layers)


func _update_theme() -> void:
	theme = THEMES[%Themes.selected][int(%Dark.button_pressed)]
	if theme == null:
		%WindowPanel.remove_theme_stylebox_override("panel")
		%Close.icon = null
		return
	%WindowPanel.add_theme_stylebox_override("panel", theme.get_stylebox("panel", "PopupDialog"))
	%Close.icon = theme.get_icon("close", "Icons")


func _fill_tree(tree: Tree) -> void:
	tree.set_column_title(0, "Layer")
	tree.set_column_title(1, "On")
	tree.set_column_title(2, "Opacity")
	tree.set_column_expand_ratio(0, 3)
	tree.set_column_expand_ratio(2, 2)
	var root: TreeItem = tree.create_item()
	var group: TreeItem = tree.create_item(root)
	group.set_text(0, "Art")
	for layer: String in ["Ink", "Fill", "Glow"]:
		var item: TreeItem = tree.create_item(group)
		item.set_text(0, layer)
		item.set_cell_mode(1, TreeItem.CELL_MODE_CHECK)
		item.set_checked(1, layer != "Glow")
		item.set_editable(1, true)
		item.set_cell_mode(2, TreeItem.CELL_MODE_RANGE)
		item.set_range_config(2, 0, 100, 1)
		item.set_range(2, 60 if layer == "Glow" else 100)
		item.set_suffix(2, "%")
		item.set_editable(2, true)
		if layer == "Fill":
			item.select(0)
