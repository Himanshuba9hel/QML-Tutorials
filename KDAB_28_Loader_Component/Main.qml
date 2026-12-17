import QtQuick

Window {
    width: 300
    height: 115
    visible: true
    title: qsTr("Loader Component")

    Rectangle {
        anchors.fill: parent

        Component {
            id: lineEditComponent

            LineEdit {
                text: "Hello World"
                onReturnPressed: (text) => {
                    txt2.text = "Return Pressed: " + text
                }
            }
        }

        Loader {
            id: loader
            sourceComponent: lineEditComponent
            anchors {
                left: parent.left
                right: parent.right
                top: parent.top
            }
        }

        Text {
            id: txt1
            text: "Binding: " + (loader.item ? loader.item.text : "")
            anchors {
                left: parent.left
                right: parent.right
                top: loader.bottom
                margins: 5
            }
        }

        Text {
            id: txt2
            anchors {
                left: parent.left
                right: parent.right
                top: txt1.bottom
                margins: 5
            }
        }
    }
}