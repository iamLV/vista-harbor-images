#!/usr/bin/env sh
set -eu
for image in vista-v332-runtime:20261207 vista-v332-agent-base:20261207 kairo-opencode-reference:1.0.0
do
  docker pull "ghcr.io/iamlv/$image"
  docker tag "ghcr.io/iamlv/$image" "$image"
done
