set(gcc_like_cxx "$<COMPILE_LANG_AND_ID:CXX,GNU,Clang,AppleClang,ARMClang,LCC>")

# Clear default CMake debug flags (-g) so debug info is controlled explicitly per target
set(CMAKE_CXX_FLAGS_DEBUG "" CACHE STRING "" FORCE)
set(CMAKE_C_FLAGS_DEBUG "" CACHE STRING "" FORCE)

target_compile_options(global_compile_options INTERFACE
  $<${gcc_like_cxx}:$<BUILD_INTERFACE:
    -Wall                                         # Enable standard warnings
    -Wpedantic                                    # Enforce strict ISO C++ compliance
    -Wextra                                       # Enable extra warnings not covered by -Wall
    -Wformat=2                                    # Check printf/scanf format strings strictly
    -Wunused                                      # Warn about unused variables, functions, and parameters
    $<$<CONFIG:Release>:-Werror>                  # Treat warnings as errors in Release
    $<IF:$<BOOL:${NSB_CI_BUILD}>,-g0,-g2>         # Strip debug info on CI (-g0), keep locally (-g2)
  >>
)

set(gcc_like_link "$<LINK_LANG_AND_ID:CXX,GNU,Clang,AppleClang,ARMClang,LCC>")
target_link_options(global_compile_options INTERFACE
  $<${gcc_like_link}:$<BUILD_INTERFACE:
    "LINKER:--exclude-libs,ALL"                   # Hide symbols from linked static archives (.a)
    "LINKER:-z,noexecstack"                       # Mark the stack as non-executable for security
    "LINKER:-Bsymbolic"                           # Bind global symbols to definitions within
                                                  # the shared library
  >>
)
