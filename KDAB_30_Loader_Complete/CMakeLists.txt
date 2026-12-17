cmake_minimum_required(VERSION 3.16)

project(KDAB_30_Loader_Complete VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.10)

qt_add_executable(appKDAB_30_Loader_Complete
    main.cpp
)

qt_add_qml_module(appKDAB_30_Loader_Complete
    URI KDAB_30_Loader_Complete
    QML_FILES
        Main.qml
        SignalEmitterItem.qml
        KeyReaderItem.qml
        DelegateCard.qml
        BehaviorBox.qml
        NonVisualConfig.qml
)

target_link_libraries(appKDAB_30_Loader_Complete
    PRIVATE Qt6::Quick
)