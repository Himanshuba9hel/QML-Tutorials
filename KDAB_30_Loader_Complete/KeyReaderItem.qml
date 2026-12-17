import QtQuick

Item {
    id: root
    implicitWidth: 220
    implicitHeight: 36

    // Loader is a focus scope: both Loader.focus and inner Item.focus must be true
    // for the inner item to receive active focus.
    Item {
        id: keyTarget
        anchors.fill: parent
        focus: true

        Rectangle {
            anchors.fill: parent
            color: keyTarget.activeFocus ? "#c6f6d5" : "#edf2f7"
            border.color: "#2f855a"

            Text {
                anchors.centerIn: parent
                text: keyTarget.activeFocus
                      ? qsTr("KeyReader focused (type keys)")
                      : qsTr("KeyReader unfocused")
            }
        }

        Keys.onPressed: (event) => {
            console.log("KeyReader captured:", event.text)
            // Accepting the event prevents propagation up to the Loader / parent.
            event.accepted = true
        }
    }
}