import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic


ApplicationWindow {
    id: window
    width: 400; height: 400

    visible: true
    title: qsTr("Easing Curve")
    Rectangle {
        anchors.fill: parent
        color: "lightblue"
        Rectangle {
            y: 150; width: 100; height: 100
            color: "green"

            NumberAnimation on x {
                from: 0; to: 150; duration: 1000
                easing.type: Easing.OutExpo
            }
        }
    }

}
