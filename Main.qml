import QtQuick
import QtQuick.Controls
import QtQuick.Window

Window {
    id: root
    width: 420
    height: 320
    visible: true
    title: "Cuckoo – Double Doors"
    color: "#1a1b26"

    // Outer housing for the clock.
    Rectangle {
        id: clockFace
        anchors.centerIn: parent
        width: 200
        height: 130
        radius: 10
        color: "#24283b"
        border.color: "#7aa2f7"
        border.width: 2

        // Slight inset frame to give the doors a recessed look.
        Rectangle {
            anchors.fill: parent
            anchors.margins: 8
            color: "#1f2335"
            radius: 6
        }

        // Left door panel.
        Rectangle {
            id: leftDoor
            width: (parent.width - 16) / 2
            height: parent.height - 16
            x: 8
            y: 8
            color: "#414868"
            radius: 4
            transformOrigin: Item.Left // rotate from the left hinge edge

            // Small visual handle.
            Rectangle {
                width: 4
                height: 18
                radius: 2
                color: "#565f89"
                anchors.verticalCenter: parent.verticalCenter
                anchors.right: parent.right
                anchors.rightMargin: 6
            }
        }

        // Right door panel.
        Rectangle {
            id: rightDoor
            width: (parent.width - 16) / 2
            height: parent.height - 16
            x: 8 + width
            y: 8
            color: "#414868"
            radius: 4
            transformOrigin: Item.Right // rotate from the right hinge edge

            Rectangle {
                width: 4
                height: 18
                radius: 2
                color: "#565f89"
                anchors.verticalCenter: parent.verticalCenter
                anchors.left: parent.left
                anchors.leftMargin: 6
            }
        }

        // Bird hidden behind the doors until the animation runs.
        Item {
            id: bird
            width: 52
            height: 52
            anchors.horizontalCenter: parent.horizontalCenter
            // Start tucked inside the clock face.
            y: parent.height / 2 - height / 2 + 8
            z: 1
            opacity: 0
            scale: 0.55

            // Body.
            Rectangle {
                anchors.fill: parent
                radius: width / 2
                color: "#e0af68"

                // Beak.
                Rectangle {
                    width: 16
                    height: 9
                    radius: 3
                    color: "#f7768e"
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.left: parent.right
                    anchors.leftMargin: -5
                }

                // Eye.
                Rectangle {
                    width: 9
                    height: 9
                    radius: 4.5
                    color: "#1a1b26"
                    anchors.right: parent.right
                    anchors.rightMargin: 11
                    anchors.top: parent.top
                    anchors.topMargin: 13
                }
            }
        }
    }

    // Full cuckoo sequence: open, pop out, bob, retreat, close.
    SequentialAnimation {
        id: cuckooAnim
        running: false

        // 1) Doors open.
        ParallelAnimation {
            NumberAnimation {
                target: leftDoor
                property: "rotation"
                to: -95
                duration: 480
                easing.type: Easing.OutCubic
            }
            NumberAnimation {
                target: rightDoor
                property: "rotation"
                to: 95
                duration: 480
                easing.type: Easing.OutCubic
            }
        }

        // 2) Bird moves out and fades in.
        ParallelAnimation {
            NumberAnimation {
                target: bird
                property: "y"
                to: clockFace.height / 2 - bird.height / 2 - 48
                duration: 420
                easing.type: Easing.OutBack
            }
            NumberAnimation {
                target: bird
                property: "opacity"
                to: 1
                duration: 220
            }
            NumberAnimation {
                target: bird
                property: "scale"
                to: 1.05
                duration: 420
                easing.type: Easing.OutBack
            }
        }

        // 3) Two quick bob motions.
        SequentialAnimation {
            NumberAnimation {
                target: bird
                property: "y"
                to: clockFace.height / 2 - bird.height / 2 - 58
                duration: 110
                easing.type: Easing.InOutQuad
            }
            NumberAnimation {
                target: bird
                property: "y"
                to: clockFace.height / 2 - bird.height / 2 - 48
                duration: 110
                easing.type: Easing.InOutQuad
            }
            PauseAnimation { duration: 160 }
            NumberAnimation {
                target: bird
                property: "y"
                to: clockFace.height / 2 - bird.height / 2 - 58
                duration: 110
                easing.type: Easing.InOutQuad
            }
            NumberAnimation {
                target: bird
                property: "y"
                to: clockFace.height / 2 - bird.height / 2 - 48
                duration: 110
                easing.type: Easing.InOutQuad
            }
        }

        PauseAnimation { duration: 380 }

        // 4) Bird moves back in.
        ParallelAnimation {
            NumberAnimation {
                target: bird
                property: "y"
                to: clockFace.height / 2 - bird.height / 2 + 8
                duration: 340
                easing.type: Easing.InCubic
            }
            NumberAnimation {
                target: bird
                property: "opacity"
                to: 0
                duration: 260
            }
            NumberAnimation {
                target: bird
                property: "scale"
                to: 0.55
                duration: 340
            }
        }

        // 5) Doors close.
        ParallelAnimation {
            NumberAnimation {
                target: leftDoor
                property: "rotation"
                to: 0
                duration: 420
                easing.type: Easing.InCubic
            }
            NumberAnimation {
                target: rightDoor
                property: "rotation"
                to: 0
                duration: 420
                easing.type: Easing.InCubic
            }
        }
    }

    Button {
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottomMargin: 22
        text: "Cuckoo!"
        onClicked: if (!cuckooAnim.running) cuckooAnim.start()
    }

    // Play once on startup so the scene feels alive immediately.
    Timer {
        interval: 700
        running: true
        onTriggered: cuckooAnim.start()
    }
}