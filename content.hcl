resource "page" "extensions" {
  title = "InterSystems Extensions"
  file  = "instructions/setup/extensions.md"

  activities = {
    verify_extensions = resource.task.verify_extensions
  }
}

resource "page" "connection" {
  title = "Connect to IRIS"
  file  = "instructions/project/connection.md"

  activities = {
    verify_connection = resource.task.verify_connection
  }
}

resource "page" "clone" {
  title = "Clone the Sample Project"
  file  = "instructions/project/clone.md"

  activities = {
    verify_clone = resource.task.verify_clone
  }
}

resource "page" "edit_compile" {
  title = "Edit and Compile"
  file  = "instructions/project/edit_compile.md"

  activities = {
    verify_edit    = resource.task.verify_edit
    verify_compile = resource.task.verify_compile
  }
}

resource "page" "run" {
  title = "Run Code from VS Code:"
  file  = "instructions/project/run.md"

  activities = {
    verify_run = resource.task.verify_run
  }
}

resource "page" "debug" {
  title = "Debug with Breakpoints"
  file  = "instructions/debug_and_git/debug.md"

  activities = {
    verify_debug = resource.task.verify_debug
  }
}

resource "page" "commit" {
  title = "Commit Changes with Git"
  file  = "instructions/debug_and_git/commit.md"

  activities = {
    verify_commit = resource.task.verify_commit
  }
}

resource "page" "finish" {
  title = "What's Next"
  file  = "instructions/finish.md"
}
