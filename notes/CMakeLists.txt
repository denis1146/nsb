project(notes VERSION 0.0.1)

add_library(notes_lib
STATIC
  CountingInString/CountingInString.h
  CountingInString/CountingInString.cpp
  Boost/Boost.h
  Boost/Boost.cpp
  Boost/Asio/Asio.h
  Boost/Asio/Asio.cpp
  Boost/Asio/Daytime.h
  Boost/Asio/Timers/Timers.h
  Boost/Asio/Timers/Timers.cpp
  Boost/Asio/Tcp/SyncDaytimeClientTcp.h
  Boost/Asio/Tcp/SyncDaytimeClientTcp.cpp
  Boost/Asio/Tcp/SyncDaytimeServerTcp.h
  Boost/Asio/Tcp/SyncDaytimeServerTcp.cpp
  Boost/Asio/Tcp/AsyncDaytimeServerTcp.h
  Boost/Asio/Tcp/AsyncDaytimeServerTcp.cpp
  Boost/Asio/Udp/SyncDaytimeClientUdp.h
  Boost/Asio/Udp/SyncDaytimeClientUdp.cpp
  Boost/Asio/Udp/SyncDaytimeServerUdp.h
  Boost/Asio/Udp/SyncDaytimeServerUdp.cpp
  Boost/Asio/Udp/AsyncDaytimeServerUdp.h
  Boost/Asio/Udp/AsyncDaytimeServerUdp.cpp
  Boost/Spirit/Spirit.h
  Boost/Spirit/Spirit.cpp
  Boost/ProgramOptions/ProgramOptions.h
  Boost/ProgramOptions/ProgramOptions.cpp
  Factory/Factory.h
  Factory/Factory.cpp
  Pimpl/Pimpl.h
  Pimpl/Pimpl.cpp
  Ranges/RangesTest.h
  Ranges/RangesTest.cpp
  ScopeExit/ScopeExit.h
  ScopeExit/ScopeExit.cpp
  SimpleAny/SimpleAny.h
  SimpleAny/SimpleAny.cpp
  TemplateTest/TemplateTest.h
  TemplateTest/TemplateTest.cpp
  Transformations/Transformations.h
  Transformations/Transformations.cpp
  FindAndReplace/FindAndReplace.h
  FindAndReplace/FindAndReplace.cpp
  NoteHelpers.h
)

target_link_libraries(notes_lib
PRIVATE
  boost
  libs
)

target_compile_options(notes_lib
PRIVATE
  $<$<CXX_COMPILER_ID:MSVC>:/wd4702>              # Disable warning C4702 (unreachable code)
)

target_include_directories(notes_lib
PRIVATE
  ./
  ${CMAKE_SOURCE_DIR}/libs/
)

add_executable(notes
  "main.cpp"
)

target_link_libraries(notes
PRIVATE
  notes_lib
)
