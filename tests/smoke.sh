#!/bin/sh
set -eu
image=${1:?usage: smoke.sh IMAGE}
test "$(docker image inspect "$image" --format '{{.Config.User}}')" = "1000:1000"
docker run --rm -i --network none --read-only --cap-drop ALL --security-opt no-new-privileges \
  --tmpfs /tmp:rw,exec,nodev,nosuid,mode=1777,size=256m \
  -e GOCACHE=/tmp/cache -e GOMODCACHE=/tmp/mod -e GOPATH=/tmp/gopath -e GOPROXY=off \
  --entrypoint /bin/sh "$image" -s <<'SCRIPT'
set -eu
test "$(id -u):$(id -g)" = "1000:1000"
go version | grep -F 'go1.27.5 '
test "$(go env CGO_ENABLED)" = "0"
test "$(go env GOTOOLCHAIN)" = local
git --version | grep -F '2.56.1'
cd /tmp
printf '%s\n' 'package main' 'import "fmt"' 'func main() { fmt.Println("HHF static Go probe") }' > main.go
go build -trimpath -o probe main.go
test "$(./probe)" = 'HHF static Go probe'
test ! -e /usr/local/bin/eleven
echo 'PASS: Go and Git versions, rootless identity, read-only offline static compilation'
SCRIPT
