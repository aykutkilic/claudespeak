#!/bin/sh
# Install, download the models and test.
# Runs on this machine; replaces the GitHub Actions workflow.
set -eu
cd "$(dirname "$0")/.."
root=$PWD
npm install
node bin/claudespeak.mjs install --models-only
npm test
npm run test:install
