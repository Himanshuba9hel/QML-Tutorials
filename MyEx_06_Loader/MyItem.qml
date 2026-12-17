import QtQuick

Rectangle {
    id: myItem
    signal message(msg: string)

    width: 100
    height: 100
    color: "red"

    MouseArea {
        anchors.fill: parent
        onClicked: myItem.message("clicked!")
    }
}