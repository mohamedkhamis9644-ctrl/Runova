@echo off
REM Run from the "x64 Native Tools Command Prompt for VS" inside this folder.
cl /nologo /EHsc /Fe:ds_tests.exe src\PlayerData.cpp tests\test_datastructures.cpp || exit /b 1
cl /nologo /EHsc /Fe:game_tests.exe src\Game.cpp src\PlayerData.cpp src\Renderer.cpp tests\test_game.cpp || exit /b 1
ds_tests.exe
game_tests.exe
