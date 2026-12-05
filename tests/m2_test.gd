extends "res://tests/m1_test.gd"

const Stroke = preload("res://scripts/drawing/stroke.gd")

func paint(document: Resource, from: Vector2, to: Vector2, color := Color.RED, diameter := 10.0, opacity := 1.0, erase := false, mode := 0, pressure := 1.0) -> void:
	var stroke := Stroke.new(document, from, color, diameter, opacity, erase, mode)
	stroke.add_point(to, pressure, true)
	stroke.finish()

func fresh(width := 256, height := 128) -> Resource:
	var document := Document.new()
	document.dimensions = Vector2i(width, height)
	return document

func same_color(actual: Color, expected: Color) -> bool:
	return absf(actual.r - expected.r) < 0.01 and absf(actual.g - expected.g) < 0.01 and absf(actual.b - expected.b) < 0.01 and absf(actual.a - expected.a) < 0.01

func point_on_canvas(point: Vector2) -> Vector2:
	return app.canvas.global_position + app.canvas.offset + point * app.canvas.zoom

func motion(point: Vector2, pressure := 0.0, tilt := Vector2.ZERO, inverted := false, contact := true) -> void:
	var event := InputEventMouseMotion.new()
	event.position = point_on_canvas(point)
	event.global_position = event.position
	event.relative = Vector2(1, 0)
	event.button_mask = MOUSE_BUTTON_MASK_LEFT if contact else 0
	event.pressure = pressure
	event.tilt = tilt
	event.pen_inverted = inverted
	Input.parse_input_event(event)

func gesture(from: Vector2, to: Vector2, pressure := 0.0, inverted := false) -> void:
	motion(from, 0, Vector2.ZERO, inverted, false)
	mouse_event(point_on_canvas(from), MOUSE_BUTTON_LEFT)
	motion(to, pressure, Vector2.ZERO, inverted)
	mouse_event(point_on_canvas(to), MOUSE_BUTTON_LEFT, false)

func run() -> void:
	Input.use_accumulated_input = false
	await resize_window(Vector2i(1280, 800))
	var document := fresh()
	check(document.tiles.is_empty(), "Documento novo não aloca imagem inteira")
	paint(document, Vector2(10, 20), Vector2(230, 20), Color.RED, 10, 0.5)
	check(same_color(document.get_pixel(Vector2i(120, 20)), Color(1, 0, 0, 0.5)), "Cor e opacidade no centro do traço")
	var continuous := true
	for x in range(10, 231):
		continuous = continuous and document.get_pixel(Vector2i(x, 20)).a > 0.49
	check(continuous, "Movimento rápido sem buracos entre amostras")
	check(document.get_pixel(Vector2i(120, 25)).a == 0, "Diâmetro respeitado fora do pincel")
	check(document.undo_stack.size() == 1, "Um traço rápido cria uma operação")
	var sparse := fresh()
	var dense := fresh()
	paint(sparse, Vector2(20, 20), Vector2(100, 20), Color.BLUE, 12, 0.4)
	var dense_stroke := Stroke.new(dense, Vector2(20, 20), Color.BLUE, 12, 0.4, false, 0)
	for x in range(20, 101):
		dense_stroke.add_point(Vector2(x, 20), 1, x == 20)
	dense_stroke.finish()
	check(same_color(sparse.get_pixel(Vector2i(60, 20)), dense.get_pixel(Vector2i(60, 20))), "Opacidade uniforme independe da frequência de eventos")
	paint(document, Vector2(120, 20), Vector2(120, 20), Color.WHITE, 6, 0.5, true)
	check(absf(document.get_pixel(Vector2i(120, 20)).a - 0.25) < 0.01, "Borracha parcial reduz alfa")
	check(document.get_pixel(Vector2i(120, 20)).r > 0.99, "Borracha não pinta fundo branco")
	paint(document, Vector2(120, 20), Vector2(120, 20), Color.WHITE, 6, 1, true)
	check(document.get_pixel(Vector2i(120, 20)).a == 0, "Borracha total restaura transparência")
	document.undo()
	check(absf(document.get_pixel(Vector2i(120, 20)).a - 0.25) < 0.01, "Desfazer borracha restaura alfa anterior")
	document.redo()
	check(document.get_pixel(Vector2i(120, 20)).a == 0, "Refazer borracha restaura remoção")
	var blend := fresh()
	paint(blend, Vector2(63, 30), Vector2(70, 30), Color.RED, 10, 0.5)
	paint(blend, Vector2(63, 30), Vector2(70, 30), Color.BLUE, 10, 0.5)
	check(same_color(blend.get_pixel(Vector2i(64, 30)), Color(1.0 / 3, 0, 2.0 / 3, 0.75)), "Traços distintos compõem cores e alfa")
	check(same_color(blend.get_pixel(Vector2i(63, 30)), blend.get_pixel(Vector2i(64, 30))), "Traço contínuo cruza limite entre blocos")
	var edge := fresh(70, 70)
	paint(edge, Vector2(-1000, 0), Vector2(10000, 0), Color.GREEN, 20)
	check(edge.get_pixel(Vector2i(0, 0)).a > 0.99 and edge.get_pixel(Vector2i(69, 0)).a > 0.99, "Traço enorme recortado nas bordas")
	var outside_clean := true
	for tile_key in edge.tiles:
		var image: Image = edge.tiles[tile_key]
		for y in range(Document.TILE_SIZE):
			for x in range(Document.TILE_SIZE):
				var absolute: Vector2i = tile_key * Document.TILE_SIZE + Vector2i(x, y)
				if not edge.contains_pixel(absolute):
					outside_clean = outside_clean and image.get_pixel(x, y).a == 0
	check(outside_clean, "Nenhum pixel gravado fora da página, inclusive último bloco parcial")
	var empty := fresh()
	paint(empty, Vector2(-100, -100), Vector2(-50, -50))
	check(empty.tiles.is_empty() and empty.undo_stack.is_empty(), "Traço inteiramente externo não aloca pixels nem histórico")
	paint(empty, Vector2(10, 10), Vector2(10, 10), Color.WHITE, 10, 1, true)
	check(empty.tiles.is_empty() and empty.undo_stack.is_empty(), "Apagar vazio é operação sem alteração")
	paint(empty, Vector2(10, 10), Vector2(10, 10), Color.RED, 10, 0)
	check(empty.tiles.is_empty() and empty.undo_stack.is_empty(), "Opacidade zero não altera documento")
	paint(empty, Vector2(10, 10), Vector2(10, 10))
	check(empty.get_pixel(Vector2i(10, 10)).a > 0.99, "Clique curto produz ponto")
	empty.undo()
	check(empty.tiles.is_empty(), "Desfazer primeiro traço libera os blocos")
	empty.redo()
	check(empty.get_pixel(Vector2i(10, 10)).r > 0.99, "Refazer restaura exatamente o ponto")
	empty.undo()
	paint(empty, Vector2(30, 30), Vector2(30, 30), Color.BLUE)
	check(empty.redo_stack.is_empty(), "Nova edição elimina futuro descartado")
	var capped := fresh()
	for i in range(55):
		paint(capped, Vector2(10, 10), Vector2(10, 10), Color.RED if i % 2 == 0 else Color.BLUE)
	check(capped.undo_stack.size() == Document.HISTORY_LIMIT, "Histórico limitado a 50 traços")
	check(capped.history_bytes <= Document.HISTORY_BYTES, "Memória do histórico respeita orçamento")
	for i in range(60):
		capped.undo()
	check(capped.undo_stack.is_empty() and capped.redo_stack.size() == 50, "Desfazer para no limite disponível")
	for i in range(60):
		capped.redo()
	check(capped.undo_stack.size() == 50 and capped.redo_stack.is_empty(), "Refazer para no último estado")
	# Exercise byte eviction independently of count eviction with >64 MiB patches.
	var budget := fresh()
	var before: Dictionary = {}
	var after: Dictionary = {}
	var tile := Image.create(64, 64, false, Image.FORMAT_RGBA8)
	for i in range(2049):
		before[Vector2i(i, 0)] = tile
		after[Vector2i(i, 0)] = tile
	budget.record_stroke(before, after)
	check(budget.undo_stack.is_empty() and budget.history_bytes == 0, "Traço maior que orçamento não mantém histórico acima de 64 MiB")
	var pressure_doc := fresh()
	paint(pressure_doc, Vector2(30, 30), Vector2(30, 30), Color.BLACK, 40, 1, false, 1, 0.2)
	paint(pressure_doc, Vector2(90, 30), Vector2(90, 30), Color.BLACK, 40, 1, false, 1, 0.8)
	check(pressure_doc.get_pixel(Vector2i(30, 40)).a == 0 and pressure_doc.get_pixel(Vector2i(90, 40)).a > 0.99, "Pressão varia o tamanho")
	paint(pressure_doc, Vector2(30, 80), Vector2(30, 80), Color.BLACK, 20, 1, false, 2, 0.2)
	paint(pressure_doc, Vector2(90, 80), Vector2(90, 80), Color.BLACK, 20, 1, false, 2, 0.8)
	check(absf(pressure_doc.get_pixel(Vector2i(30, 80)).a - 0.2) < 0.01 and absf(pressure_doc.get_pixel(Vector2i(90, 80)).a - 0.8) < 0.01, "Pressão varia a opacidade")
	paint(pressure_doc, Vector2(150, 30), Vector2(150, 30), Color.BLACK, 20, 1, false, 0, 0.1)
	check(pressure_doc.get_pixel(Vector2i(150, 37)).a > 0.99, "Pressão desligada usa tamanho completo")

	app = load("res://scenes/main.tscn").instantiate()
	stage.add_child(app)
	await process_frame
	await process_frame
	check(not app.diagnostics.enabled, "Sessão comum não grava telemetria")
	await key(KEY_N, true)
	app.width_input.text = "512"
	app.height_input.text = "384"
	await key(KEY_TAB)
	await key(KEY_ENTER)
	var canvas = app.canvas
	canvas.actual_size()
	var active = canvas.document
	app.pressure_input.select(0)
	app.pressure_input.item_selected.emit(0)
	app.color_button.color = Color.RED
	app.color_button.color_changed.emit(Color.RED)
	app.size_input.value = 16
	app.opacity_input.value = 60
	gesture(Vector2(20, 30), Vector2(200, 30))
	check(same_color(active.get_pixel(Vector2i(100, 30)), Color(1, 0, 0, 0.6)), "Controles de cor, tamanho e opacidade chegam ao traço via eventos")
	check(active.undo_stack.size() == 1 and not app.undo_button.disabled, "Gesto inteiro atualiza um item e botão Desfazer")
	await key(KEY_Z, true)
	check(active.get_pixel(Vector2i(100, 30)).a == 0 and not app.redo_button.disabled, "Ctrl+Z desfaz via interface")
	await key(KEY_Y, true)
	check(absf(active.get_pixel(Vector2i(100, 30)).a - 0.6) < 0.01, "Ctrl+Y refaz via interface")
	await key(KEY_Z, true)
	await key(KEY_Z, true, true)
	check(absf(active.get_pixel(Vector2i(100, 30)).a - 0.6) < 0.01, "Ctrl+Shift+Z também refaz")
	await key(KEY_E)
	check(canvas.eraser and app.eraser_button.button_pressed, "E seleciona borracha")
	app.opacity_input.value = 100
	gesture(Vector2(100, 30), Vector2(120, 30))
	check(active.get_pixel(Vector2i(110, 30)).a == 0, "Borracha selecionada remove pixels por evento")
	app.undo_button.pressed.emit()
	check(absf(active.get_pixel(Vector2i(110, 30)).a - 0.6) < 0.01, "Botão Desfazer restaura traço")
	await key(KEY_B)
	check(not canvas.eraser and app.brush_button.button_pressed, "B seleciona pincel")
	app.color_button.color = Color.BLUE
	app.color_button.color_changed.emit(Color.BLUE)
	gesture(Vector2(20, 60), Vector2(200, 60))
	check(active.redo_stack.is_empty() and app.redo_button.disabled, "Nova edição via interface descarta redo")
	var count: int = active.undo_stack.size()
	var start_position := Vector2(20, 100)
	mouse_event(point_on_canvas(start_position), MOUSE_BUTTON_MIDDLE)
	var pan_event := InputEventMouseMotion.new()
	pan_event.position = point_on_canvas(start_position) + Vector2(20, 10)
	pan_event.relative = Vector2(20, 10)
	pan_event.button_mask = MOUSE_BUTTON_MASK_MIDDLE
	Input.parse_input_event(pan_event)
	mouse_event(pan_event.position, MOUSE_BUTTON_MIDDLE, false)
	check(active.undo_stack.size() == count, "Pan com meio não cria traço")
	canvas.actual_size()
	# An interrupted gesture is committed once and cannot continue after focus loss.
	mouse_event(point_on_canvas(Vector2(200, 120)), MOUSE_BUTTON_LEFT)
	motion(Vector2(230, 120))
	canvas.notification(NOTIFICATION_APPLICATION_FOCUS_OUT)
	check(canvas.stroke == null and active.undo_stack.size() == count + 1, "Perda de foco encerra um único traço")
	mouse_event(point_on_canvas(Vector2(230, 120)), MOUSE_BUTTON_LEFT, false)
	check(active.undo_stack.size() == count + 1, "Soltar após interrupção não duplica histórico")
	count = active.undo_stack.size()
	var button_center: Vector2 = app.eraser_button.global_position + app.eraser_button.size / 2
	mouse_event(button_center, MOUSE_BUTTON_LEFT)
	mouse_event(button_center, MOUSE_BUTTON_LEFT, false)
	check(active.undo_stack.size() == count, "Clicar em ferramenta não desenha")
	app.select_tool(false)
	gesture(Vector2(500, 100), Vector2(900, 100))
	check(active.get_pixel(Vector2i(511, 100)).a > 0.99 and canvas.stroke == null, "Traço termina além da tela e respeita borda da página")
	app.pressure_input.select(1)
	app.pressure_input.item_selected.emit(1)
	app.size_input.value = 40
	gesture(Vector2(30, 160), Vector2(60, 160), 0.2)
	gesture(Vector2(120, 160), Vector2(150, 160), 0.8)
	check(active.get_pixel(Vector2i(45, 170)).a == 0 and active.get_pixel(Vector2i(135, 170)).a > 0.99, "Pressão sintética do Godot controla diâmetro")
	app.pressure_input.select(2)
	app.pressure_input.item_selected.emit(2)
	gesture(Vector2(30, 230), Vector2(60, 230), 0.25)
	check(absf(active.get_pixel(Vector2i(45, 230)).a - 0.25) < 0.01, "Pressão sintética do Godot controla opacidade")
	app.pressure_input.select(0)
	app.pressure_input.item_selected.emit(0)
	gesture(Vector2(230, 230), Vector2(260, 230), 0.1)
	check(active.get_pixel(Vector2i(245, 230)).a > 0.99, "Desligar pressão ignora força sintética")
	gesture(Vector2(230, 230), Vector2(260, 230), 0.8, true)
	check(active.get_pixel(Vector2i(245, 230)).a == 0 and not canvas.eraser, "Ponta invertida usa borracha sem mudar ferramenta selecionada")
	gesture(Vector2(300, 230), Vector2(330, 230))
	mouse_event(point_on_canvas(Vector2(300, 230)), MOUSE_BUTTON_RIGHT)
	mouse_event(point_on_canvas(Vector2(300, 230)), MOUSE_BUTTON_LEFT)
	motion(Vector2(330, 230))
	mouse_event(point_on_canvas(Vector2(330, 230)), MOUSE_BUTTON_LEFT, false)
	mouse_event(point_on_canvas(Vector2(330, 230)), MOUSE_BUTTON_RIGHT, false)
	check(active.get_pixel(Vector2i(315, 230)).a == 0, "Botão lateral mapeado para direito permite apagar temporariamente")
	mouse_event(point_on_canvas(Vector2(350, 300)), MOUSE_BUTTON_LEFT)
	motion(Vector2(350, 300), 0.5, Vector2(0.2, -0.4))
	mouse_event(point_on_canvas(Vector2(350, 300)), MOUSE_BUTTON_LEFT, false)
	await process_frame
	check("0.20, -0.40" in app.pen_info.text, "Diagnóstico apresenta inclinação fornecida pelo sistema")
	app.color_button.color = Color("3187bf")
	app.color_button.color_changed.emit(Color("3187bf"))
	gesture(Vector2(30, 300), Vector2(300, 300))
	await process_frame
	await capture("m2-drawing.png")
	await resize_window(Vector2i(960, 640))
	await process_frame
	await process_frame
	check(canvas.size.x >= 480 and canvas.size.y >= 400, "Interface M2 cabe em 960×640")
	canvas.fit_document()
	await process_frame
	await capture("m2-minimum.png")
	print("RESULT M2: %d checks, %d failures" % [checks, failures])
	app.queue_free()
	await process_frame
	quit(0 if failures == 0 else 1)
