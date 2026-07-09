import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic


Button {
    id: control

    property string buttonText: "Button"

    Layout.alignment: Qt.AlignHCenter
    Layout.fillWidth: true
    Layout.maximumWidth: 350

    contentItem: Text {
        text: control.buttonText
        color: "white"
        font.bold: true
        font.pixelSize: 16
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }

    background: Rectangle {
        implicitHeight: 55
        radius: 12
        gradient: Gradient {
            orientation: Gradient.Horizontal
            GradientStop { position: 0.0; color: "#D61355" }
            GradientStop { position: 1.0; color: "#FF0000" }
        }
    }
}