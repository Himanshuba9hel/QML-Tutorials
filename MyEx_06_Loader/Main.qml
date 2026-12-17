import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic

ApplicationWindow {
    id: window
    visible: true
    title: qsTr("Loader Example")

    Loader {
        id: myLoader
        source: "MyItem.qml"
        anchors.centerIn: parent
    }

    width: myLoader.width + 40
    height: myLoader.height + 40

    Connections {
        target: myLoader.item
        function onMessage(msg) {
            console.log(msg)
        }
    }
}