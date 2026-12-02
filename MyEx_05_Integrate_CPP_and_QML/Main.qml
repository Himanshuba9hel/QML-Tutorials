import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic
import MyEx_05_Integrate_CPP_and_QML

ApplicationWindow {
    id: window
    width: 640
    height: 480
    minimumWidth: 320
    minimumHeight: 280
    visible: true
    title: qsTr("Pseudo-Random number generator")

    property int randNum: 0

    function updateRangeValidation() {
        const low = Number(lowValue.currentValue)
        const high = Number(highValue.currentValue)
        generateButton.enabled = low < high
    }

    Backend {
        id: myBackend
        onNumberEmitted: (num) => {
            window.randNum = num
        }
    }

    Column {
        anchors.centerIn: parent
        spacing: 16

        Text {
            font.pointSize: 11
            anchors.horizontalCenter: parent.horizontalCenter
            text: "Generate a random number between the selected values"
        }

        Row {
            id: myRow
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 15

            ComboBox {
                id: lowValue
                textRole: "value"
                valueRole: "value"
                model: ListModel {
                    ListElement { value: "0" }
                    ListElement { value: "100" }
                    ListElement { value: "200" }
                    ListElement { value: "300" }
                    ListElement { value: "400" }
                    ListElement { value: "500" }
                }
                onCurrentValueChanged: window.updateRangeValidation()
            }

            ComboBox {
                id: highValue
                currentIndex: 1
                textRole: "value"
                valueRole: "value"
                model: ListModel {
                    ListElement { value: "0" }
                    ListElement { value: "100" }
                    ListElement { value: "200" }
                    ListElement { value: "300" }
                    ListElement { value: "400" }
                    ListElement { value: "500" }
                }
                onCurrentValueChanged: window.updateRangeValidation()
            }
        }

        Button {
            id: generateButton
            height: 48
            width: myRow.width
            anchors.horizontalCenter: parent.horizontalCenter
            enabled: Number(lowValue.currentValue) < Number(highValue.currentValue)
            text: enabled ? "Generate!" : "Right number must be larger"

            onClicked: {
                myBackend.generateNumber(Number(lowValue.currentValue), Number(highValue.currentValue))
            }
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            font.pointSize: 16
            font.bold: true
            text: "Generated Number: " + window.randNum
        }
    }
}