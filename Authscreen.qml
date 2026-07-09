import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic

Item {
    id: authPage


    Image {
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        source: "images/Pattern.png"
        fillMode: Image.PreserveAspectFit
    }


    Image {
        id: topIllustration
        anchors.top: parent.top
        anchors.topMargin: 30
        anchors.left: parent.left
        anchors.right: parent.right
        height: 350
        source: "images/Auth.png"
        fillMode: Image.PreserveAspectFit
    }

    Rectangle {
        color: "#FFFFFF"
        anchors.top: topIllustration.bottom
        anchors.topMargin: -110
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom


        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 30
            anchors.topMargin: 10
            spacing: 20

            RowLayout {
                Layout.fillWidth: true
                Layout.alignment: Qt.AlignHCenter
                spacing: 50


                Column {
                    Layout.alignment: Qt.AlignHCenter
                    spacing: 6

                    Text {
                        text: "Create Account"
                        font.pixelSize: 16
                        font.bold: true
                        color: swipeView.currentIndex === 0 ? "#D61355" : "#000000"

                        MouseArea {
                            anchors.fill: parent
                            onClicked: swipeView.currentIndex = 0
                        }
                    }

                    Rectangle {
                        anchors.horizontalCenter: parent.horizontalCenter
                        width: parent.width * 0.7
                        height: 3
                        radius: 2
                        color: swipeView.currentIndex === 0 ? "#D61355" : "transparent"
                    }
                }


                Column {
                    Layout.alignment: Qt.AlignHCenter
                    spacing: 6

                    Text {
                        text: "Login"
                        font.pixelSize: 16
                        font.bold: true
                        color: swipeView.currentIndex === 1 ? "#D61355" : "#000000"

                        MouseArea {
                            anchors.fill: parent
                            onClicked: swipeView.currentIndex = 1
                        }
                    }

                    Rectangle {
                        anchors.horizontalCenter: parent.horizontalCenter
                        width: parent.width * 0.7
                        height: 3
                        radius: 2
                        color: swipeView.currentIndex === 1 ? "#D61355" : "transparent"
                    }
                }
            }


            SwipeView {
                id: swipeView
                Layout.fillWidth: true
                Layout.fillHeight: true
                clip: true


                Item {
                    ColumnLayout {
                        anchors.fill: parent
                        anchors.topMargin: 10
                        spacing: 15

                        CustomTextField { labelText: "Full Name"; placeholderText: "Emmanuel kamcy" }
                        CustomTextField { labelText: "Email address"; placeholderText: "ekamcy@gmail.com" }
                        CustomTextField { labelText: "Password"; placeholderText: "**** **** ****"; isPassword: true }

                        Item { Layout.fillHeight: true }
                    }
                }


                Item {
                    ColumnLayout {
                        anchors.fill: parent
                        anchors.topMargin: 10
                        spacing: 15

                        CustomTextField { labelText: "Email address"; placeholderText: "ekamcy@gmail.com" }
                        CustomTextField { labelText: "Password"; placeholderText: "**** **** ****"; isPassword: true }

                        Text {
                            Layout.alignment: Qt.AlignRight
                            text: "Forget Password?"
                            color: "#D61355"
                            font.pixelSize: 12
                            font.bold: true
                        }
                        Item { Layout.fillHeight: true }
                    }
                }
            }

            PrimaryButton {
                buttonText: swipeView.currentIndex === 0 ? "Sign Up" : "Login"
            }


            Button {
                Layout.alignment: Qt.AlignHCenter
                Layout.fillWidth: true
                Layout.maximumWidth: 350

                contentItem: Item {
                    anchors.fill: parent

                    Row {
                        anchors.centerIn: parent
                        spacing: 12

                        Image {
                            source: "images/google.png"
                            width: 24
                            height: 24
                            fillMode: Image.PreserveAspectFit
                            anchors.verticalCenter: parent.verticalCenter
                        }

                        Text {
                            text: swipeView.currentIndex === 0 ? "Sign up with Google" : "Login with Google"
                            color: "#000000"
                            font.bold: true
                            font.pixelSize: 16
                            anchors.verticalCenter: parent.verticalCenter
                        }
                    }
                }

                background: Rectangle {
                    implicitHeight: 55
                    radius: 12
                    color: "#F5F5F5"
                }
            }

            Item { Layout.preferredHeight: 10 }
        }
    }
}