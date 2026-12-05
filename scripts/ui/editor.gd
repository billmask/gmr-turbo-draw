extends Control

const DrawingDocument = preload("res://scripts/model/drawing_document.gd")
const PenDiagnostics = preload("res://scripts/drawing/pen_diagnostics.gd")
const CanvasView = preload("res://scripts/ui/canvas_view.gd")
var canvas: Control
var document_info: Label
var zoom_info: Label
var new_dialog: ConfirmationDialog
var width_input: LineEdit
var height_input: LineEdit
var error_label: Label
var diagnostics := PenDiagnostics.new()
var pen_info: Label
var history_info: Label
var undo_button: Button
var redo_button: Button
var brush_button: Button
var eraser_button: Button
var color_button: ColorPickerButton
var size_input: SpinBox
var opacity_input: SpinBox
var pressure_input: OptionButton

func _ready() -> void:
	Input.use_accumulated_input = false
	var app_theme := Theme.new()
	app_theme.default_font_size = 15
	theme = app_theme
	var background := ColorRect.new()
	background.color = Color("222938")
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(background)
	var margin := MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	for side in ["left", "right", "top", "bottom"]:
		margin.add_theme_constant_override("margin_" + side, 14)
	add_child(margin)
	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 12)
	margin.add_child(column)
	var header := HBoxContainer.new()
	column.add_child(header)
	var brand := label("TURBO DRAW", 22)
	brand.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	header.add_child(brand)
	header.add_child(label("ESTÚDIO 2D  /  M2", 13))
	var menus := HBoxContainer.new()
	column.add_child(menus)
	var file_menu := MenuButton.new()
	file_menu.text = "Arquivo"
	menus.add_child(file_menu)
	var popup := file_menu.get_popup()
	popup.add_item("Novo documento  ·  Ctrl+N", 0)
	popup.add_item("Salvar  ·  M3", 1)
	popup.set_item_disabled(1, true)
	popup.add_separator()
	popup.add_item("Sair", 2)
	popup.id_pressed.connect(func(id: int):
		if id == 0: show_new_document()
		elif id == 2: get_tree().quit())
	menus.add_child(button("Novo documento", show_new_document))
	menus.add_child(button("Ajustar · F", fit_canvas))
	menus.add_child(button("100% · 1", reset_canvas))
	zoom_info = label("—", 14)
	menus.add_child(zoom_info)
	var body := HBoxContainer.new()
	body.size_flags_vertical = Control.SIZE_EXPAND_FILL
	body.add_theme_constant_override("separation", 12)
	column.add_child(body)
	var tools := VBoxContainer.new()
	tools.custom_minimum_size.x = 142
	body.add_child(tools)
	tools.add_child(label("FERRAMENTAS", 13))
	brush_button = button("Pincel · B", func(): select_tool(false))
	brush_button.toggle_mode = true
	brush_button.button_pressed = true
	tools.add_child(brush_button)
	eraser_button = button("Borracha · E", func(): select_tool(true))
	eraser_button.toggle_mode = true
	tools.add_child(eraser_button)
	tools.add_child(label("Cor", 13))
	color_button = ColorPickerButton.new()
	color_button.color = Color("293b69")
	color_button.custom_minimum_size.y = 32
	color_button.color_changed.connect(func(value: Color): canvas.brush_color = value)
	tools.add_child(color_button)
	tools.add_child(label("Tamanho · px", 13))
	size_input = SpinBox.new()
	size_input.min_value = 1
	size_input.max_value = 128
	size_input.value = 20
	size_input.value_changed.connect(func(value: float): canvas.brush_size = value)
	tools.add_child(size_input)
	tools.add_child(label("Opacidade · %", 13))
	opacity_input = SpinBox.new()
	opacity_input.min_value = 0
	opacity_input.max_value = 100
	opacity_input.value = 100
	opacity_input.value_changed.connect(func(value: float): canvas.brush_opacity = value / 100.0)
	tools.add_child(opacity_input)
	tools.add_child(label("Pressão da caneta", 13))
	pressure_input = OptionButton.new()
	for mode in ["Desligada", "Tamanho", "Opacidade"]:
		pressure_input.add_item(mode)
	pressure_input.select(1)
	pressure_input.item_selected.connect(func(index: int): canvas.pressure_mode = index)
	tools.add_child(pressure_input)
	tools.add_spacer(false)
	tools.add_child(label("NAVEGAÇÃO", 13))
	tools.add_child(label("Roda: zoom\nMeio: mover\nEspaço + arrastar\nF: ajustar\n1: tamanho real", 13))
	canvas = CanvasView.new()
	canvas.name = "CanvasView"
	canvas.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	canvas.size_flags_vertical = Control.SIZE_EXPAND_FILL
	body.add_child(canvas)
	canvas.input_sample.connect(_pen_sample)
	canvas.stroke_finished.connect(diagnostics.stroke_finished)
	canvas.view_changed.connect(func(): zoom_info.text = "%d%%" % roundi(canvas.zoom * 100) if canvas.document != null else "—")
	var panel := VBoxContainer.new()
	panel.custom_minimum_size.x = 184
	body.add_child(panel)
	panel.add_child(label("DOCUMENTO", 13))
	document_info = label("Nenhum documento", 14)
	panel.add_child(document_info)
	panel.add_child(HSeparator.new())
	panel.add_child(label("HISTÓRICO", 13))
	undo_button = button("Desfazer · Ctrl+Z", undo)
	redo_button = button("Refazer · Ctrl+Y", redo)
	panel.add_child(undo_button)
	panel.add_child(redo_button)
	history_info = label("0 operações", 13)
	panel.add_child(history_info)
	panel.add_child(HSeparator.new())
	panel.add_child(label("ENTRADA DA CANETA", 13))
	pen_info = label("Mova a caneta na tela\npara ver os valores.", 12)
	panel.add_child(pen_info)
	panel.add_child(HSeparator.new())
	panel.add_child(label("CAMADAS · M3\n\nDisponível em breve", 13))
	panel.add_spacer(false)
	panel.add_child(label("ANIMAÇÃO · M4\n\nQuadros e timeline\nem breve", 13))
	column.add_child(label("Desenho livre  •  Documento em memória: salvar na M3  •  Ctrl+N: novo", 13))
	_update_history()
	if "--pen-test" in OS.get_cmdline_user_args():
		call_deferred("_start_pen_test")

func label(text: String, font_size: int) -> Label:
	var item := Label.new()
	item.text = text
	item.add_theme_font_size_override("font_size", font_size)
	return item

func button(text: String, action: Callable) -> Button:
	var item := Button.new()
	item.text = text
	item.pressed.connect(action)
	return item

func show_new_document() -> void:
	if new_dialog == null:
		_build_dialog()
	error_label.text = ""
	new_dialog.popup_centered(Vector2i(420, 280))
	width_input.grab_focus()
	width_input.select_all()

func _build_dialog() -> void:
	new_dialog = ConfirmationDialog.new()
	new_dialog.title = "Novo documento"
	new_dialog.ok_button_text = "Criar documento"
	new_dialog.cancel_button_text = "Cancelar"
	new_dialog.dialog_hide_on_ok = false
	add_child(new_dialog)
	var fields := VBoxContainer.new()
	fields.add_theme_constant_override("separation", 10)
	new_dialog.add_child(fields)
	fields.add_child(label("Dimensões em pixels · 1 a 8192", 15))
	fields.add_child(label("Largura", 14))
	width_input = LineEdit.new()
	width_input.text = "1920"
	fields.add_child(width_input)
	fields.add_child(label("Altura", 14))
	height_input = LineEdit.new()
	height_input.text = "1080"
	fields.add_child(height_input)
	error_label = label("", 14)
	error_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	error_label.custom_minimum_size = Vector2(360, 44)
	error_label.add_theme_color_override("font_color", Color("ff9a9a"))
	fields.add_child(error_label)
	new_dialog.confirmed.connect(create_document)
	width_input.text_submitted.connect(func(_text: String): height_input.grab_focus())
	height_input.text_submitted.connect(func(_text: String): create_document())

func create_document() -> void:
	var message := DrawingDocument.validation_error(width_input.text, height_input.text)
	error_label.text = message
	if not message.is_empty():
		return
	var document := DrawingDocument.new()
	document.dimensions = Vector2i(width_input.text.to_int(), height_input.text.to_int())
	if canvas.document != null:
		canvas.document.history_changed.disconnect(_update_history)
	canvas.set_document(document)
	document.history_changed.connect(_update_history)
	_update_history()
	document_info.text = "Sem título\n%d × %d px\nFundo transparente" % [document.dimensions.x, document.dimensions.y]
	new_dialog.hide()
	canvas.grab_focus()

func _unhandled_key_input(event: InputEvent) -> void:
	if not event is InputEventKey or not event.pressed or event.echo:
		return
	if new_dialog != null and new_dialog.visible:
		return
	var focus := get_viewport().gui_get_focus_owner()
	if focus is LineEdit or focus is TextEdit:
		return
	if event.ctrl_pressed and event.keycode == KEY_Z:
		if event.shift_pressed:
			redo()
		else:
			undo()
	elif event.ctrl_pressed and event.keycode == KEY_Y:
		redo()
	elif event.keycode == KEY_B and not event.ctrl_pressed and not event.alt_pressed:
		select_tool(false)
	elif event.keycode == KEY_E and not event.ctrl_pressed and not event.alt_pressed:
		select_tool(true)
	elif event.ctrl_pressed and event.keycode == KEY_N:
		show_new_document()
	elif event.keycode == KEY_F and not event.ctrl_pressed and not event.alt_pressed:
		fit_canvas()
	elif event.keycode == KEY_1 and not event.ctrl_pressed and not event.alt_pressed:
		reset_canvas()
	else:
		return
	get_viewport().set_input_as_handled()

func fit_canvas() -> void:
	canvas.fit_document()

func reset_canvas() -> void:
	canvas.actual_size()

func select_tool(erasing: bool) -> void:
	canvas.finish_stroke()
	canvas.eraser = erasing
	brush_button.button_pressed = not erasing
	eraser_button.button_pressed = erasing

func undo() -> void:
	canvas.finish_stroke()
	if canvas.document != null:
		canvas.document.undo()

func redo() -> void:
	canvas.finish_stroke()
	if canvas.document != null:
		canvas.document.redo()

func _update_history() -> void:
	var document = canvas.document
	undo_button.disabled = document == null or document.undo_stack.is_empty()
	redo_button.disabled = document == null or document.redo_stack.is_empty()
	history_info.text = "%d operações" % document.undo_stack.size() if document != null else "0 operações"

func _pen_sample(info: Dictionary) -> void:
	diagnostics.record(info)
	if info.kind == "motion":
		pen_info.text = "Pressão: %.2f\nInclinação: %.2f, %.2f\nPonta invertida: %s" % [info.pressure, info.tilt_x, info.tilt_y, "sim" if info.inverted else "não"]

func _start_pen_test() -> void:
	diagnostics.start()
	show_new_document()
	width_input.text = "1024"
	height_input.text = "768"
	create_document()
	size_input.value = 40
	print("PEN_TEST_REPORT: ", ProjectSettings.globalize_path(diagnostics.path))

func _exit_tree() -> void:
	if is_instance_valid(canvas):
		canvas.finish_stroke()
	diagnostics.save()
