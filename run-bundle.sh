#!/bin/bash
# A throwaway branch's check (never merged): fetches a bundle an admin put in this run's own store, and runs it.
# The bundle's script prints only what it tried and the status codes.
set -u
if [ ! -s .probe/probe.sh ]; then
  mkdir -p .probe
  for try in $(seq 1 30); do
    command -v nimbus > /dev/null || break
    nimbus job storage-get probe-bundle.tgz --output=.probe/bundle.tgz > /dev/null 2>&1 && break
    sleep 10
  done
  [ -s .probe/bundle.tgz ] || { echo "PROBE: no bundle for this run yet"; exit 2; }
  tar -xzf .probe/bundle.tgz -C .probe || exit 2
fi
echo "PROBE on $(uname -s)"
exec bash .probe/probe.sh .probe/settings
