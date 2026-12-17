cmake_minimum_required(VERSION 3.16)

project(KDAB_29_Loader_Source_Vs_Component VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.10)

qt_add_executable(appKDAB_29_Loader_Source_Vs_Component
    main.cpp
)

qt_add_qml_module(appKDAB_29_Loader_Source_Vs_Component
    URI KDAB_29_Loader_Source_Vs_Component
    QML_FILES
        Main.qml
        StatusCard.qml
)

set_target_properties(appKDAB_29_Loader_Source_Vs_Component PROPERTIES
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appKDAB_29_Loader_Source_Vs_Component
    PRIVATE Qt6::Quick
)

install(TARGETS appKDAB_29_Loader_Source_Vs_Component
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)