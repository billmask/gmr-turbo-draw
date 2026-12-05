extends RefCounted

var enabled := false
var report: Dictionary = {}
var path := "user://pen-test.json"

func start() -> void:
	enabled = true
	if not OS.get_environment("TURBO_DRAW_PEN_REPORT").is_empty():
		path = OS.get_environment("TURBO_DRAW_PEN_REPORT")
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(path).get_base_dir())
	report = {
		"source": "application input; physical session requested by --pen-test",
		"device_model_user_reported": OS.get_environment("TURBO_DRAW_PEN_DEVICE"),
		"godot": Engine.get_version_info().string,
		"system": OS.get_name(),
		"distribution": OS.get_distribution_name(),
		"display": DisplayServer.get_name(),
		"started_utc": Time.get_datetime_string_from_system(true),
		"motion_count": 0, "contact_motion_count": 0,
		"positive_pressure_min": 1.0, "pressure_max": 0.0,
		"pressure_values": {}, "tilt_seen": false, "inverted_seen": false,
		"buttons": {}, "strokes_finished": 0, "samples": []
	}
	save()

func record(info: Dictionary) -> void:
	if not enabled:
		return
	var sample := info.duplicate()
	sample["elapsed_ms"] = Time.get_ticks_msec()
	if sample.kind == "motion":
		report.motion_count += 1
		if sample.contact:
			report.contact_motion_count += 1
			var pressure: float = sample.pressure
			report.pressure_max = maxf(report.pressure_max, pressure)
			if pressure > 0:
				report.positive_pressure_min = minf(report.positive_pressure_min, pressure)
				report.pressure_values[str(snappedf(pressure, 0.01))] = true
		report.tilt_seen = report.tilt_seen or sample.tilt_x != 0 or sample.tilt_y != 0
		report.inverted_seen = report.inverted_seen or sample.inverted
	else:
		report.buttons[str(sample.button)] = true
	if report.samples.size() < 4096:
		report.samples.append(sample)

func stroke_finished() -> void:
	if enabled:
		report.strokes_finished += 1
		save()

func save() -> Error:
	if not enabled:
		return OK
	report["updated_utc"] = Time.get_datetime_string_from_system(true)
	var file := FileAccess.open(path, FileAccess.WRITE)
	if file == null:
		return FileAccess.get_open_error()
	file.store_string(JSON.stringify(report, "\t"))
	return OK
