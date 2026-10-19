# Sandbox infrastructure for the VS Code: QuickStart for IRIS Lab.
# Two containers share a private network: IRIS database and a plain
# coder/code-server instance that learners configure from scratch.

resource "network" "main" {
  subnet = "10.0.200.0/24"
}

resource "container" "iris" {
  image {
    name = "containers.intersystems.com/intersystems/iris-community:latest-em"
  }

  network {
    id = resource.network.main.meta.id
  }

  port {
    local    = 52773
    host     = 52773
    protocol = "tcp"
  }

  port {
    local    = 1972
    host     = 1972
    protocol = "tcp"
  }

  resources {
    memory = 2048
  }

  run_as {
    group = "51773"
    user  = "51773"
  }
}

resource "container" "vscode" {
  image {
    name = "codercom/code-server"
  }

  command = ["--bind-addr", "0.0.0.0:8080", "--disable-telemetry", "--auth=none"]

  run_as {
    user  = "1000"
    group = "1000"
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

# Prepare writable code-server data and configure initial VS Code: settings.
resource "exec" "configure_vscode" {
  target  = resource.container.vscode
  script  = "scripts/exec/configure-vscode.sh"
  timeout = "300s"

  run_as {
    user  = "0"
    group = "0"
  }
}

# Configure IRIS with default credentials and security settings.
resource "exec" "configure_iris" {
  target  = resource.container.iris
  script  = "scripts/exec/configure-iris.sh"
  timeout = "300s"

  run_as {
    user  = "0"
    group = "0"
  }
}
