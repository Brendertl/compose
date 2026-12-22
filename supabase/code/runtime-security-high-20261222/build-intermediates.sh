#!/usr/bin/env bash
# Build exactly the reviewed intermediate runtime layers on the VPS.
set -euo pipefail
cd "$(dirname "$0")"
docker build -f Dockerfile.tar8 -t trafficlion/remediation-tar8-public:20261222 .
docker build -f Dockerfile.tar7 -t trafficlion/remediation-tar7-public:20261222 .
docker build -f Dockerfile.nodepackages -t trafficlion/remediation-supabase-packages:20261222 .
docker build -f Dockerfile.undici -t trafficlion/remediation-undici-public:20261222 .
docker build -f Dockerfile.gosu -t trafficlion/remediation-gosu-public:20261222 .
for name in meta storage; do
  docker build -f "Dockerfile.$name-base" -t "trafficlion/remediation-high-supabase-$name:20261222" .
  docker build -f "Dockerfile.$name-compat" -t "trafficlion/remediation-high-supabase-$name:20261222-compat" .
done
docker build -f Dockerfile.studio-base -t trafficlion/remediation-high-supabase-studio:20261222 .
