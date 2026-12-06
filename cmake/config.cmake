include("${CMAKE_CURRENT_LIST_DIR}/options.cmake")
#set(CMAKE_VERBOSE_MAKEFILE ON CACHE BOOL "" FORCE)

add_library(global_compile_options INTERFACE)
include("${CMAKE_CURRENT_LIST_DIR}/platforms/config.${CMAKE_SYSTEM_NAME}.cmake")
target_compile_features(global_compile_options INTERFACE cxx_std_23)
link_libraries(global_compile_options)

set_property(GLOBAL PROPERTY USE_FOLDERS ON)
include("${CMAKE_CURRENT_LIST_DIR}/modules/add_folder_files.cmake")

include("${CMAKE_CURRENT_LIST_DIR}/ext_libs.cmake")

include("${CMAKE_CURRENT_LIST_DIR}/modules/print_options.cmake")
print_options(NSB)
