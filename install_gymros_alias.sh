#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BASHRC="${HOME}/.bashrc"
ALIAS_LINE="alias gymros='bash \"${REPO_ROOT}/gymros.sh\"'"

touch "${BASHRC}"

if grep -Fqx "${ALIAS_LINE}" "${BASHRC}"; then
    echo "이미 gymros alias가 등록되어 있습니다."
    echo "바로 사용: gymros"
    exit 0
fi

{
    echo ""
    echo "# f1tenth_gym_ros quick launcher"
    echo "${ALIAS_LINE}"
} >> "${BASHRC}"

echo "gymros alias 등록 완료"
echo "터미널을 새로 열거나, source ~/.bashrc 실행 후 gymros 를 입력하세요."
