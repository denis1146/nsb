set(EXT_LIBS "ext_libs")
message(STATUS "--------------------------------------------------")
message(STATUS "=== ext_libs ===")

include(CTest)
include(GoogleTest)
enable_testing()
find_package(GTest 1.17.0 EXACT REQUIRED
PATHS "${CMAKE_SOURCE_DIR}/${EXT_LIBS}/gtest_1_17_0"
)
message(STATUS "GTest ${GTest_VERSION} [ ${GTest_DIR} ]")

add_library(gtest INTERFACE)
target_link_libraries(gtest
INTERFACE
  GTest::gtest
  GTest::gtest_main
)

find_package(Boost 1.88.0 EXACT REQUIRED
COMPONENTS
  program_options
PATHS "${CMAKE_SOURCE_DIR}/${EXT_LIBS}/boost_1_88_0"
)
message(STATUS "BOOST ${Boost_VERSION} [ ${Boost_DIR} ]")

add_library(boost INTERFACE)
target_include_directories(boost INTERFACE ${Boost_INCLUDE_DIRS})
target_link_libraries(boost
INTERFACE 
  Boost::program_options
)

add_library(ext_libs INTERFACE)
target_link_libraries(ext_libs
INTERFACE
  gtest
  boost
)
message(STATUS "--------------------------------------------------")
