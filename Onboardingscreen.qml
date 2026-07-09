import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic


Item {
    id: onboardingPage

    Image {
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        source: "images/Pattern.png"
        fillMode: Image.PreserveAspectFit
    }


    ColumnLayout {
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: bottomNavBar.top
        anchors.margins: 30
        spacing: 20

        Image {
            Layout.alignment: Qt.AlignHCenter
            Layout.fillWidth: true
            Layout.preferredHeight: 350
            source: "images/Illustartion.png"
            fillMode: Image.PreserveAspectFit
        }

        Text {
            Layout.alignment: Qt.AlignHCenter
            text: "Select the\nFavorites Menu"
            font.pixelSize: 28
            font.bold: true
            color: "#000000"
            horizontalAlignment: Text.AlignHCenter
        }

        Text {
            Layout.alignment: Qt.AlignHCenter
            Layout.fillWidth: true
            Layout.maximumWidth: 300
            text: "Now eat well, don't leave the house, You can\nchoose your favorite food only with\none click"
            font.pixelSize: 14
            color: "#757575"
            horizontalAlignment: Text.AlignHCenter
            wrapMode: Text.WordWrap
        }

        Item { Layout.fillHeight: true }


        PrimaryButton {
            buttonText: "Next"
            onClicked: stackView.push("Authscreen.qml")
        }

        Item { Layout.preferredHeight: 20 }
    }

    RowLayout {
        id: bottomNavBar
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.margins: 30
        anchors.bottomMargin: 40
        height: 30

        Text {
            text: "Skip"
            font.pixelSize: 16
            font.bold: true
            color: "#000000"
        }

        Item { Layout.fillWidth: true }

        Row {
            spacing: 8
            Layout.alignment: Qt.AlignVCenter
            Rectangle { width: 8; height: 8; radius: 4; color: "#E0E0E0" }
            Rectangle { width: 8; height: 8; radius: 4; color: "#E51C44" }
            Rectangle { width: 8; height: 8; radius: 4; color: "#E0E0E0" }
        }

        Item { Layout.fillWidth: true }

        Text {
            text: "→"
            font.pixelSize: 24
            font.bold: true
            color: "#E51C44"

            MouseArea {
                anchors.fill: parent
                onClicked: stackView.push("Authscreen.qml")
            }
        }
    }
}