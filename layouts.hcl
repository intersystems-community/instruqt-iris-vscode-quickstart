# UI layouts. Each page can reference the layout that best fits its activity.

resource "layout" "instructions_only" {
  column {
    instructions {}
  }
}

resource "layout" "vscode_empty" {
  column {
    instructions {}
  }
  column {
    tab "vscode" {
      target = resource.service.vscode_empty
      title  = "VS Code:"
    }
  }
}

resource "layout" "vscode_empty_with_terminal" {
  column {
    instructions {}
  }
  column {
    tab "vscode" {
      target = resource.service.vscode_empty
      title  = "VS Code:"
    }
    tab "terminal" {
      target = resource.terminal.vscode
      title  = "Terminal"
    }
  }
}

resource "layout" "vscode_project" {
  column {
    instructions {}
  }
  column {
    tab "vscode" {
      target = resource.service.vscode_project
      title  = "VS Code:"
    }
  }
}

resource "layout" "vscode_project_with_terminal" {
  column {
    instructions {}
  }
  column {
    tab "vscode" {
      target = resource.service.vscode_project
      title  = "VS Code:"
    }
    tab "terminal" {
      target = resource.terminal.vscode
      title  = "Terminal"
    }
  }
}

resource "layout" "vscode_with_iris" {
  column {
    instructions {}
  }
  column {
    tab "vscode" {
      target = resource.service.vscode_project
      title  = "VS Code:"
    }
    tab "iris" {
      target = resource.service.iris
      title  = "IRIS Portal"
    }
  }
}
