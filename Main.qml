import QtQuick
import QtQuick.Controls.Basic

ApplicationWindow {
    id: window
    width: 375
    height: 812
    visible: true
    color: "#FFFFFF"

    StackView {
        id: stackView
        anchors.fill: parent

        initialItem: "Onboardingscreen.qml"
    }
}