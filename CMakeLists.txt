cmake_minimum_required(VERSION 3.31.5)
project("nsb_project" VERSION 0.1 DESCRIPTION "Not a simple sandbox")

include(cmake/config.cmake)

configure_file(mainConfig.h.in mainConfig.h @ONLY)

if ((${CMAKE_SYSTEM_NAME} MATCHES "Windows") AND (MSVC))
  set_property(DIRECTORY PROPERTY VS_STARTUP_PROJECT "notes")
endif ()

add_subdirectory(app)
add_subdirectory(cmake)
add_folder_files(DIR docs IDE_FOLDER "Documentation")
add_subdirectory(libs)
add_subdirectory(notes)

# External exercises
add_subdirectory(ext_exercises)
# ~External exercises

#[[
message(STATUS "=== Print system information:")
include(CMakePrintSystemInformation)
message(STATUS "========================")

message(STATUS "=== Print system information:")
include(CMakePrintHelpers)
cmake_print_variables(PROJECT_NAME CMAKE_PROJECT_NAME)
cmake_print_variables(CMAKE_BUILD_TYPE)
cmake_print_properties(TARGETS global_compile_options app PROPERTIES BINARY_DIR)
cmake_print_properties(TARGETS global_compile_options app PROPERTIES
  COMPILE_DEFINITIONS COMPILE_FEATURES COMPILE_OPTIONS COMPILE_FLAGS 
  INTERFACE_COMPILE_DEFINITIONS INTERFACE_COMPILE_FEATURES INTERFACE_COMPILE_OPTIONS)
cmake_print_variables(CMAKE_C_COMPILER CMAKE_CXX_COMPILER)
cmake_print_variables(CMAKE_C_STANDARD CMAKE_CXX_STANDARD)
message(STATUS "========================")
#]]
