#!/usr/bin/env bash
set -xeuo pipefail

cd "$(dirname "$0")/.."

make -C virdant.org build

rsync -a --delete virdant.org/build/ digitalocean:/root/projects/virdant_dev/docs/build/html/
