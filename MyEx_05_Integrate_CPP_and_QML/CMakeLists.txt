cmake_minimum_required(VERSION 3.16)

project(MyEx_05_Integrate_CPP_and_QML VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick QuickControls2)

qt_standard_project_setup(REQUIRES 6.5)

qt_add_executable(appMyEx_05_Integrate_CPP_and_QML
    main.cpp
)

qt_add_qml_module(appMyEx_05_Integrate_CPP_and_QML
    URI MyEx_05_Integrate_CPP_and_QML
    QML_FILES
        Main.qml
    SOURCES
    Backend.h
    Backend.cpp
)

set_target_properties(appMyEx_05_Integrate_CPP_and_QML PROPERTIES
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appMyEx_05_Integrate_CPP_and_QML PRIVATE Qt6::Quick Qt6::QuickControls2)

include(GNUInstallDirs)
install(TARGETS appMyEx_05_Integrate_CPP_and_QML
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)