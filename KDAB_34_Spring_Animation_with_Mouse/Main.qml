import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic


ApplicationWindow {
    id: window
    width: 300; height: 300
    visible: true
    title: qsTr("Spring Animation ")

    Rectangle {
        color: "lightblue"
        anchors.fill: parent

        Rectangle {
            id: rect
            x: 100; y: 100
            width: 50; height: 50
            color: "red"

            Behavior on x { SpringAnimation { spring: 1; damping: 0.2 } }
            Behavior on y { SpringAnimation { spring: 2; damping: 0.2 } }
        }

        MouseArea {
            anchors.fill: parent
            onClicked: (mouse) => {
                rect.x = mouse.x - rect.width / 2
                rect.y = mouse.y - rect.height / 2
            }
        }
    }
}