cmake_minimum_required(VERSION 3.20)
project(ff16_cloth_fix C)

set(CMAKE_C_STANDARD 11)
set(CMAKE_C_STANDARD_REQUIRED ON)

# Everything lands in one folder: the host looks for ff16fix_logic.dll and
# ff16fix.ini next to itself, and the injector looks for the host next to itself.
set(FIX_OUT_DIR ${CMAKE_BINARY_DIR}/bin)
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${FIX_OUT_DIR})
set(CMAKE_LIBRARY_OUTPUT_DIRECTORY ${FIX_OUT_DIR})

if(MSVC OR CMAKE_C_COMPILER_FRONTEND_VARIANT STREQUAL "MSVC")
    add_compile_options(/W4)
else()
    add_compile_options(-Wall -Wextra)
endif()
add_compile_definitions(_CRT_SECURE_NO_WARNINGS)

# Stable host DLL: owns the code patches, hot-reloads the logic DLL.
add_library(ff16fix_host SHARED src/host/host.c src/ff16fix.h)

# Hot-reloadable logic DLL. Rebuild while the game runs to reload it.
add_library(ff16fix_logic SHARED src/logic/logic.c src/ff16fix.h)

add_executable(ff16fix_inject src/injector/injector.c)
if(MSVC OR CMAKE_C_COMPILER_FRONTEND_VARIANT STREQUAL "MSVC")
    target_link_options(ff16fix_inject PRIVATE /ENTRY:wmainCRTStartup)
else()
    target_link_options(ff16fix_inject PRIVATE -municode)
endif()

# Research tools (read-only).
add_executable(sampler tools-src/sampler/sampler.c)
target_link_libraries(sampler PRIVATE winmm)
add_executable(bnmscan tools-src/bnmscan/bnmscan.c)

# Ship a default config next to the binaries (never overwrite user edits).
if(NOT EXISTS ${FIX_OUT_DIR}/ff16fix.ini)
    file(COPY ${CMAKE_SOURCE_DIR}/ff16fix.ini DESTINATION ${FIX_OUT_DIR})
endif()
