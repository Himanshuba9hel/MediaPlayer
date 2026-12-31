import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import QtQuick.Controls.Basic
import LUNARA 1.0

Item {
    id: root

    property string email: ""
    property string password: ""

    signal loginSuccess()

    Connections
    {
        target: App
        function onLoginSuccessful()
        {
            root.loginSuccess()
        }
    }

    Rectangle
    {
        id: background
        anchors.fill: parent
        color: "#121727"
    }

    ColumnLayout
    {
        anchors.centerIn: parent
        spacing: 35
        Rectangle
        {
            id: logo
            width: 80
            height: 80
            radius: 10
            color:"#262B38"
            border.color: "#404349"
            border.width: 1
            Layout.alignment: Qt.AlignHCenter

            Rectangle
            {
                width: 30
                height: 30
                radius: 5
                color: "#f2f2f2"
                anchors.centerIn: parent
            }
        }

        Text
        {
            id: lunara
            text: qsTr("LUNARA")
            color: "#f2f2f2"
            font.pixelSize: 60
            Layout.alignment: Qt.AlignHCenter
            Layout.topMargin: -25
        }

        Text
        {
            id: title2
            text: qsTr("Professional Video Player")
            color: "#f2f2f2"
            opacity: 0.5
            font.pixelSize: 20
            Layout.alignment: Qt.AlignHCenter
            Layout.topMargin: -30
        }

        Rectangle
        {
            id: loginArea
            width: 350
            height: 400
            color: "#262B38"
            radius: 10
            border.color: "#404349"
            border.width: 1
            Layout.alignment: Qt.AlignHCenter

            ColumnLayout
            {
                anchors.centerIn: parent
                spacing: 20
                Text {
                    id: welcome
                    text: qsTr("Welcome Back")
                    font.pixelSize: 25
                    color: "#f2f2f2"
                    Layout.alignment: Qt.AlignHCenter
                }

                Text {
                    id: signIndescription
                    text: qsTr("Sign in to access your video library")
                    font.pixelSize: 17
                    color: "#f2f2f2"
                    Layout.alignment: Qt.AlignHCenter
                    Layout.topMargin: -20
                }

                Rectangle {
                    id: emailArea
                    width: 300
                    height: 40
                    radius: 10
                    color: "#40444E"
                    border.color: "#404349"
                    border.width: 1
                    Layout.alignment: Qt.AlignHCenter

                    TextField {
                        id: emailText
                        placeholderText: qsTr("Email")
                        placeholderTextColor: "#8A909E"
                        font.pixelSize: 14
                        color: "#f2f2f2"
                        verticalAlignment: TextInput.AlignVCenter
                        leftPadding: 10
                        rightPadding: 10
                        anchors.fill: parent
                        background: null
                        onTextChanged: email = text
                    }
                }

                Rectangle {
                    id: passwordArea
                    width: 300
                    height: 40
                    radius: 10
                    color: "#40444E"
                    border.color: "#404349"
                    border.width: 1
                    Layout.alignment: Qt.AlignHCenter

                    TextField {
                        id: passwordText
                        placeholderText: qsTr("Password")
                        placeholderTextColor: "#8A909E"
                        font.pixelSize: 14
                        color: "#f2f2f2"
                        verticalAlignment: TextInput.AlignVCenter
                        leftPadding: 10
                        rightPadding: 10
                        anchors.fill: parent
                        background: null
                        echoMode: TextInput.Password
                        onTextChanged: password = text
                    }
                }

                RowLayout {
                    CheckBox {
                        id: rememberMe
                        text: qsTr("Remember me")
                        checked: false
                        onCheckedChanged: App.setRemember(checked)
                        font.pixelSize: forgetPassword.font.pixelSize
                        font.family: forgetPassword.font.family

                        indicator: Rectangle {
                            implicitWidth: 16
                            implicitHeight: 16
                            x: rememberMe.leftPadding
                            y: parent.height / 2 - height / 2
                            radius: 3
                            color: rememberMe.checked ? "#4f8cff" : "#40444E"
                            border.color: rememberMe.checked ? "#4f8cff" : "#6b7280"
                            border.width: 1

                            Text {
                                anchors.centerIn: parent
                                visible: rememberMe.checked
                                text: "✓"
                                color: "#ffffff"
                                font.pixelSize: 11
                                font.bold: true
                            }
                        }

                        contentItem: Text {
                            text: rememberMe.text
                            font: rememberMe.font
                            color: forgetPassword.color
                            verticalAlignment: Text.AlignVCenter
                            leftPadding: rememberMe.indicator.width + rememberMe.spacing
                        }
                    }

                    Item {
                        Layout.fillWidth: true
                    }

                    Text {
                        id: forgetPassword
                        font.pixelSize: 14
                        color: "#f2f2f2"
                        text: qsTr("Forget Password?")
                    }
                }

                Rectangle
                {
                    id: signInBtn
                    width: 300
                    height: 40
                    radius: 10
                    color: "red"
                    Layout.alignment: Qt.AlignCenter

                    Text {
                        text: qsTr("Sign In")
                        font.pixelSize: 17
                        color: "#f2f2f2"
                        anchors.centerIn: parent
                    }

                    MouseArea
                    {
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor

                        onClicked:
                        {
                            console.log("SignIn button clicked!")
                            App.login(email, password);
                            // pageLoader.replace(upload)

                        }
                    }
                }
            }
        }
    }

}
