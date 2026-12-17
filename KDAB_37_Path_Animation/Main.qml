import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic

ApplicationWindow {
    id: window
    color: "black"
    width: 800
    height: 400
    visible: true
    title: qsTr("Path Animation")

    Image {
            id: rocket
            source: Qt.resolvedUrl("rocket.png")
            transformOrigin: Item.Center
    }

    PathAnimation {
        id: pathAnim
        running: true
        duration: 3000
        loops: Animation.Infinite
        target: rocket
        orientation: PathAnimation.TopFirst
        anchorPoint: Qt.point(rocket.width / 2, rocket.height / 2)

        path: Path {
            startX: 100
            startY: window.height / 2

            PathCubic {
                id: part1
                x: window.width - 100
                y: window.height / 2
                control1X: 100
                control1Y: 0
                control2X: window.width - 100
                control2Y: window.height
            }

            PathCubic {
                id: part2
                x: 100
                y: window.height / 2
                control1X: window.width - 100
                control1Y: 0
                control2X: 100
                control2Y: window.height
            }
        }
    }

    // First part control points & path visualization --------------------------------

    Rectangle {
        color: "white"
        width: 10
        height: 10
        x: part1.control1X - 5
        y: part1.control1Y - 5
    }

    Text {
        text: "C1"
        color: "white"
        x: part1.control1X
        y: part1.control1Y
        font.pointSize: 30
    }

    Rectangle {
        color: "white"
        width: 10
        height: 10
        x: part1.control2X - 5
        y: part1.control2Y - 5
    }

    Text {
        text: "C2"
        color: "white"
        x: part1.control2X
        y: part1.control2Y - 50
        font.pointSize: 30
    }

    PathView {
        anchors.fill: parent
        path: Path {
            startX: 100
            startY: window.height / 2
            PathCubic {
                x: part1.x
                y: part1.y
                control1X: part1.control1X
                control1Y: part1.control1Y
                control2X: part1.control2X
                control2Y: part1.control2Y
            }
        }
        model: 100
        delegate: Rectangle {
            width: 2
            height: 2
            color: "white"
        }
    }

    // Second part control points & path visualization -------------------------------

    Rectangle {
        color: "red"
        width: 10
        height: 10
        x: part2.control1X - 5
        y: part2.control1Y - 5
    }

    Text {
        text: "C1'"
        color: "red"
        x: part2.control1X
        y: part2.control1Y
        font.pointSize: 30
    }

    Rectangle {
        color: "red"
        width: 10
        height: 10
        x: part2.control2X - 5
        y: part2.control2Y - 5
    }

    Text {
        text: "C2'"
        color: "red"
        x: part2.control2X
        y: part2.control2Y - 50
        font.pointSize: 30
    }

    PathView {
        anchors.fill: parent
        path: Path {
            startX: window.width - 100
            startY: window.height / 2
            PathCubic {
                x: part2.x
                y: part2.y
                control1X: part2.control1X
                control1Y: part2.control1Y
                control2X: part2.control2X
                control2Y: part2.control2Y
            }
        }
        model: 100
        delegate: Rectangle {
            width: 2
            height: 2
            color: "red"
        }
    }
}