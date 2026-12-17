import QtQuick
import QtQuick.Controls.Basic

Rectangle {
    id: card
    property string labelText: qsTr("Loaded from StatusCard.qml (source)")
    property color accentColor: "#2b6cb0"

    implicitWidth: 360
    implicitHeight: 56
    radius: 6
    color: "#edf2f7"
    border.color: accentColor
    border.width: 2

    Row {
        anchors.fill: parent
        anchors.margins: 10
        spacing: 10

        Rectangle {
            width: 14
            height: 14
            radius: 7
            color: card.accentColor
            anchors.verticalCenter: parent.verticalCenter
        }

        Label {
            text: card.labelText
            color: "#1a202c"
            anchors.verticalCenter: parent.verticalCenter
        }
    }
}