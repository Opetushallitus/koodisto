#!/usr/bin/env bash
set -o errexit -o nounset -o pipefail
source "$( dirname "${BASH_SOURCE[0]}" )/lib/common-functions.sh"

function main {
  init_nodejs

  cd "${repo}/koodisto-app"
  pnpm_ci
  pnpm run start
}

main "$@"
