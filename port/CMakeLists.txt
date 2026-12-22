# SDL2 port of the Prey 1995-11-09 prototype for Windows and Linux, 32-bit or 64-bit.
#   Windows: cmake -S port -B build-port\vs -A Win32 -DSDL2_DIR=<SDL2-devel>/cmake   (or -A x64)
#            cmake --build build-port\vs --config RelWithDebInfo
#   Linux:   cmake -S port -B build-port/linux && cmake --build build-port/linux
#            (32-bit: add -DCMAKE_C_FLAGS=-m32 and a 32-bit SDL2)
cmake_minimum_required(VERSION 3.16)
project(prey95 C)

if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
  set(CMAKE_BUILD_TYPE RelWithDebInfo CACHE STRING "Build type" FORCE)
endif()

find_package(SDL2 REQUIRED CONFIG)

set(ROOT ${CMAKE_CURRENT_SOURCE_DIR}/..)

file(GLOB GAME_SOURCES ${ROOT}/src/prey/*.c)
file(GLOB MACT_SOURCES ${ROOT}/src/libmact/*.c)
# DOS-only modules, replaced by the files in port/
list(FILTER MACT_SOURCES EXCLUDE REGEX "/(vidmsdos|keyboard|task_man)\\.c$")

set(PORT_SOURCES compat.c watcom_aux.c raster_c.c sdl_vid.c sdl_kb.c sdl_timer.c)
if(WIN32)
  list(APPEND PORT_SOURCES sys_win32.c)
else()
  list(APPEND PORT_SOURCES sys_posix.c)
endif()

add_executable(prey95 ${GAME_SOURCES} ${MACT_SOURCES} ${PORT_SOURCES})

target_include_directories(prey95 BEFORE PRIVATE
  ${CMAKE_CURRENT_SOURCE_DIR}/include      # dos.h / i86.h / conio.h stand-ins
  ${ROOT}/src/prey
  ${ROOT}/src/libmact
)

# compat.h keeps its game-only parts away from these
set_property(SOURCE ${PORT_SOURCES} APPEND PROPERTY COMPILE_DEFINITIONS PREY_PORT_FILE)

target_link_libraries(prey95 PRIVATE SDL2::SDL2)

if(MSVC)
  target_compile_options(prey95 PRIVATE
    /FI${CMAKE_CURRENT_SOURCE_DIR}/compat.h
    /J            # Watcom's char is unsigned
    /Zp1          # Watcom's default structure packing
    /W3
    $<$<EQUAL:${CMAKE_SIZEOF_VOID_P},4>:/arch:IA32>   # x87 code, so PRECISION_Low/High behave as on the original
    /wd4244 /wd4305 /wd4018 /wd4068 /wd4113 /wd4133 /wd4047 /wd4024 /wd4022 /wd4090
  )
  # control.c was built with -zp4 in the original
  set_source_files_properties(${ROOT}/src/libmact/control.c PROPERTIES COMPILE_OPTIONS "/Zp4")
  # port files include windows.h / SDL.h, which need the normal packing
  set_source_files_properties(${PORT_SOURCES} PROPERTIES COMPILE_OPTIONS "/Zp8")
  set_target_properties(prey95 PROPERTIES LINK_FLAGS "/SUBSYSTEM:CONSOLE")
else()
  target_include_directories(prey95 BEFORE PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include/posix)  # io.h, direct.h
  # The packing is set in compat.h, after the system headers.
  target_compile_options(prey95 PRIVATE
    -include ${CMAKE_CURRENT_SOURCE_DIR}/compat.h
    -std=gnu89             # implicit int / undeclared functions, as Watcom allowed
    -funsigned-char        # Watcom's char is unsigned
    -fcommon               # the modules share globals through tentative definitions
    -fno-strict-aliasing
    -fwrapv
    -ffp-contract=off      # same rounding on every CPU
    -fno-omit-frame-pointer
  )
  # control.c was built with -zp4 in the original
  set_property(SOURCE ${ROOT}/src/libmact/control.c APPEND PROPERTY COMPILE_DEFINITIONS PREY_PACK=4)
  # The decompiled sources pun pointers and call undeclared functions on purpose
  set_property(SOURCE ${GAME_SOURCES} ${MACT_SOURCES} APPEND PROPERTY COMPILE_OPTIONS
    -w -Wno-error=incompatible-pointer-types -Wno-error=int-conversion -Wno-error=implicit-function-declaration)
  set_property(SOURCE ${PORT_SOURCES} APPEND PROPERTY COMPILE_OPTIONS -Wall -Wno-unused-variable)
  if(CMAKE_SIZEOF_VOID_P EQUAL 4 AND CMAKE_SYSTEM_PROCESSOR MATCHES "86")
    target_compile_options(prey95 PRIVATE -mfpmath=387)   # x87, so PRECISION_Low/High behave as on the original
  endif()
  target_link_libraries(prey95 PRIVATE m)
endif()

if(WIN32)
  # Run from the game data folder; copy SDL2.dll next to the exe
  add_custom_command(TARGET prey95 POST_BUILD
    COMMAND ${CMAKE_COMMAND} -E copy_if_different $<TARGET_FILE:SDL2::SDL2> $<TARGET_FILE_DIR:prey95>)
endif()
