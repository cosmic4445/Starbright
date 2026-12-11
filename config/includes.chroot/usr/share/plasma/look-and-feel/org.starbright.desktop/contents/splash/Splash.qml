import QtQuick

Rectangle {
    id: root
    property int stage

    gradient: Gradient {
        GradientStop { position: 0; color: "#04161a" }
        GradientStop { position: 1; color: "#0a3236" }
    }

    Image {
        id: star
        source: "images/star.svg"
        sourceSize: Qt.size(160, 160)
        anchors.centerIn: parent
        anchors.verticalCenterOffset: -40
        opacity: 0
        scale: 0.5

        SequentialAnimation on rotation {
            loops: Animation.Infinite
            NumberAnimation { from: -6; to: 6; duration: 1400; easing.type: Easing.InOutSine }
            NumberAnimation { from: 6; to: -6; duration: 1400; easing.type: Easing.InOutSine }
        }
    }

    Text {
        id: name
        text: "Starbright"
        color: "#e6f8f7"
        font.family: "Sora"
        font.pixelSize: 40
        font.weight: Font.DemiBold
        anchors.top: star.bottom
        anchors.topMargin: 28
        anchors.horizontalCenter: parent.horizontalCenter
        opacity: 0
    }

    Rectangle {
        width: 180
        height: 4
        radius: 2
        color: "#1a3f43"
        anchors.top: name.bottom
        anchors.topMargin: 36
        anchors.horizontalCenter: parent.horizontalCenter

        Rectangle {
            width: parent.width * Math.min(root.stage, 6) / 6
            height: parent.height
            radius: 2
            color: "#2dd4bf"
            Behavior on width { NumberAnimation { duration: 400; easing.type: Easing.OutCubic } }
        }
    }

    ParallelAnimation {
        running: true
        NumberAnimation { target: star; property: "opacity"; to: 1; duration: 600 }
        NumberAnimation { target: star; property: "scale"; to: 1; duration: 900; easing.type: Easing.OutBack }
        NumberAnimation { target: name; property: "opacity"; to: 1; duration: 1000 }
    }
}
