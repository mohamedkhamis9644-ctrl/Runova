cmake_minimum_required(VERSION 3.10)
project(Runova CXX)
set(CMAKE_CXX_STANDARD 14)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

set(CORE src/Game.cpp src/PlayerData.cpp src/Renderer.cpp)

if(WIN32)
  add_executable(Runova WIN32 src/main_win32.cpp ${CORE})
endif()

add_executable(ds_tests   tests/test_datastructures.cpp src/PlayerData.cpp)
add_executable(game_tests tests/test_game.cpp ${CORE})
add_executable(shots      tools/make_screenshots.cpp ${CORE})
