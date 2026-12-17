import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic


ApplicationWindow {
    id: window
    width: 400; height: 400;
    visible: true
    title: qsTr("Animation 2")

    Rectangle {
        anchors.fill: parent
        color: "lightblue"

        Rectangle {
            id: rect
            x: 300; y: 300
            width: 100; height: 100
            /*   Rotation Experiment Start   */
            RotationAnimation on rotation {
                from: 0; to: 360
                direction: RotationAnimation.Numerical
                duration: 1000
            }
            /*   Rotation Experiment End     */
        }
        /*   Mouse Experiment Start   */
        /*   Mouse Experiment End     */
        MouseArea {
            anchors.fill: parent
            onClicked: {
                anim.to = (rect.x === 150 ? 0 : 150)
                anim.running = true
            }
        }
        /*   Mouse Experiment End     */

        /*   Color Experiment Start   */
        ColorAnimation {
            target: rect
            property: "color"
            // from: "white"
            // to: "black"
            from: Qt.rgba(0,0.5,0,1)
            to: Qt.rgba(1,1,1,1)
            duration: 1000
            running: true
        }
        /*   Color Experiment End     */

        NumberAnimation {
            id: anim
            target: rect
            properties: "x,y"
            to: 150; duration: 1000
            /*   Mouse Experiment Start   */
            // running: true  // Not Required
            /*   Mouse Experiment End     */

        }
    }

}
