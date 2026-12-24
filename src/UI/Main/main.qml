import QtQuick
import QtQuick.Controls
import "../Pages"
Window {
    width: 1920
    height: 1080
    visible: true
    title: qsTr("LUNAR")

    StackView
    {
        id: pageLoader
        anchors.fill: parent
        initialItem: login
    }

    Component
    {
        id: login
        Login
        {

        }
    }
}
