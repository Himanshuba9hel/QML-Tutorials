import QtQuick

Rectangle {
    id: root
    signal message(msg: string)

    implicitWidth: 220
    implicitHeight: 44
    color: "#e2e8f0"
    radius: 4

    Text {
        anchors.centerIn: parent
        text: qsTr("Click to emit signal")
    }

    MouseArea {
        anchors.fill: parent
        onClicked: root.message("clicked from SignalEmitterItem!")
    }
}