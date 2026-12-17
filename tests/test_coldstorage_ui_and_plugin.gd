extends AutoworkTest


func test_settings_ui_instantiation_and_layout() -> void:
	if not ClassDB.class_exists("ColdStorageSettingsUI"):
		pending("ColdStorageSettingsUI is not compiled into this build (requires editor build + ColdStorage SDK)")
		return

	var ui = ClassDB.instantiate("ColdStorageSettingsUI")
	assert_not_null(ui, "ColdStorageSettingsUI should instantiate")
	assert_is(ui, "MarginContainer")
	assert_eq(ui.custom_minimum_size, Vector2(0, 220))

	add_child_autofree(ui)
	assert_gt(ui.get_child_count(), 0, "ColdStorageSettingsUI should build child settings controls")

	for m in ["_on_connect", "_on_disconnect", "_on_test", "_on_save", "_on_async_complete"]:
		assert_has_method(ui, m, "ColdStorageSettingsUI should bind '%s'" % m)


func test_settings_inspector_plugin_and_editor_plugin_bindings() -> void:
	if not ClassDB.class_exists("ColdStorageSettingsInspectorPlugin") or not ClassDB.class_exists("ColdStorageEditorPlugin"):
		pending("ColdStorage editor plugins are not compiled into this build")
		return

	var inspector_plugin = ClassDB.instantiate("ColdStorageSettingsInspectorPlugin")
	assert_not_null(inspector_plugin)
	assert_is(inspector_plugin, "EditorInspectorPlugin")

	# Verify ColdStorageEditorPlugin bindings via ClassDB without clobbering the active EditorPlugin singleton.
	assert_true(ClassDB.is_parent_class("ColdStorageEditorPlugin", "EditorPlugin"))
	assert_true(ClassDB.class_has_method("ColdStorageEditorPlugin", "_show_configuration_dialog"))
	assert_true(ClassDB.class_has_method("ColdStorageEditorPlugin", "_poll_runtime"))
	assert_true(ClassDB.class_has_method("ColdStorageEditorPlugin", "_on_async_complete"))
