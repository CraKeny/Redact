import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic


Window {
    width: 1920
    height: 1080
    minimumWidth: 960
    minimumHeight: 540
    visible: true
    visibility: Window.Maximized
    title: qsTr("Redact v.0")

    Rectangle{
        id: main_section
        objectName: "main_section"
        anchors.fill: parent
        color: Qt.rgba(17/255, 25/255, 33/255, 1)

        Rectangle{
            id: tool_bar
            objectName: "tool_bar"
            anchors.top: parent
            height: 30; width: parent.width
            color: Qt.rgba(227/255, 224/255, 222/255, 1)
            border.width: 2
            border.color: "White"

            Row{
                id: tool_bar_tools
                objectName: "tool_bar_tools"
                anchors.fill: parent
                spacing: 10
                leftPadding: 10

                Repeater{
                    model: ["New", "Settings", "Tools", "Reference"]
                    Button{
                        rightPadding: 5
                        leftPadding: 5

                        background: Rectangle {
                            id: toolbar_button_background
                            implicitWidth: parent.implicitContentWidth + parent.leftPadding + parent.rightPadding
                            implicitHeight: parent.implicitContentHeight + parent.topPadding + parent.bottomPadding
                            color: parent.hovered ? Qt.rgba(227/255, 224/255, 222/255, 1) : Qt.rgba(0, 0, 0, 0)
                            border.color: parent.pressed ? "White" : Qt.rgba(0, 0, 0, 0)
                            border.width: 2
                            radius: 3
                        }

                        contentItem: Text{
                            anchors.fill: parent
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                            text: modelData
                            color: parent.pressed ? "White" : "black"
                            font.pixelSize: 14
                        }

                        hoverEnabled: true

                        ToolTip {
                            id: tooltip
                            delay: 1500
                            timeout: 5000
                            visible: hovered
                            text: {
                                switch(modelData) {
                                    case "New": return "Создать новый документ (Ctrl+N)"
                                    case "Settings": return "Открыть настройки (Ctrl+Shift+S)"
                                    case "Tools": return "Инструменты для работы"
                                    case "Reference": return "Справка и документация"
                                    default: return modelData
                                }
                            }

                            background: Rectangle {
                                color: Qt.rgba(23/255, 29/255, 33/255, 1)
                                radius: 6
                                border.color: "White"
                                border.width: 1
                            }

                            contentItem: Text {
                                text: tooltip.text
                                color: "white"
                                font.pixelSize: 13
                                font.family: "Segoe UI"
                                wrapMode: Text.WordWrap
                            }

                            y: -30
                        }
                    }
                }
            }
        }

        Rectangle{

        }
    }
}
