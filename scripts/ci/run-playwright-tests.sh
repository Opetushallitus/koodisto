#!/usr/bin/env bash
set -o errexit -o nounset -o pipefail

repo="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && cd ../.. && pwd )"
source "${repo}/scripts/lib/common-functions.sh"

function main {
  cd "${repo}/koodisto-app"

  init_nodejs
  pnpm_ci

  pnpm run playwright:install
  CI=true pnpm run playwright
}

main "$@"
