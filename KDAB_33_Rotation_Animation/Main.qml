import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic

ApplicationWindow {
    id: window
    width: 120
    height: 120
    visible: true
    title: qsTr("Rotation Animation")

    Image {
        id: ball
        source: Qt.resolvedUrl("ball.png")
        anchors.centerIn: parent
        smooth: true

        RotationAnimation on rotation {
            from: 45
            to: 315
            direction: RotationAnimation.Shortest
            duration: 1000
        }
    }
}