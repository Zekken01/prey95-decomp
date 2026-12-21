# Windows port of the Prey 1995-11-09 prototype (32-bit, SDL2).
# Configure from a VS x86 developer prompt, or with -A Win32 on a VS generator:
#   cmake -S port -B build-port -A Win32 -DSDL2_DIR=<SDL2-devel>/cmake
#   cmake --build build-port --config Release
cmake_minimum_required(VERSION 3.16)
project(prey95 C)

if(NOT CMAKE_SIZEOF_VOID_P EQUAL 4)
  message(FATAL_ERROR "prey95 port is 32-bit only for now: configure with -A Win32 (or an x86 prompt)")
endif()

find_package(SDL2 REQUIRED CONFIG)

set(ROOT ${CMAKE_CURRENT_SOURCE_DIR}/..)

file(GLOB GAME_SOURCES ${ROOT}/src/prey/*.c)
file(GLOB MACT_SOURCES ${ROOT}/src/libmact/*.c)
# DOS-only modules, replaced by the files in port/
list(FILTER MACT_SOURCES EXCLUDE REGEX "/(vidmsdos|keyboard|task_man)\\.c$")

add_executable(prey95
  ${GAME_SOURCES}
  ${MACT_SOURCES}
  compat.c
  watcom_aux.c
  raster_c.c
  sdl_vid.c
  sdl_kb.c
  sdl_timer.c
)

target_include_directories(prey95 BEFORE PRIVATE
  ${CMAKE_CURRENT_SOURCE_DIR}/include      # dos.h / i86.h / conio.h stand-ins
  ${ROOT}/src/prey
  ${ROOT}/src/libmact
)

target_link_libraries(prey95 PRIVATE SDL2::SDL2 SDL2::SDL2main)

if(MSVC)
  target_compile_options(prey95 PRIVATE
    /FI${CMAKE_CURRENT_SOURCE_DIR}/compat.h
    /J            # Watcom's char is unsigned
    /Zp1          # Watcom's default structure packing
    /arch:IA32    # x87 code, so PRECISION_Low/High behave as on the original
    /W3
    /wd4244 /wd4305 /wd4018 /wd4068 /wd4113 /wd4133 /wd4047 /wd4024 /wd4022 /wd4090
  )
  # control.c was built with -zp4 in the original
  set_source_files_properties(${ROOT}/src/libmact/control.c PROPERTIES COMPILE_OPTIONS "/Zp4")
  # port files include windows.h / SDL.h, which need the normal packing
  set_source_files_properties(compat.c watcom_aux.c raster_c.c sdl_vid.c sdl_kb.c sdl_timer.c
    PROPERTIES COMPILE_OPTIONS "/Zp8")
  set_target_properties(prey95 PROPERTIES LINK_FLAGS "/SUBSYSTEM:CONSOLE")
endif()

# Run from the game data folder; copy SDL2.dll next to the exe
add_custom_command(TARGET prey95 POST_BUILD
  COMMAND ${CMAKE_COMMAND} -E copy_if_different $<TARGET_FILE:SDL2::SDL2> $<TARGET_FILE_DIR:prey95>)
