import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic


ApplicationWindow {
    id: window
    width: 200; height: 200; color: "#000040"
    visible: true
    title: qsTr("Parallel Animation")

    Rectangle {
        anchors.centerIn: parent

        Image {
            id: rocket
            anchors.centerIn: parent
            source: Qt.resolvedUrl("rocket.png")
        }

        ParallelAnimation {
            NumberAnimation {
                target: rocket; properties: "scale"
                from: 0.5; to: 1.0; duration: 1000
            }
            NumberAnimation {
                target: rocket; properties: "opacity"
                from: 0.0; to: 1.0; duration: 1000
            }
            running: true
        }
    }
}
