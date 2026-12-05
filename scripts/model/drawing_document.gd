extends Resource

signal pixels_changed(keys: Array)
signal history_changed
const TILE_SIZE := 64
const MAX_DIMENSION := 8192
const HISTORY_LIMIT := 50
const HISTORY_BYTES := 64 * 1024 * 1024
var dimensions := Vector2i(1920, 1080)
var tiles: Dictionary = {}
var undo_stack: Array[Dictionary] = []
var redo_stack: Array[Dictionary] = []
var history_bytes := 0

static func validation_error(width_text: String, height_text: String) -> String:
	if not width_text.is_valid_int() or not height_text.is_valid_int():
		return "Use números inteiros para largura e altura."
	var width := width_text.to_float()
	var height := height_text.to_float()
	if width < 1 or height < 1 or width > MAX_DIMENSION or height > MAX_DIMENSION:
		return "Cada dimensão deve estar entre 1 e %d pixels." % MAX_DIMENSION
	return ""

func contains_pixel(point: Vector2i) -> bool:
	return point.x >= 0 and point.y >= 0 and point.x < dimensions.x and point.y < dimensions.y

func get_pixel(point: Vector2i) -> Color:
	if not contains_pixel(point):
		return Color.TRANSPARENT
	var key := Vector2i(point.x / TILE_SIZE, point.y / TILE_SIZE)
	if not tiles.has(key):
		return Color.TRANSPARENT
	return tiles[key].get_pixel(point.x % TILE_SIZE, point.y % TILE_SIZE)

func apply_patch(patch: Dictionary) -> void:
	for key in patch:
		if patch[key] == null:
			tiles.erase(key)
		else:
			tiles[key] = patch[key].duplicate()
	pixels_changed.emit(patch.keys())

func record_stroke(before: Dictionary, after: Dictionary) -> void:
	if before.is_empty():
		return
	for entry in redo_stack:
		history_bytes -= entry.bytes
	redo_stack.clear()
	var cost := 0
	for patch in [before, after]:
		for image in patch.values():
			if image != null:
				cost += image.get_data().size()
	undo_stack.append({"before": before, "after": after, "bytes": cost})
	history_bytes += cost
	while undo_stack.size() > HISTORY_LIMIT or history_bytes > HISTORY_BYTES:
		history_bytes -= undo_stack.pop_front().bytes
	history_changed.emit()

func undo() -> void:
	if undo_stack.is_empty():
		return
	var entry: Dictionary = undo_stack.pop_back()
	apply_patch(entry.before)
	redo_stack.append(entry)
	history_changed.emit()

func redo() -> void:
	if redo_stack.is_empty():
		return
	var entry: Dictionary = redo_stack.pop_back()
	apply_patch(entry.after)
	undo_stack.append(entry)
	history_changed.emit()
