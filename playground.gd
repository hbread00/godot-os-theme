extends Panel

func _ready() -> void:
	var themes: Dictionary[String, Theme] = {
		"Base": preload("res://base.tres"),
		"Metro Light": preload("res://metro/light.tres"),
		"Metro Dark": preload("res://metro/dark.tres"),
		"Fluent Light": preload("res://fluent/light.tres"),
		"Fluent Dark": preload("res://fluent/dark.tres"),
		"Aqua Light": preload("res://aqua/light.tres"),
		"Aqua Dark": preload("res://aqua/dark.tres"),
		"Breeze Light": preload("res://breeze/light.tres"),
		"Breeze Dark": preload("res://breeze/dark.tres"),
		"Material Light": preload("res://material/light.tres"),
		"Material Dark": preload("res://material/dark.tres"),
		"Adwaita Light": preload("res://adwaita/light.tres"),
		"Adwaita Dark": preload("res://adwaita/dark.tres"),
	}
	if not themes.values().has(theme):
		themes["Scene theme"] = theme
	var selector: OptionButton = %Themes
	selector.clear()
	for title: String in themes:
		selector.add_item(title)
	var choices: Array[Theme] = themes.values()
	selector.select(choices.find(theme))
	selector.item_selected.connect(func(index: int) -> void: theme = choices[index])

	var slider: HSlider = %HSlider1
	slider.share(%ProgressBar1)
	slider.share(%SpinBox1)

	var menu: MenuButton = %MenuButton1
	var view: PopupMenu = %View
	view.set_item_submenu_node(3, view.get_node("Zoom"))
	for popup: PopupMenu in [menu.get_popup(), view, $DemoPopupMenu]:
		popup.index_pressed.connect(func(index: int) -> void:
			if popup.is_item_checkable(index):
				popup.toggle_item_checked(index)
		)

	var picker: ColorPicker = %ColorPicker
	for color: Color in [Color("0078d4"), Color("009e8f"), Color("ffa81f"), Color("db365c80")]:
		picker.add_preset(color)
	var list: ItemList = %ItemList1
	list.select(1)
	_fill_tree(%Tree1)


func _fill_tree(tree: Tree) -> void:
	tree.set_column_title(0, "Component")
	tree.set_column_title(1, "Visible")
	tree.set_column_title(2, "Opacity")
	tree.set_column_expand_ratio(0, 2)
	var root: TreeItem = tree.create_item()
	var groups: Dictionary[String, Array] = {
		"Controls": ["Button", "Label", "Slider"],
		"Containers": ["Panel", "Tabs"],
	}
	for group: String in groups:
		var branch: TreeItem = tree.create_item(root)
		branch.set_text(0, group)
		branch.collapsed = group == "Containers"
		for component: String in groups[group]:
			var item: TreeItem = tree.create_item(branch)
			item.set_text(0, component)
			item.set_cell_mode(1, TreeItem.CELL_MODE_CHECK)
			item.set_editable(1, true)
			item.set_checked(1, component != "Label")
			item.set_cell_mode(2, TreeItem.CELL_MODE_RANGE)
			item.set_range_config(2, 0, 100, 1)
			item.set_range(2, 75 if component == "Slider" else 100)
			item.set_suffix(2, "%")
			item.set_editable(2, true)
			if component == "Button":
				item.select(0)
