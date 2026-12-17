import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic

ApplicationWindow {
    id: window
    width: 460
    height: 340
    visible: true
    title: qsTr("Loader: source vs. sourceComponent (id)")

    // Component defined with an id for loading via sourceComponent
    Component {
        id: inlineBadgeComponent

        Rectangle {
            id: badgeRoot
            property string message: qsTr("Loaded from Component id: inlineBadgeComponent")
            implicitWidth: 360
            implicitHeight: 56
            radius: 6
            color: "#e6fffa"
            border.color: "#2c7a7b"
            border.width: 2

            Label {
                anchors.centerIn: parent
                text: badgeRoot.message
                color: "#234e52"
            }
        }
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 16
        spacing: 12

        RowLayout {
            spacing: 10

            Button {
                text: qsTr("Load via source")
                onClicked: {
                    sourceLoader.sourceComponent = undefined
                    sourceLoader.source = "StatusCard.qml"
                }
            }

            Button {
                text: qsTr("Load via Component id")
                onClicked: {
                    sourceLoader.source = ""
                    sourceLoader.sourceComponent = inlineBadgeComponent
                }
            }

            Button {
                text: qsTr("Unload")
                onClicked: {
                    sourceLoader.source = ""
                    sourceLoader.sourceComponent = undefined
                }
            }
        }

        Loader {
            id: sourceLoader
            Layout.fillWidth: true
            Layout.preferredHeight: 64
            source: "StatusCard.qml"

            onLoaded: {
                if (item && "labelText" in item) {
                    item.accentColor = "#2f855a"
                }
            }
        }

        Label {
            Layout.fillWidth: true
            text: qsTr("Active Loader status: ") + sourceLoader.status
            color: "#4a5568"
        }

        Label {
            Layout.fillWidth: true
            wrapMode: Text.WordWrap
            text: sourceLoader.item
                  ? qsTr("Loaded item type: ") + sourceLoader.item
                  : qsTr("No item currently loaded")
        }
    }
}