cmake_minimum_required(VERSION 3.15)
project(mue_maya_plugins)

set(CMAKE_CXX_STANDARD 17)

# mayaversion を受け取る
set(MAYA_VERSION "" CACHE STRING "Maya version (e.g. 2023, 2024)")

if(NOT MAYA_VERSION)
    message(FATAL_ERROR "Please specify MAYA_VERSION, e.g. -DMAYA_VERSION=2023")
endif()

# Maya installation directory (can be overridden with -DMAYA_LOCATION)
set(MAYA_LOCATION
    "C:/Program Files/Autodesk/Maya${MAYA_VERSION}"
    CACHE PATH "Maya installation directory"
)

message(STATUS "Using MAYA_LOCATION=${MAYA_LOCATION}")

if(NOT EXISTS "${MAYA_LOCATION}/include/maya/MFnPlugin.h")
    message(FATAL_ERROR "Maya ${MAYA_VERSION} not found at ${MAYA_LOCATION}")
endif()

add_library(mue_maya_plugins SHARED
    src/pluginMain.cpp
    src/choiceTransform.cpp
    src/ikTwoBone.cpp
    src/bendDriver.cpp
    src/SDKRotate.cpp
    src/greaterThan.cpp
    src/if.cpp
    src/SDKVector.cpp
    src/BlendWeightedRotate.cpp
    src/BlendWeightedVector.cpp
    src/BlendWeightedScale.cpp
    src/halfBend.cpp
)

target_include_directories(mue_maya_plugins PRIVATE
    "${MAYA_LOCATION}/include"
    "${CMAKE_CURRENT_SOURCE_DIR}/include"
)

target_link_libraries(mue_maya_plugins
    "${MAYA_LOCATION}/lib/Foundation.lib"
    "${MAYA_LOCATION}/lib/OpenMaya.lib"
)

set_target_properties(mue_maya_plugins PROPERTIES
    SUFFIX ".mll"
    RUNTIME_OUTPUT_DIRECTORY_RELEASE
        "${CMAKE_CURRENT_SOURCE_DIR}/plug-ins/${MAYA_VERSION}"
)