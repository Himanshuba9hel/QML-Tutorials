import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic

Rectangle {
    width: 680
    height: 240

    Rectangle {
        id: focusBox
        anchors {
            verticalCenter: parent.verticalCenter
            left: parent.left
            leftMargin: 20
        }
        width: 200
        height: 200
        property bool highlighted: focusArea.containsMouse || clickArea.pressed
        color: highlighted ? "lightgreen" : "green"

        Text {
            anchors.centerIn: parent
            text: qsTr("Observe my color")
        }
    }

    Rectangle {
        anchors.centerIn: parent
        width: 200
        height: 200
        color: "yellow"

        MouseArea {
            id: focusArea
            anchors.fill: parent
            hoverEnabled: true
        }

        Text {
            anchors.centerIn: parent
            text: qsTr("Move\ninto me")
        }
    }

    Rectangle {
        anchors {
            verticalCenter: parent.verticalCenter
            right: parent.right
            rightMargin: 20
        }
        width: 200
        height: 200
        color: "black"

        MouseArea {
            id: clickArea
            anchors.fill: parent
        }

        Text {
            color: "white"
            anchors.centerIn: parent
            text: qsTr("Click\nme")
        }
    }
}