# coldstorage_module_tests

Autowork test suite for the Blazium `coldstorage` module.

## Supported Engine Branches

- `blazium_4.8`

## Running Locally

```bash
blazium --headless --editor --path . -s run_tests.gd
```

With JUnit output:

```bash
blazium --headless --editor --path . -s run_tests.gd --aw-junit=results/junit.xml
```

## Build Note

`modules/coldstorage/config.py` only enables this module for editor builds where the ColdStorage SDK (`modules/coldstorage/sdk/src/client/sdk` or `coldstorage_path=...`) is available. When built without the SDK or without editor tools, `ClassDB` registration checks verify all four ColdStorage classes are consistently absent and SDK-dependent runtime tests are marked `pending(...)`.

## Test Coverage

| Test File | Classes Covered | Key Scenarios |
|---|---|---|
| `tests/test_coldstorage_registration_and_settings.gd` | `ColdStorageVCS`, `ColdStorageSettingsUI`, `ColdStorageSettingsInspectorPlugin`, `ColdStorageEditorPlugin` | `ClassDB` registration consistency & inheritance hierarchy, `blazium/coldstorage/*` `ProjectSettings` defaults, secret isolation (`password`/`ticket`/`jwt` excluded from `ProjectSettings`) |
| `tests/test_coldstorage_vcs.gd` | `ColdStorageVCS` (`EditorVCSInterface`) | All 23 `EditorVCSInterface` bound methods, `_get_vcs_name`, `_get_branch_list`, `_get_current_branch_name`, `_get_remotes`, local `_create_remote`/`_remove_remote`, `_set_credentials`, offline `_get_previous_commits`, `_shut_down`, `pending` live `cstoraged` integration guard |
| `tests/test_coldstorage_ui_and_plugin.gd` | `ColdStorageSettingsUI`, `ColdStorageSettingsInspectorPlugin`, `ColdStorageEditorPlugin` | `ColdStorageSettingsUI` instantiation, `custom_minimum_size`, child control tree & bound callbacks, `ColdStorageSettingsInspectorPlugin` instantiation, `ColdStorageEditorPlugin` `ClassDB` method verification |
