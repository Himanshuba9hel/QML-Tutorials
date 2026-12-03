import QtQuick

Item {
    id: root
    signal checked(checkValue: bool)

    width: textItem.width + checkImage.width + textItem.anchors.leftMargin
    height: checkImage.height

    Image {
        id: checkImage
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        source: toggleArea.__checked ? "checked.svg" : "unchecked.svg"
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
        id: toggleArea
        anchors.fill: parent

        property bool __checked: false

        onClicked: {
            __checked = !__checked
            root.checked(__checked)
        }
    }
}