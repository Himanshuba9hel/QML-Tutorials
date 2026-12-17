import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic


ApplicationWindow {
    id: window
    width : 200
    height : 200
    visible: true
    title: qsTr("Mixed Animation")
    color : "black"
    Rectangle {
      anchors.centerIn: parent

      Image {
        id : rocket
        source: Qt.resolvedUrl("launch.svg")
        anchors.centerIn : parent

        ParallelAnimation {
          running : true
          SequentialAnimation {
            NumberAnimation { target : rocket; property:"opacity"; to : 0; duration : 1000 }
            PauseAnimation { duration: 500 }
          }
          SequentialAnimation {
            PauseAnimation { duration: 500 }
            NumberAnimation { target : rocket; property:"scale"; to : 0; duration : 1000 }
          }
        }
      }
    }


}
