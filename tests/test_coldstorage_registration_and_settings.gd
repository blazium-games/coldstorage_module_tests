extends AutoworkTest

const COLDSTORAGE_CLASSES := [
	"ColdStorageVCS",
	"ColdStorageSettingsUI",
	"ColdStorageSettingsInspectorPlugin",
	"ColdStorageEditorPlugin",
]


func test_classdb_registration_consistency() -> void:
	var present_count := 0
	for cls in COLDSTORAGE_CLASSES:
		if ClassDB.class_exists(cls):
			present_count += 1

	assert_true(
		present_count == 0 or present_count == COLDSTORAGE_CLASSES.size(),
		"ColdStorage classes must either all be registered (editor + SDK build) or all be absent (present=%d)" % present_count
	)

	if present_count == 0:
		pending("ColdStorage module is not compiled into this build (requires editor build + ColdStorage SDK / coldstorage_path)")
		return

	assert_true(ClassDB.is_parent_class("ColdStorageVCS", "EditorVCSInterface"))
	assert_true(ClassDB.is_parent_class("ColdStorageSettingsUI", "MarginContainer"))
	assert_true(ClassDB.is_parent_class("ColdStorageSettingsInspectorPlugin", "EditorInspectorPlugin"))
	assert_true(ClassDB.is_parent_class("ColdStorageEditorPlugin", "EditorPlugin"))


func test_project_settings_defaults_and_secret_isolation() -> void:
	if not ClassDB.class_exists("ColdStorageVCS"):
		pending("ColdStorage module is not compiled into this build")
		return

	var expected_settings := [
		"blazium/coldstorage/override_editor_settings",
		"blazium/coldstorage/enabled",
		"blazium/coldstorage/autoload_on_startup",
		"blazium/coldstorage/validate_on_startup",
		"blazium/coldstorage/auto_pull",
		"blazium/coldstorage/host",
		"blazium/coldstorage/port",
		"blazium/coldstorage/use_tls",
		"blazium/coldstorage/tls_insecure",
		"blazium/coldstorage/user",
		"blazium/coldstorage/workspace",
		"blazium/coldstorage/repo",
		"blazium/coldstorage/workspace_root",
		"blazium/coldstorage/ca_file",
		"blazium/coldstorage/z_connection_controls",
	]
	for key in expected_settings:
		assert_true(ProjectSettings.has_setting(key), "Expected ProjectSetting '%s'" % key)

	assert_eq(ProjectSettings.get_setting("blazium/coldstorage/host"), "127.0.0.1")
	assert_eq(int(ProjectSettings.get_setting("blazium/coldstorage/port")), 1666)
	assert_eq(ProjectSettings.get_setting("blazium/coldstorage/workspace"), "default")
	assert_eq(ProjectSettings.get_setting("blazium/coldstorage/repo"), "default")

	# Secrets must never be stored in ProjectSettings (EditorSettings-only).
	assert_false(ProjectSettings.has_setting("blazium/coldstorage/password"), "Password must not be stored in ProjectSettings")
	assert_false(ProjectSettings.has_setting("blazium/coldstorage/ticket"), "Ticket must not be stored in ProjectSettings")
	assert_false(ProjectSettings.has_setting("blazium/coldstorage/jwt"), "JWT must not be stored in ProjectSettings")
