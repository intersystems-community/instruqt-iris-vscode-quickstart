# UI layouts. Each page can reference the layout that best fits its activity.

resource "layout" "instructions_only" {
  column {
    instructions {}
  }
}

resource "layout" "vscode" {
  column {
    instructions {}
  }
  column {
    tab "vscode" {
      target = resource.service.vscode
      title  = "VS Code:"
    }
  }
}

resource "layout" "vscode_with_terminal" {
  column {
    instructions {}
  }
  column {
    tab "vscode" {
      target = resource.service.vscode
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
      target = resource.service.vscode
      title  = "VS Code:"
    }
    tab "iris" {
      target = resource.service.iris
      title  = "IRIS Portal"
    }
    tab "terminal" {
      target = resource.terminal.iris
      title  = "Terminal"
    }
  }
}
