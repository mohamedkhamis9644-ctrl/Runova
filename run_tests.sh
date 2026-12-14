#!/bin/sh
set -e
g++ -std=c++14 -Wall -Wextra -o ds_tests src/PlayerData.cpp tests/test_datastructures.cpp
g++ -std=c++14 -Wall -Wextra -o game_tests src/Game.cpp src/PlayerData.cpp src/Renderer.cpp tests/test_game.cpp
./ds_tests
./game_tests
