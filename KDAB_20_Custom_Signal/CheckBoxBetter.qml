import QtQuick

Item {
    id: root
    property bool checked: false

    width: textItem.width + checkImage.width + textItem.anchors.leftMargin
    height: checkImage.height

    Image {
        id: checkImage
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        source: root.checked ? "checked.svg" : "unchecked.svg"
    }

    Text {
        id: textItem
        anchors.left: checkImage.right
        anchors.leftMargin: 4
        anchors.verticalCenter: checkImage.verticalCenter
        text: qsTr("Option")
        font.pixelSize: Math.max(10, checkImage.height - 4)
    }

    MouseArea {
        anchors.fill: parent
        onClicked: root.checked = !root.checked
    }
}