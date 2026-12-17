import QtQuick

// Loader is not limited to visual Items; it can instantiate non-visual QtObjects too.
QtObject {
    property string tag: "NonVisualConfig loaded"
    property int version: 1
}