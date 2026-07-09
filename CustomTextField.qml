import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic


ColumnLayout {
    id: root


    property string labelText: "Label"
    property string placeholderText: "Type here..."
    property bool isPassword: false

    spacing: 8
    Layout.fillWidth: true

    Text {
        text: root.labelText
        font.pixelSize: 14
        font.bold: true
        color: "#000000"
    }

    TextField {
        Layout.fillWidth: true
        placeholderText: root.placeholderText
        font.pixelSize: 14


        echoMode: root.isPassword ? TextInput.Password : TextInput.Normal

        background: Rectangle {
            implicitHeight: 50
            radius: 8
            border.color: "#E0E0E0"
            border.width: 1
            color: "#FAFAFA"
        }
    }
}