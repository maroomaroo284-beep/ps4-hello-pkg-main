# cmake/OpenOrbis.cmake
# Minimal CMake tool‑chain that points to the community OpenOrbis SDK.
# The GitHub Actions workflow clones the SDK into $HOME/openorbis.

set(OPENORBI_SDK "$ENV{HOME}/openorbis")
if(NOT EXISTS "${OPENORBI_SDK}")
    message(FATAL_ERROR "OpenOrbis SDK not found at ${OPENORBI_SDK}")
endif()

# Imported static libraries that the SDK ships as “stub” files
add_library(OpenOrbis::Kernel   STATIC IMPORTED)
set_target_properties(OpenOrbis::Kernel PROPERTIES
    IMPORTED_LOCATION "${OPENORBI_SDK}/lib/libSceLibKernel_stub_weak.a"
    INTERFACE_INCLUDE_DIRECTORIES "${OPENORBI_SDK}/include"
)

add_library(OpenOrbis::Debug   STATIC IMPORTED)
set_target_properties(OpenOrbis::Debug PROPERTIES
    IMPORTED_LOCATION "${OPENORBI_SDK}/lib/libSceDebug_stub_weak.a"
    INTERFACE_INCLUDE_DIRECTORIES "${OPENORBI_SDK}/include"
)

# The SDK provides wrapper compilers that set the correct target triple, sysroot, etc.
set(CMAKE_C_COMPILER   "${OPENORBI_SDK}/bin/orbis-cc")
set(CMAKE_CXX_COMPILER "${OPENORBI_SDK}/bin/orbis-c++")
set(CMAKE_LINKER       "${OPENORBI_SDK}/bin/orbis-ld")
set(CMAKE_SYSTEM_NAME  "Orbis")
set(CMAKE_SYSTEM_PROCESSOR "x86_64")