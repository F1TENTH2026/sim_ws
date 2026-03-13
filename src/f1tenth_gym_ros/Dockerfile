FROM osrf/ros:foxy-desktop

SHELL ["/bin/bash", "-lc"]

ARG DEBIAN_FRONTEND=noninteractive
ENV QT_X11_NO_MITSHM=1

WORKDIR /sim_ws

RUN apt-get update && apt-get install -y --no-install-recommends \
    python3-pip \
    python3-colcon-common-extensions \
    tmux \
    ros-foxy-xacro \
    ros-foxy-ackermann-msgs \
    ros-foxy-nav2-map-server \
    ros-foxy-nav2-lifecycle-manager \
    && rm -rf /var/lib/apt/lists/*

COPY src src

RUN python3 -m pip install --no-cache-dir "pip<24.1" && \
    python3 -m pip install --no-cache-dir gym && \
    python3 -m pip install --no-cache-dir -e src/f1tenth_gym && \
    python3 -m pip install --no-cache-dir transforms3d

RUN source /opt/ros/foxy/setup.bash && \
    colcon build --symlink-install --packages-skip f110_gym

ENTRYPOINT ["/bin/bash"]
