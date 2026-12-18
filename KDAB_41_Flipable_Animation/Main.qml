import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic


ApplicationWindow {
    id: window
    color: "black"
    width: 200
    height: 200
    visible: true
    title: qsTr("Flipable Animation")

    //--> slide
    Flipable {
        id: flipable
        anchors.centerIn: parent
        property bool flipped: false

        front: Rectangle { //--> collapse
            color: "green"
            width: 100
            height: 100
            anchors.centerIn: parent
            Text {
                id: text1
                anchors.centerIn: parent
                text: qsTr("Front")
            }
        } //<-- collapse
        back: Rectangle { //--> collapse
            color: "red"
            width: 100
            height: 100
            anchors.centerIn: parent
            Text {
                id: text2
                anchors.centerIn: parent
                text: qsTr("Back")
                // rotation: 180
            }
        } //<-- collapse

        transform: Rotation {
            axis.x: 1; axis.y: 0; axis.z: 0
            angle: flipable.flipped ? 180 : 0

            Behavior on angle {
                NumberAnimation { duration: 500 }
            }
        }
    }
    //<-- slide
    MouseArea {
        anchors.fill: parent
        onClicked: flipable.flipped = !flipable.flipped
    }
}

