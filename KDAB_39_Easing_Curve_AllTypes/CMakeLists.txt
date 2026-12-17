cmake_minimum_required(VERSION 3.16)

project(KDAB_39_Easing_Curve_AllTypes VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.10)

# Content of downloaded design from Figma to Qt or similar
if (EXISTS "${CMAKE_CURRENT_LIST_DIR}/importedcontent/CMakeLists.txt")
    add_subdirectory(${CMAKE_CURRENT_LIST_DIR}/importedcontent)
endif()

qt_add_executable(appKDAB_39_Easing_Curve_AllTypes
    main.cpp
)

qt_add_qml_module(appKDAB_39_Easing_Curve_AllTypes
    URI KDAB_39_Easing_Curve_AllTypes
    QML_FILES
        Main.qml
        RESOURCES res/InBack.png res/InBounce.png res/InCirc.png res/InCubic.png res/InElastic.png res/InExpo.png res/InOutBack.png res/InOutBounce.png res/InOutCirc.png res/InOutCubic.png res/InOutElastic.png res/InOutExpo.png res/InOutQuad.png res/InOutQuart.png res/InOutQuint.png res/InOutSine.png res/InQuad.png res/InQuart.png res/InQuint.png res/InSine.png res/Linear.png res/OutBack.png res/OutBounce.png res/OutCirc.png res/OutCubic.png res/OutElastic.png res/OutExpo.png res/OutInBack.png res/OutInBounce.png res/OutInCirc.png res/OutInCubic.png res/OutInElastic.png res/OutInExpo.png res/OutInQuad.png res/OutInQuart.png res/OutInQuint.png res/OutInSine.png res/OutQuad.png res/OutQuart.png res/OutQuint.png res/OutSine.png
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appKDAB_39_Easing_Curve_AllTypes PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appKDAB_39_Easing_Curve_AllTypes
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appKDAB_39_Easing_Curve_AllTypes
    PRIVATE Qt6::Quick
)

install(TARGETS appKDAB_39_Easing_Curve_AllTypes
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
