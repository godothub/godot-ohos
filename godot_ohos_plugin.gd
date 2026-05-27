@tool
extends EditorPlugin

const GodotOhosExporter := preload("res://addons/godot-ohos/godot_ohos_exporter.gd")
const GodotOhosPlatform := preload("res://addons/godot-ohos/godot_ohos_platform.gd")

var _export_platform: EditorExportPlatform


func _enter_tree() -> void:
	GodotOhosExporter.register_editor_settings(get_editor_interface())
	_export_platform = GodotOhosPlatform.new(get_editor_interface())
	add_export_platform(_export_platform)
	add_tool_menu_item("godot-ohos: Export HAP", Callable(self, "_export_hap"))
	add_tool_menu_item("godot-ohos: Export and Run", Callable(self, "_export_and_run"))


func _exit_tree() -> void:
	remove_tool_menu_item("godot-ohos: Export HAP")
	remove_tool_menu_item("godot-ohos: Export and Run")
	if _export_platform != null:
		remove_export_platform(_export_platform)
		_export_platform = null


func _export_hap() -> void:
	_run_exporter(false, false)


func _export_and_run() -> void:
	_run_exporter(true, true)


func _run_exporter(install: bool, run_app: bool) -> void:
	var exporter = GodotOhosExporter.new(get_editor_interface())
	var err: Error = exporter.export_hap(install, run_app)
	if err == OK:
		print("[godot-ohos] Done.")
	else:
		push_error("[godot-ohos] Failed with error %d." % err)
