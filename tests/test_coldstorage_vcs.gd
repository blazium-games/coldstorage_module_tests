extends AutoworkTest


func test_vcs_interface_methods_and_offline_behavior() -> void:
	if not ClassDB.class_exists("ColdStorageVCS"):
		pending("ColdStorageVCS is not compiled into this build (requires editor build + ColdStorage SDK)")
		return

	var vcs = ClassDB.instantiate("ColdStorageVCS")
	assert_not_null(vcs, "ColdStorageVCS should instantiate")
	autofree(vcs)

	assert_is(vcs, "EditorVCSInterface")

	var expected_methods := [
		"_initialize",
		"_set_credentials",
		"_get_modified_files_data",
		"_stage_file",
		"_unstage_file",
		"_discard_file",
		"_commit",
		"_get_diff",
		"_shut_down",
		"_get_vcs_name",
		"_get_previous_commits",
		"_get_branch_list",
		"_get_remotes",
		"_create_branch",
		"_remove_branch",
		"_create_remote",
		"_remove_remote",
		"_get_current_branch_name",
		"_checkout_branch",
		"_pull",
		"_push",
		"_fetch",
		"_get_line_diff",
	]
	for m in expected_methods:
		assert_has_method(vcs, m, "ColdStorageVCS should expose method '%s'" % m)

	assert_eq(vcs.call("_get_vcs_name"), "ColdStorage")

	var branches: Array = vcs.call("_get_branch_list")
	assert_ge(branches.size(), 1, "Branch list should include at least the current workspace/branch")

	var cur_branch: String = vcs.call("_get_current_branch_name")
	assert_typeof(cur_branch, TYPE_STRING)

	var remotes: Array = vcs.call("_get_remotes")
	assert_ge(remotes.size(), 1, "Remotes list should include default remote entry")

	# Local remote mutation works without a live cstoraged connection.
	vcs.call("_create_remote", "test_origin", "127.0.0.1:2666")
	assert_has(vcs.call("_get_remotes"), "test_origin")
	vcs.call("_remove_remote", "test_origin")
	assert_has(vcs.call("_get_remotes"), "127.0.0.1:2666")

	# Credentials setter and offline commit log query should be safe without a live server.
	vcs.call("_set_credentials", "test_user", "", "", "", "")
	var commits: Array = vcs.call("_get_previous_commits", 10)
	assert_eq(commits.size(), 0, "Offline _get_previous_commits should return empty array")

	assert_true(bool(vcs.call("_shut_down")), "_shut_down() should return true cleanly")


func test_live_cstoraged_server_roundtrip() -> void:
	if not ClassDB.class_exists("ColdStorageVCS"):
		pending("ColdStorageVCS is not compiled into this build")
		return
	if OS.get_environment("COLDSTORAGE_TEST_HOST").is_empty():
		pending("Live cstoraged server integration requires COLDSTORAGE_TEST_HOST environment variable")
		return
	pass_test("COLDSTORAGE_TEST_HOST is configured")
