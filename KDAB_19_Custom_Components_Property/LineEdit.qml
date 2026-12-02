import QtQuick

Rectangle {
    property alias text: textInput.text

    border.color: "green"
    color: "white"
    radius: 4
    smooth: true
    clip: true

    TextInput {
        id: textInput
        anchors.fill: parent
        anchors.margins: 2
        text: "Enter text..."
        color: focus ? "black" : "gray"
        font.pixelSize: Math.max(10, parent.height - 4)
    }
}