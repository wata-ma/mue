cmake_minimum_required(VERSION 3.15)
project(mue_maya_plugins)

set(CMAKE_CXX_STANDARD 17)

set(MAYA_LOCATION $ENV{MAYA_LOCATION})

message(STATUS "SOURCE_DIR=${CMAKE_CURRENT_SOURCE_DIR}")

add_library(mue_maya_plugins SHARED
    src/pluginMain.cpp
    src/choiceTransform.cpp
    src/ikTwoBone.cpp
    src/bendDriver.cpp
    src/SDKRotate.cpp
    src/greaterThan.cpp
    src/if.cpp
    src/SDKVector.cpp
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
)