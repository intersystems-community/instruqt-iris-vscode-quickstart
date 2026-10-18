# Sandbox infrastructure for the VS Code: QuickStart for IRIS Lab.
# Two containers share a private network: IRIS database and a code-server
# based VS Code: instance pre-loaded with InterSystems extensions.

resource "network" "main" {
  subnet = "10.0.200.0/24"
}

resource "container" "iris" {
  image {
    name = "intersystemsdc/iris-community"
  }

  entrypoint = ["/tini", "--", "su", "-", "irisowner", "-c", "/iris-main"]

  network {
    id = resource.network.main.meta.id
  }

  port {
    local = 52773
    host  = 52773
  }

  port {
    local = 1972
    host  = 1972
  }

  resources {
    memory = 2048
  }
}

resource "container" "vscode" {
  image {
    name = "caretdev/instruqt-code-server"
  }

  network {
    id = resource.network.main.meta.id
  }

  port {
    local = 8080
    host  = 8080
  }

  resources {
    memory = 2048
  }
}

# Prepare the working directory and VS Code: settings on the code-server container.
resource "exec" "configure_vscode" {
  target  = resource.container.vscode
  script  = "scripts/exec/configure-vscode.sh"
  timeout = "120s"
}
