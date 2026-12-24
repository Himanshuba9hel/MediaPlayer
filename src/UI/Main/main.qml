import QtQuick
import QtQuick.Controls
import "../Pages"
Window {
    width: 640
    height: 480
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
