import QtQuick 2.15

Item {
    id: root

    // Full splash background
    Rectangle {
        anchors.fill: parent
        color: "#0d1117"
    }

    // Everything centered in the screen
    Column {
        anchors.centerIn: parent
        spacing: 32

        // Arch Linux icon
        Image {
            id: archIcon

            anchors.horizontalCenter: parent.horizontalCenter

            source: "images/Arch_Linux_Icon.svg"

            width: 180
            height: 180

            fillMode: Image.PreserveAspectFit
            smooth: true

            // Heartbeat animation
            SequentialAnimation on scale {
                loops: Animation.Infinite

                NumberAnimation {
                    to: 1.08
                    duration: 120
                    easing.type: Easing.OutQuad
                }

                NumberAnimation {
                    to: 0.96
                    duration: 100
                    easing.type: Easing.InOutQuad
                }

                NumberAnimation {
                    to: 1.05
                    duration: 100
                    easing.type: Easing.InOutQuad
                }

                NumberAnimation {
                    to: 1.0
                    duration: 180
                    easing.type: Easing.OutQuad
                }

                PauseAnimation {
                    duration: 700
                }
            }
        }

        // Loading circle
        Item {
            width: 42
            height: 42

            anchors.horizontalCenter: parent.horizontalCenter

            // Circle track
            Rectangle {
                anchors.fill: parent
                radius: width / 2
                color: "transparent"
                border.width: 3
                border.color: "#30363d"
            }

            // Rotating loading arc
            Canvas {
                id: loader

                anchors.fill: parent

                property real progress: 0.25

                onPaint: {
                    var ctx = getContext("2d")

                    ctx.clearRect(0, 0, width, height)

                    ctx.beginPath()

                    ctx.arc(
                        width / 2,
                        height / 2,
                        width / 2 - 2,
                        -Math.PI / 2,
                        -Math.PI / 2 + progress * Math.PI * 2
                    )

                    ctx.lineWidth = 3
                    ctx.strokeStyle = "#ffffff"
                    ctx.lineCap = "round"
                    ctx.stroke()
                }

                RotationAnimation on rotation {
                    loops: Animation.Infinite
                    from: 0
                    to: 360
                    duration: 1000
                    easing.type: Easing.Linear
                }
            }
        }
    }
}