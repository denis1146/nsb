function(add_folder_files)
  cmake_parse_arguments(PARSE_ARGV 0 ARG "" "DIR;TARGET;IDE_FOLDER" "PATTERNS")

  if(ARG_UNPARSED_ARGUMENTS)
    message(FATAL_ERROR "add_folder_files: Unknown arguments: ${ARG_UNPARSED_ARGUMENTS}")
  endif()

  if(ARG_DIR)
    cmake_path(ABSOLUTE_PATH ARG_DIR NORMALIZE)
  else()
    set(ARG_DIR "${CMAKE_CURRENT_SOURCE_DIR}")
  endif()

  if(ARG_DIR STREQUAL CMAKE_SOURCE_DIR)
    message(FATAL_ERROR "add_folder_files: Cannot be used for the project root directory (${CMAKE_SOURCE_DIR})")
  endif()

  if(NOT ARG_PATTERNS)
    set(ARG_PATTERNS "*")
  endif()

  set(folder_files "")
  foreach(pattern IN LISTS ARG_PATTERNS)
    file(GLOB_RECURSE matched
      LIST_DIRECTORIES false
      CONFIGURE_DEPENDS
      "${ARG_DIR}/${pattern}"
    )
    list(APPEND folder_files ${matched})
  endforeach()

  if(folder_files)
    list(REMOVE_DUPLICATES folder_files)
    source_group(TREE "${ARG_DIR}" FILES ${folder_files})

    if(NOT ARG_TARGET)
      cmake_path(GET ARG_DIR FILENAME ARG_TARGET)
    endif()
    add_custom_target(${ARG_TARGET} SOURCES ${folder_files})

    if(ARG_IDE_FOLDER)
        set_target_properties(${ARG_TARGET} PROPERTIES FOLDER "${ARG_IDE_FOLDER}")
    endif()
  endif()
endfunction()
