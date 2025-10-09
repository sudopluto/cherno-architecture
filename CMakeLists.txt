cmake_minimum_required(VERSION 3.14)

project(cherno-architecture)

set(CMAKE_CXX_STANDARD 23)

# gen compile_commands.json
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

# deps
include(deps.cmake)

# projects
add_subdirectory(core)
add_subdirectory(app)
