# UI tabs used by the lab layouts.

resource "service" "vscode_empty" {
  target = resource.container.vscode
  port   = 8080
  path   = "/?ew=true"
}

resource "service" "vscode_project" {
  target = resource.container.vscode
  port   = 8080
  path   = "/?folder=/opt/intersystems/iris-vscode-quickstart"
}

resource "terminal" "vscode" {
  target = resource.container.vscode
  shell  = "/bin/bash"
  user   = "coder"
}

resource "service" "iris" {
  target = resource.container.iris
  port   = 52773
  path   = "/csp/sys/%25CSP.Portal.Home.zen?$NAMESPACE=USER"
}

resource "terminal" "iris" {
  target = resource.container.iris
  shell  = "/bin/bash"
  user   = "irisowner"
}
