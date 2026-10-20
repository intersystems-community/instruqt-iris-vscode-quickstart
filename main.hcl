resource "lab" "iris_vscode_quickstart" {
  title       = "VS Code: QuickStart for InterSystems IRIS"
  description = <<-EOT
    Get productive with InterSystems IRIS development in Visual Studio Code.
    
    In this hands-on lab you will install and verify the InterSystems ObjectScript
    Extension Pack, connect VS Code: to a live IRIS instance, pull a sample project
    from GitHub, edit and compile ObjectScript code, run a method from the editor,
    step through code with the debugger, and commit your changes with Git.
  EOT

  settings {
    timelimit {
      duration = "1h"
    }

    idle {
      enabled = true
      timeout = "15m"
    }
  }

  layout = resource.layout.vscode

  content {
    chapter "setup" {
      title = "Setting up VS Code:"

      page "extensions" {
        title     = "InterSystems Extensions"
        reference = resource.page.extensions
        layout    = resource.layout.vscode
      }

      page "clone" {
        title     = "Clone the Sample Project"
        reference = resource.page.clone
        layout    = resource.layout.vscode
      }
    }

    chapter "project" {
      title = "Working with the Project"

      page "connection" {
        title     = "Connect to IRIS"
        reference = resource.page.connection
        layout    = resource.layout.vscode
      }

      page "edit_compile" {
        title     = "Edit and Compile"
        reference = resource.page.edit_compile
        layout    = resource.layout.vscode
      }

      page "run" {
        title     = "Run Code from VS Code:"
        reference = resource.page.run
        layout    = resource.layout.vscode
      }
    }

    chapter "debug_and_git" {
      title = "Debugging and Source Control"

      page "debug" {
        title     = "Debug with Breakpoints"
        reference = resource.page.debug
        layout    = resource.layout.vscode
      }

      page "commit" {
        title     = "Commit Changes with Git"
        reference = resource.page.commit
        layout    = resource.layout.vscode_with_terminal
      }
    }

    chapter "finish" {
      title = "Next Steps"

      page "finish" {
        title     = "What's Next"
        reference = resource.page.finish
        layout    = resource.layout.instructions_only
      }
    }
  }
}

# -----------------------------------------------------------------------------
# Tasks
# -----------------------------------------------------------------------------

resource "task" "verify_extensions" {
  description = "Verify the InterSystems extensions are installed and active"

  config {
    target = resource.container.vscode
  }

  condition "extensions_installed" {
    description = "InterSystems extensions are present in VS Code:"

    check {
      script          = "scripts/tasks/check-extensions.sh"
      failure_message = "Install the InterSystems ObjectScript Extension Pack or the three extensions above."
    }
  }
}

resource "task" "verify_connection" {
  description = "Configure and verify the connection to the IRIS server"

  config {
    target = resource.container.vscode
  }

  condition "connection_configured" {
    description = "objectscript.conn points to the IRIS container"

    check {
      script          = "scripts/tasks/check-connection.sh"
      failure_message = "Create .vscode/settings.json in the cloned project and configure objectscript.conn with the IRIS connection values shown above."
    }
  }
}

resource "task" "verify_clone" {
  description = "Clone the sample project from GitHub"

  config {
    target = resource.container.vscode
  }

  condition "project_cloned" {
    description = "iris-vscode-quickstart repository is present"

    check {
      script          = "scripts/tasks/check-clone.sh"
      failure_message = "Clone the intersystems-community/iris-vscode-quickstart repository into /opt/intersystems and open it in VS Code."
    }
  }
}

resource "task" "verify_edit" {
  description = "Make a small change to the ObjectScript class"

  config {
    target = resource.container.vscode
  }

  condition "class_modified" {
    description = "Greeter.cls has been edited"

    check {
      script          = "scripts/tasks/check-class-modified.sh"
      failure_message = "Edit the greeting in src/VSCodeQuickstart/Greeter.cls before checking this task."
    }
  }
}

resource "task" "verify_compile" {
  description = "Compile the ObjectScript class in IRIS"

  config {
    target = resource.container.iris
    user   = "irisowner"
    group  = "irisowner"
  }

  condition "class_compiled" {
    description = "VSCodeQuickstart.Greeter is compiled in IRIS"

    check {
      script          = "scripts/tasks/check-class-compiled.sh"
      failure_message = "Compile VSCodeQuickstart.Greeter in the USER namespace and verify that VS Code reports a successful compilation."
    }
  }
}

resource "task" "verify_run" {
  description = "Run the sample method from VS Code:"

  config {
    target = resource.container.iris
    user   = "irisowner"
    group  = "irisowner"
  }

  condition "method_executed" {
    description = "Run output was recorded"

    check {
      script          = "scripts/tasks/check-run.sh"
      failure_message = "Run the sample method as described above before checking this task."
    }
  }
}

resource "task" "verify_debug" {
  description = "Debug the method with a breakpoint and change a variable"

  config {
    target = resource.container.iris
    user   = "irisowner"
    group  = "irisowner"
  }

  condition "variable_modified" {
    description = "The greeting was modified during debugging"

    check {
      script          = "scripts/tasks/check-debug.sh"
      failure_message = "Set a breakpoint in Greet, click the Debug CodeLens above Run, change the name variable to \"Debugger\" in the Variables panel, and continue execution."
    }
  }
}

resource "task" "verify_commit" {
  description = "Commit the change with Git"

  config {
    target = resource.container.vscode
  }

  condition "commit_exists" {
    description = "A new commit exists in the local repository"

    check {
      script          = "scripts/tasks/check-commit.sh"
      failure_message = "Stage your changes and create a new local Git commit before checking this task."
    }
  }
}
