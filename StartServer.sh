#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
exec "${JAVA_HOME:+$JAVA_HOME/bin/}java" -Djava.net.useSystemProxies=true --source 25 ServerLauncher.java "$@"
