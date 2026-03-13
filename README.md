# F1TENTH Gym ROS 실행 가이드

## 1. Docker 28.2.2 설치 (Ubuntu)
아래 명령을 순서대로 실행하세요.

```bash
sudo apt-get update

sudo apt-get install -y ca-certificates curl gnupg

sudo apt install udo

sudo install -m 0755 -d /etc/apt/keyrings

curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg

sudo chmod a+r /etc/apt/keyrings/docker.gpg

echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu $(. /etc/os-release && echo $VERSION_CODENAME) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

DOCKER_VER="$(apt-cache madison docker-ce | awk '$3 ~ /28\.2\.2/ {print $3; exit}')"

DOCKER_CLI_VER="$(apt-cache madison docker-ce-cli | awk '$3 ~ /28\.2\.2/ {print $3; exit}')"

sudo apt-get update

sudo apt-get install -y docker-ce="$DOCKER_VER" docker-ce-cli="$DOCKER_VER" containerd.io docker-buildx-plugin docker-compose-plugin

sudo usermod -aG docker $USER

newgrp docker

docker --version
```

`docker --version` 결과에 `28.2.2`가 보이면 완료입니다.

## 2. `gymros` 명령 등록
프로젝트 루트(`sim_ws`)에서 아래 2줄만 실행하세요.

```bash
cd ~/sim_ws
bash install_gymros_alias.sh
source ~/.bashrc
```

## 3. 실행
이제 아무 터미널에서 아래 한 줄이면 끝입니다.

```bash
gymros
```

위 명령은 Docker 컨테이너에 들어가기까지만 합니다.

## 4. 컨테이너 안 터미널1에서 시뮬레이터 실행하기
컨테이너에 들어간 뒤 아래를 순서대로 실행하세요. 

```bash
tmux

source /opt/ros/foxy/setup.bash

colcon build --symlink-install --packages-skip f110_gym

source /sim_ws/install/local_setup.bash

ros2 launch f1tenth_gym_ros budapest.launch.py
```

## 4. 컨테이너 안 터미널2에서 제어기 실행하기 (예시 pure_pursuit)
```bash
source /opt/ros/foxy/setup.bash

source /sim_ws/install/local_setup.bash

ros2 run control pure_pursuit 
```

## 5. 코드 수정 후 이미지 다시 만들기

```bash
gymros --rebuild
```

## 6. RViz 창이 안 뜨면
호스트에서 한 번 실행: 

```bash
xhost +local:root
```
