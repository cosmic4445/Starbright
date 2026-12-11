import QtQuick 2.15
import calamares.slideshow 1.0

Presentation {
    id: presentation

    function onActivate() {}
    function onLeave() {}

    Timer {
        interval: 7000
        running: presentation.activatedInCalamares
        repeat: true
        onTriggered: presentation.goToNextSlide()
    }

    Slide {
        Rectangle {
            anchors.fill: parent
            color: "#04161a"

            Image {
                id: mark
                source: "logo.png"
                width: 96
                height: 96
                anchors.centerIn: parent
                anchors.verticalCenterOffset: -30
            }

            Text {
                text: "Starbright is settling in"
                color: "#e6f8f7"
                font.pixelSize: 22
                anchors.top: mark.bottom
                anchors.topMargin: 24
                anchors.horizontalCenter: parent.horizontalCenter
            }
        }
    }

    Slide {
        Rectangle {
            anchors.fill: parent
            color: "#04161a"

            Image {
                id: mark
                source: "logo.png"
                width: 96
                height: 96
                anchors.centerIn: parent
                anchors.verticalCenterOffset: -30
            }

            Text {
                text: "Double-click any .exe and it runs with Wine"
                color: "#e6f8f7"
                font.pixelSize: 22
                anchors.top: mark.bottom
                anchors.topMargin: 24
                anchors.horizontalCenter: parent.horizontalCenter
            }
        }
    }

    Slide {
        Rectangle {
            anchors.fill: parent
            color: "#04161a"

            Image {
                id: mark
                source: "logo.png"
                width: 96
                height: 96
                anchors.centerIn: parent
                anchors.verticalCenterOffset: -30
            }

            Text {
                text: "Right-click the desktop to add widgets"
                color: "#e6f8f7"
                font.pixelSize: 22
                anchors.top: mark.bottom
                anchors.topMargin: 24
                anchors.horizontalCenter: parent.horizontalCenter
            }
        }
    }

    Slide {
        Rectangle {
            anchors.fill: parent
            color: "#04161a"

            Image {
                id: mark
                source: "logo.png"
                width: 96
                height: 96
                anchors.centerIn: parent
                anchors.verticalCenterOffset: -30
            }

            Text {
                text: "Every colour, panel and animation can be changed in System Settings"
                color: "#e6f8f7"
                font.pixelSize: 22
                anchors.top: mark.bottom
                anchors.topMargin: 24
                anchors.horizontalCenter: parent.horizontalCenter
            }
        }
    }
}
