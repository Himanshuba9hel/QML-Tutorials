import QtQuick

Rectangle {
    id: rect
    color: "red"
    width: 24
    height: 24

    // setSource(..., { "color": "blue" }) sets initial properties BEFORE
    // object creation completes, so this Behavior on color does NOT trigger
    // on initial load (unlike assigning rect.color = "blue" afterward).
    Behavior on color {
        NumberAnimation {
            target: rect
            property: "width"
            to: rect.width + 20
            duration: 150
        }
    }
}