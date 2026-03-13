# from setuptools import setup
# import os
# from glob import glob

# package_name = 'f1tenth_gym_ros'

# def package_files(directory, package_name):
#     paths = []
#     for path, _, filenames in os.walk(directory):
#         if filenames:
#             install_dir = os.path.join('share', package_name, path)
#             file_list = [os.path.join(path, f) for f in filenames]
#             paths.append((install_dir, file_list))
#     return paths

# setup(
#     name=package_name,
#     version='0.0.0',
#     packages=[package_name],
#     data_files=[
#         ('share/ament_index/resource_index/packages',
#             ['resource/' + package_name]),
#         ('share/' + package_name, ['package.xml']),
#         (os.path.join('share', package_name, 'launch'), glob('launch/*.py')),
#         (os.path.join('share', package_name, 'launch'), glob('launch/*.xacro')),
#         (os.path.join('share', package_name, 'launch'), glob('launch/*.rviz')),
#         (os.path.join('share', package_name, 'config'), glob('config/*.yaml')),
#     ],
#     install_requires=['setuptools'],
#     zip_safe=True,
#     maintainer='Billy Zheng',
#     maintainer_email='billyzheng.bz@gmail.com',
#     description='Bridge for using f1tenth_gym in ROS2',
#     license='MIT',
#     tests_require=['pytest'],
#     entry_points={
#         'console_scripts': [
#             'gym_bridge = f1tenth_gym_ros.gym_bridge:main'
#         ],
#     },
# )




# 수정 26.3.6 
from setuptools import setup
import os
from glob import glob

package_name = 'f1tenth_gym_ros'


def package_files(directory, package_name):
    paths = []
    for path, _, filenames in os.walk(directory):
        if filenames:
            install_dir = os.path.join('share', package_name, path)
            file_list = [os.path.join(path, f) for f in filenames]
            paths.append((install_dir, file_list))
    return paths


setup(
    name=package_name,
    version='0.0.0',
    packages=[package_name],
    data_files=[
        ('share/ament_index/resource_index/packages',
         ['resource/' + package_name]),
        ('share/' + package_name, ['package.xml']),
        (os.path.join('share', package_name, 'launch'), glob('launch/*.py')),
        (os.path.join('share', package_name, 'launch'), glob('launch/*.xacro')),
        (os.path.join('share', package_name, 'launch'), glob('launch/*.rviz')),
        (os.path.join('share', package_name, 'config'), glob('config/*.yaml')),
        (os.path.join('share', package_name, 'config'), glob('config/*.rviz')),
    ] + package_files('maps', package_name),
    install_requires=['setuptools'],
    zip_safe=True,
    maintainer='Billy Zheng',
    maintainer_email='billyzheng.bz@gmail.com',
    description='Bridge for using f1tenth_gym in ROS2',
    license='MIT',
    tests_require=['pytest'],
    entry_points={
        'console_scripts': [
            'gym_bridge = f1tenth_gym_ros.gym_bridge:main'
        ],
    },
)
