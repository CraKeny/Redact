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

    property color base_color: Qt.rgba(48/255, 54/255, 51/255, 1)
    property color base_2_color: Qt.rgba(42/255, 46/255, 45/255, 1)
    property color bright_color: Qt.rgba(139/255, 232/255, 203/255, 1)
    property color mid_1_color: Qt.rgba(126/255, 162/255, 170/255, 1)

    property font barFont: Qt.font({
            family: "Segoe UI",
            pixelSize: 11,
            bold: false,
            italic: false,
            underline: false,
            weight: Font.Normal
        })


    Rectangle{
        id: main_section
        objectName: "main_section"
        anchors.fill: parent
        color: base_color

        Rectangle{
            id: side_bar
            objectName: "side_bar"
            anchors.top: tool_bar.bottom
            width: 75; height: parent.height
            color: base_color
            border.width: 1
            border.color: bright_color

            Column{
                id: side_bar_tools
                objectName: "side_bar_tools"
                anchors.fill: parent

                Repeater{
                    model: ["Data", "Extentions", "New", "Smash"]
                    Button{
                        rightPadding: 5
                        leftPadding: 5
                        width: side_bar.width

                        background: Rectangle {
                            id: sidebar_button_background
                            color: parent.hovered ? base_2_color : Qt.rgba(0, 0, 0, 0)
                            border.color: parent.pressed ? bright_color : Qt.rgba(0, 0, 0, 0)
                            border.width: 1
                            radius: 3
                        }

                        contentItem: Column{
                            spacing: 2

                            Image{
                                horizontalAlignment: parent.AlignHCenter
                                width: 20
                                height: 20
                                fillMode: Image.Pad
                                source: {
                                    switch(modelData) {
                                        case "Data": return "resourses/sidebar_book_icon.svg"
                                        case "Extentions": return "resourses/sidebar_sidebar_icon.svg"
                                        case "New": return "resourses/sidebar_new_icon.svg"
                                        case "Smash": return "resourses/sidebar_smile_icon.svg"
                                        default: return "idk"
                                    }
                                }
                            }

                            Text{
                                horizontalAlignment: parent.AlignHCenter
                                text: modelData
                                color: parent.pressed ? mid_1_color : bright_color
                                font: barFont
                            }
                        }

                        hoverEnabled: true

                        ToolTip {
                            id: tooltip_sidebar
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
                                color: base_color
                                radius: 6
                                border.color: "White"
                                border.width: 1
                            }

                            contentItem: Text {
                                text: tooltip_sidebar.text
                                color: "white"
                                font.pixelSize: 13
                                font.family: "Segoe UI"
                                wrapMode: Text.WordWrap
                            }

                            x: +30
                        }
                    }
                }
            }
        }

        Rectangle{
            id: tool_bar
            objectName: "tool_bar"
            anchors.top: parent
            height: 30; width: parent.width
            color: base_color
            border.width: 1
            border.color: bright_color

            Row{
                id: tool_bar_tools
                objectName: "tool_bar_tools"
                anchors.fill: parent
                spacing: 10
                leftPadding: 10

                Repeater{
                    model: ["New", "Settings", "Tools", "Reference"]
                    Button{
                        height: tool_bar_tools.height
                        rightPadding: 5
                        leftPadding: 5

                        background: Rectangle {
                            id: toolbar_button_background
                            color: parent.hovered ? base_2_color : Qt.rgba(0, 0, 0, 0)
                            border.color: parent.pressed ? bright_color : Qt.rgba(0, 0, 0, 0)
                            border.width: 1
                            radius: 3
                        }

                        contentItem: Text{
                            anchors.fill: parent
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                            text: modelData
                            color: parent.pressed ? mid_1_color : bright_color
                            font: barFont
                        }

                        hoverEnabled: true

                        ToolTip {
                            id: tooltip_toolbar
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
                                color: base_color
                                radius: 6
                                border.color: "White"
                                border.width: 1
                            }

                            contentItem: Text {
                                text: tooltip_toolbar.text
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
    }
}
