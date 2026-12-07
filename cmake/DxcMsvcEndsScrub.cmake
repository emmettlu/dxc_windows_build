# dxc_windows_build: final scrub of PDB/debug flags after HandleLLVMOptions
if(MSVC)
  macro(_dxc_wb_scrub v)
    if(DEFINED ${v})
      string(REGEX REPLACE "(^| )[/-]Z[iI7]( |$)" " " ${v} "${${v}}")
      string(REGEX REPLACE "(^| )[/-]DEBUG(:[^ ]*)?( |$)" " " ${v} "${${v}}")
      string(REGEX REPLACE "  +" " " ${v} "${${v}}")
      string(STRIP "${${v}}" ${v})
    endif()
  endmacro()
  foreach(_v
      CMAKE_C_FLAGS_RELEASE CMAKE_CXX_FLAGS_RELEASE
      CMAKE_EXE_LINKER_FLAGS_RELEASE CMAKE_SHARED_LINKER_FLAGS_RELEASE
      CMAKE_MODULE_LINKER_FLAGS_RELEASE)
    _dxc_wb_scrub(${_v})
  endforeach()
  set(CMAKE_CXX_FLAGS_RELEASE "${CMAKE_CXX_FLAGS_RELEASE}" CACHE STRING "" FORCE)
  set(CMAKE_C_FLAGS_RELEASE "${CMAKE_C_FLAGS_RELEASE}" CACHE STRING "" FORCE)
  set(CMAKE_EXE_LINKER_FLAGS_RELEASE "${CMAKE_EXE_LINKER_FLAGS_RELEASE} /DEBUG:NONE /OPT:REF /OPT:ICF" CACHE STRING "" FORCE)
  set(CMAKE_SHARED_LINKER_FLAGS_RELEASE "${CMAKE_SHARED_LINKER_FLAGS_RELEASE} /DEBUG:NONE /OPT:REF /OPT:ICF" CACHE STRING "" FORCE)
  message(STATUS "dxc_windows_build: final PDB scrub applied")
endif()
