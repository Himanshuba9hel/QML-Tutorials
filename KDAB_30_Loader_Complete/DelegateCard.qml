import QtQuick

Rectangle {
    property int itemIndex: -1
    property string itemLabel: ""
    implicitHeight: 28
    color: "#f7fafc"
    border.color: "#cbd5e0"

    Text {
        anchors.verticalCenter: parent.verticalCenter
        anchors.left: parent.left
        anchors.leftMargin: 8
        text: "Delegate #" + itemIndex + ": " + itemLabel
    }
}