#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
IMAGE_NAME="f1tenth_gym_ros:foxy"
CONTAINER_NAME="f1tenth_gym_ros"

if ! command -v docker >/dev/null 2>&1; then
    echo "docker 명령을 찾을 수 없습니다. README를 보고 Docker를 먼저 설치해 주세요."
    exit 1
fi

if [[ "${1:-}" == "--rebuild" ]]; then
    docker build -t "${IMAGE_NAME}" -f "${REPO_ROOT}/src/f1tenth_gym_ros/Dockerfile" "${REPO_ROOT}"
elif ! docker image inspect "${IMAGE_NAME}" >/dev/null 2>&1; then
    docker build -t "${IMAGE_NAME}" -f "${REPO_ROOT}/src/f1tenth_gym_ros/Dockerfile" "${REPO_ROOT}"
fi

if command -v xhost >/dev/null 2>&1; then
    xhost +local:root >/dev/null 2>&1 || true
fi

docker run --rm -it \
    --name "${CONTAINER_NAME}" \
    --net=host \
    --entrypoint /bin/bash \
    -e DISPLAY="${DISPLAY:-:0}" \
    -e QT_X11_NO_MITSHM=1 \
    -v /tmp/.X11-unix:/tmp/.X11-unix \
    "${IMAGE_NAME}"
