# coldstorage_module_tests

<p align="center"><img src=".github/readme/card.png" width="100%" alt="ColdStorage module tests for Blazium Engine"></p>

**ColdStorage:** An editor version-control provider backed by the ColdStorage client SDK, with settings in the inspector.

Main classes: `ColdStorageVCS`, `ColdStorageEditorPlugin`.

## Watch it run

<a href="https://github.com/blazium-games/blazium-assets/blob/main/Marketing/Videos/modules/module-coldstorage-walkthrough.mp4"><img src=".github/readme/results.png" width="100%" alt="The ColdStorage tests running on Blazium 0.9.83"></a>

Recorded on 2026-12-19 with the released Blazium 0.9.83 editor for Windows (Godot 4.8 line): **6 tests, 75 checks, none failing.** [Watch the walkthrough](https://github.com/blazium-games/blazium-assets/blob/main/Marketing/Videos/modules/module-coldstorage-walkthrough.mp4) (27 s). It shows the test files, the code of one test and the real run, with nothing typed by hand.

Run the same tests yourself from this folder. The [Blazium CLI](https://blazium.app/download/cli) downloads the exact editor version and gives you its path, so you test on the same build as the recording:

```bash
blazium-cli install 0.9.83
"$(blazium-cli editors path 0.9.83)" --headless --editor --path . -s run_tests.gd
```

In PowerShell:

```powershell
blazium-cli install 0.9.83
& (blazium-cli editors path 0.9.83) --headless --editor --path . -s run_tests.gd
```

To try another build, install it by version number (`blazium-cli install <version>`) and pass that number to `editors path`. `blazium-cli editors` lists what you have installed.

`--editor` is needed because the module registers editor-only classes.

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
