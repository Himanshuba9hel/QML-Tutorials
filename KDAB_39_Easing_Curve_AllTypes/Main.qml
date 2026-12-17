import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    id: root
    width: 820
    height: 700
    visible: true
    title: "QML Easing Image Buttons"

    // 1. Model mapping all 41 easing types to res/<Name>.png
    ListModel {
        id: easingModel
        ListElement { name: "Linear";       curve: Easing.Linear }

        ListElement { name: "InQuad";       curve: Easing.InQuad }
        ListElement { name: "OutQuad";      curve: Easing.OutQuad }
        ListElement { name: "InOutQuad";    curve: Easing.InOutQuad }
        ListElement { name: "OutInQuad";    curve: Easing.OutInQuad }

        ListElement { name: "InCubic";      curve: Easing.InCubic }
        ListElement { name: "OutCubic";     curve: Easing.OutCubic }
        ListElement { name: "InOutCubic";   curve: Easing.InOutCubic }
        ListElement { name: "OutInCubic";   curve: Easing.OutInCubic }

        ListElement { name: "InQuart";      curve: Easing.InQuart }
        ListElement { name: "OutQuart";     curve: Easing.OutQuart }
        ListElement { name: "InOutQuart";   curve: Easing.InOutQuart }
        ListElement { name: "OutInQuart";   curve: Easing.OutInQuart }

        ListElement { name: "InQuint";      curve: Easing.InQuint }
        ListElement { name: "OutQuint";     curve: Easing.OutQuint }
        ListElement { name: "InOutQuint";   curve: Easing.InOutQuint }
        ListElement { name: "OutInQuint";   curve: Easing.OutInQuint }

        ListElement { name: "InSine";       curve: Easing.InSine }
        ListElement { name: "OutSine";      curve: Easing.OutSine }
        ListElement { name: "InOutSine";    curve: Easing.InOutSine }
        ListElement { name: "OutInSine";    curve: Easing.OutInSine }

        ListElement { name: "InExpo";       curve: Easing.InExpo }
        ListElement { name: "OutExpo";      curve: Easing.OutExpo }
        ListElement { name: "InOutExpo";    curve: Easing.InOutExpo }
        ListElement { name: "OutInExpo";    curve: Easing.OutInExpo }

        ListElement { name: "InCirc";       curve: Easing.InCirc }
        ListElement { name: "OutCirc";      curve: Easing.OutCirc }
        ListElement { name: "InOutCirc";    curve: Easing.InOutCirc }
        ListElement { name: "OutInCirc";    curve: Easing.OutInCirc }

        ListElement { name: "InElastic";    curve: Easing.InElastic }
        ListElement { name: "OutElastic";   curve: Easing.OutElastic }
        ListElement { name: "InOutElastic"; curve: Easing.InOutElastic }
        ListElement { name: "OutInElastic"; curve: Easing.OutInElastic }

        ListElement { name: "InBack";       curve: Easing.InBack }
        ListElement { name: "OutBack";      curve: Easing.OutBack }
        ListElement { name: "InOutBack";    curve: Easing.InOutBack }
        ListElement { name: "OutInBack";    curve: Easing.OutInBack }

        ListElement { name: "InBounce";     curve: Easing.InBounce }
        ListElement { name: "OutBounce";    curve: Easing.OutBounce }
        ListElement { name: "InOutBounce";  curve: Easing.InOutBounce }
        ListElement { name: "OutInBounce";  curve: Easing.OutInBounce }
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 12
        spacing: 12

        // 2. Grid of Image Buttons
        GridView {
            id: buttonGrid
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true
            cellWidth: 110
            cellHeight: 90
            model: easingModel

            delegate: AbstractButton {
                id: btn
                width: buttonGrid.cellWidth - 8
                height: buttonGrid.cellHeight - 8

                background: Rectangle {
                    radius: 8
                    color: btn.pressed ? "#d0e8ff" : (btn.hovered ? "#f0f4f8" : "#ffffff")
                    border.color: currentEasingLabel.text === model.name ? "#0078d4" : "#cccccc"
                    border.width: currentEasingLabel.text === model.name ? 2 : 1
                }

                contentItem: ColumnLayout {
                    spacing: 4
                    Image {
                        Layout.alignment: Qt.AlignHCenter
                        Layout.preferredWidth: 48
                        Layout.preferredHeight: 48
                        fillMode: Image.PreserveAspectFit
                        // Adjust path to "qrc:/res/" + model.name + ".png" if using Qt Resource System (.qrc)
                        source: "res/" + model.name + ".png"
                    }
                    Label {
                        Layout.fillWidth: true
                        horizontalAlignment: Text.AlignHCenter
                        text: model.name
                        font.pixelSize: 11
                        elide: Text.ElideRight
                    }
                }

                onClicked: {
                    currentEasingLabel.text = model.name
                    targetAnim.stop()
                    targetObject.x = 16
                    targetAnim.easing.type = model.curve
                    targetAnim.start()
                }
            }
        }

        // 3. Bottom Stage & Animation Target Object
        Rectangle {
            id: stage
            Layout.fillWidth: true
            Layout.preferredHeight: 110
            radius: 10
            color: "#1e1e2e"
            border.color: "#313244"

            Label {
                id: currentEasingLabel
                anchors.top: parent.top
                anchors.left: parent.left
                anchors.margins: 10
                color: "#cdd6f4"
                font.bold: true
                text: "Click any easing button above"
            }

            // Track line
            Rectangle {
                anchors.verticalCenter: parent.verticalCenter
                anchors.verticalCenterOffset: 10
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.margins: 24
                height: 2
                color: "#45475a"
            }

            // Object on which the animation is performed
            Rectangle {
                id: targetObject
                width: 44
                height: 44
                radius: 22
                x: 16
                anchors.verticalCenter: parent.verticalCenter
                anchors.verticalCenterOffset: 10
                color: "#89b4fa"

                NumberAnimation {
                    id: targetAnim
                    target: targetObject
                    property: "x"
                    from: 16
                    to: stage.width - targetObject.width - 16
                    duration: 1200
                    easing.type: Easing.Linear
                }
            }
        }
    }
}
