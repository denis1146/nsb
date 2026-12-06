set(CMAKE_VS_JUST_MY_CODE_DEBUGGING ON)
# Use dynamic MSVC runtime (/MD for Release, /MDd for Debug)
set(CMAKE_MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>DLL")
set(CMAKE_MSVC_DEBUG_INFORMATION_FORMAT "$<$<NOT:$<BOOL:${NSB_CI_BUILD}>>:Embedded>")
set(CMAKE_VS_DEBUGGER_ENVIRONMENT "PATH=%PATH%;")

set(msvc_compile "$<COMPILE_LANG_AND_ID:CXX,MSVC>")
target_compile_options(global_compile_options INTERFACE
  $<${msvc_compile}:$<BUILD_INTERFACE:
    /MP                                           # Enable parallel compilation
    /EHsc                                         # Enable standard C++ exceptions
    /W4                                           # Enable high warning level
                                                  # (eq to -Wall -Wextra -Wunused)
    /permissive-                                  # Enforce strict ISO C++ compliance,
                                                  # disable MS extensions (eq to -pedantic)
    /WX                                           # Treat warnings as errors (eq to -Werror)
    /wd4459                                       # Disable warning C4459: declaration hides global
                                                  # declaration (eq to -Wno-shadow)
  >>
)

set(msvc_link "$<LINK_LANG_AND_ID:CXX,MSVC>")
target_link_options(global_compile_options INTERFACE
  $<${msvc_link}:$<BUILD_INTERFACE:
    $<$<NOT:$<BOOL:${NSB_CI_BUILD}>>:/DEBUG>      # Generate .pdb
    $<$<CONFIG:Release>:/OPT:REF,NOICF>           # Strip unused code (/OPT:REF), keep unique function
                                                  # addresses (NOICF) for accurate stack traces
    $<$<CONFIG:Release>:/INCREMENTAL:NO>          # Disable incremental linking
                                                  # (required for /OPT:REF to take effect)
  >>
)

target_compile_definitions(global_compile_options INTERFACE
  NOMINMAX                                        # Prevent Windows.h from defining min/max macros
  WIN32_LEAN_AND_MEAN                             # Exclude rarely-used stuff from Windows headers
)
