import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

Item {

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
                }

                Rectangle
                {
                    id: emailArea
                    width: 300
                    height: 40
                    radius: 10
                    color: "#40444E"
                    border.color: "#404349"
                    border.width: 1
                    Layout.alignment: Qt.AlignHCenter

                    TextArea {
                        id: emailText
                        placeholderText: "Email"
                        font.pixelSize: 17
                        color: "#f2f2f2"
                        opacity: 0.5
                        anchors.fill: parent
                    }
                }

                Rectangle
                {
                    id: passwordArea
                }

                RowLayout
                {
                    CheckBox
                    {
                        id: rememberMe
                    }

                    Text
                    {
                        id: forgetPassword
                        text: qsTr("text")
                    }
                }

                Rectangle
                {
                    id: signInBtn
                }
            }
        }
    }

}
