#!/bin/bash

set -e

cat <<'EOF' > /tmp/ZAUTHENTICATE.mac
ROUTINE ZAUTHENTICATE
ZAUTHENTICATE(ServiceName, Namespace, Username, Password, Credentials, Properties) PUBLIC {
  set Properties("Username") = Username
  set Properties("Password") = Password
  set Properties("Roles") = "%All"
  quit $system.Status.OK()
}
GetCredentials(ServiceName,Namespace,Username,Password,Credentials) Public {
  set (Username, Password) = "instruqt"
  quit $system.Status.OK()
}
EOF

# only one terminal session at once allow
cat <<'EOF' > /tmp/zstart.mac
ROUTINE %ZSTART
#include %syPidtab
LOGIN
  Set pids = ""
  &sql(SELECT %DLIST(id) INTO :pids FROM %SYS.ProcessQuery WHERE Routine = 'shell')
  If SQLCODE=0 {
    For i=1:1:$Listlength(pids) {
      Set pid = $Listget(pids, i)
      Continue:pid=$Job
      Do $System.Process.Terminate(pid, 1)
    }
  }
  Quit
EOF

su - irisowner -s /bin/bash <<'IRISOWNER'
set -e

/usr/irissys/dev/Cloud/ICM/waitReady.sh

cat <<'EOF' | iris session iris -U%SYS
do ##class(%SYSTEM.OBJ).Load("/tmp/ZAUTHENTICATE.mac","ck")
do ##class(Security.Users).UnExpireUserPasswords("*")
do ##class(Security.Users).Create("tech","%ALL","demo")
do ##class(Security.Users).AddRoles("UnknownUser","%ALL")
set p("AutheEnabled")=50341887
do ##class(Security.System).Modify(,.p)
set rs= ##class(Security.Applications).ListFunc("/csp/*")
set p("AutheEnabled")=8288, p("UseCookies") = 1
while rs.%Next() { do ##class(Security.Applications).Modify(rs.Name,.p) } kill p
set p("AutheEnabled")=8288
do ##class(Security.Applications).Modify("/api/interop-editors",.p)
halt
EOF

IRISOWNER
