cmake_minimum_required(VERSION 3.18)
project(Ps4HelloWorld LANGUAGES CXX)

# Point to the OpenOrbis SDK that the GitHub Actions workflow will install
set(OPENORBI_DIR "$ENV{HOME}/openorbis")
list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_LIST_DIR}/cmake")
include(OpenOrbis)

# Build the .self executable
add_executable(hello_self src/main.cpp)

# Import the SDK‑provided libraries (Kernel & Debug)
target_link_libraries(hello_self PRIVATE OpenOrbis::Kernel OpenOrbis::Debug)

# Tell OpenOrbis to emit a PS4 .self file (the format GoldHEN expects)
set_target_properties(hello_self PROPERTIES
    ORBIS_OUTPUT_TYPE SELF
    ORBIS_SELF_TYPE   SELF
)

# Install target (used by the workflow)
install(TARGETS hello_self DESTINATION .)