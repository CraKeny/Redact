import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic


Window {
    id: root
    width: 1920
    height: 1080
    minimumWidth: 960
    minimumHeight: 540
    visible: true
    visibility: Window.Maximized
    title: qsTr("Redact v.0")

    property string currentSection: "bodySection"
    property int selectedCardIndex: 0

    property color base_color: Qt.rgba(2/255, 16/255, 16/255, 1)
    property color base_2_color: Qt.rgba(8/255, 31/255, 28/255, 1)
    property color bright_color: Qt.rgba(169/255, 175/255, 178/255, 1)
    property color mid_1_color: Qt.rgba(34/255, 75/255, 64/255, 1)
    property color mid_2_color: Qt.rgba(19/255, 49/255, 41/255, 1)

    function goToSection(section) {
        currentSection = section
    }

    ListModel{
        id: cardsModel
        objectName: "cardsModel"

        ListElement{
            title: "Использование негров"
            content: "Программа использование черной (или же чернорабочей) силы в решении различных ебаных задач по типу конструирования летающих писюлек"
            start: "00.00.00"
            deadline: "21.22.21"
            priority: 1
        }

        ListElement{
            title: "Использование негров"
            content: "Программа использование черной (или же чернорабочей) силы в решении различных ебаных задач по типу конструирования летающих писюлек"
            start: "00.00.00"
            deadline: "21.22.21"
            priority: 2
        }
        ListElement{
            title: "Использование негров"
            content: "Программа использование черной (или же чернорабочей) силы в решении различных ебаных задач по типу конструирования летающих писюлек"
            start: "00.00.00"
            deadline: "21.22.21"
            priority: 3
        }
        ListElement{
            title: "Использование негров"
            content: "Программа использование черной (или же чернорабочей) силы в решении различных ебаных задач по типу конструирования летающих писюлек"
            start: "00.00.00"
            deadline: "21.22.21"
            priority: 4
        }
        ListElement{
            title: "Использование негров"
            content: "Программа использование черной (или же чернорабочей) силы в решении различных ебаных задач по типу конструирования летающих писюлек"
            start: "00.00.00"
            deadline: "21.22.21"
            priority: 5
        }
        ListElement{
            title: "Использование негров"
            content: "Программа использование черной (или же чернорабочей) силы в решении различных ебаных задач по типу конструирования летающих писюлек"
            start: "00.00.00"
            deadline: "21.22.21"
            priority: 1
        }
        ListElement{
            title: "Использование негров"
            content: "Программа использование черной (или же чернорабочей) силы в решении различных ебаных задач по типу конструирования летающих писюлек"
            start: "00.00.00"
            deadline: "21.22.21"
            priority: 1
        }
        ListElement{
            title: "Использование негров"
            content: "Программа использование черной (или же чернорабочей) силы в решении различных ебаных задач по типу конструирования летающих писюлек"
            start: "00.00.00"
            deadline: "21.22.21"
            priority: 1
        }
        ListElement{
            title: "Использование негров"
            content: "Программа использование черной (или же чернорабочей) силы в решении различных ебаных задач по типу конструирования летающих писюлек"
            start: "00.00.00"
            deadline: "21.22.21"
            priority: 1
        }
        ListElement{
            title: "Использование негров"
            content: "Программа использование черной (или же чернорабочей) силы в решении различных ебаных задач по типу конструирования летающих писюлек"
            start: "00.00.00"
            deadline: "21.22.21"
            priority: 1
        }
    }

    property font barFont: Qt.font({
        family: "Segoe UI",
        pixelSize: 11,
        bold: false,
        italic: false,
        underline: false,
        weight: Font.Normal
    })

    property font titleFont: Qt.font({
        family: "Segoe UI",
        pixelSize: 16,
        bold: true,
        italic: false,
        underline: false,
        weight: Font.Normal
    })

    property font contentFont: Qt.font({
        family: "Segoe UI",
        pixelSize: 12,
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
            width: 60; height: parent.height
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
            height: 30; width: parent.width
            color: base_color
            border.width: 1
            border.color: bright_color

            Row{
                id: tool_bar_tools
                objectName: "tool_bar_tools"
                anchors.fill: parent

                Repeater{
                    model: ["New", "Settings", "Tools", "Reference"]
                    Button{
                        height: tool_bar_tools.height
                        width: 60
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

        Rectangle{
            id: bodyFrame
            objectName: "bodyFrame"
            anchors.left: side_bar.right
            anchors.top: tool_bar.bottom
            implicitHeight: main_section.height - tool_bar.height
            implicitWidth: main_section.width - side_bar.width
            visible: false
        }

        Loader {
            id: pageLoader
            anchors.left: side_bar.right
            anchors.top: tool_bar.bottom
            anchors.right: parent.right
            anchors.bottom: parent.bottom

            source: {
                switch(currentSection){
                    case "bodySection": return "qrc:/qt/qml/redact_v_0/bodySection.qml"
                    case "cardsFrame": return "qrc:/qt/qml/redact_v_0/cardsFrame.qml"
                    case "newCardSection": return "qrc:/qt/qml/redact_v_0/newCardSection.qml"
                    case "cardDetail": return "qrc:/qt/qml/redact_v_0/cardDetail.qml"
                    default: return ""
                }
            }

            onLoaded: {
                if (item) {
                    item.controller = root
                    item.cardsModel = cardsModel

                    if (currentSection === "cardsFrame") {
                        item.cardSelected.connect(function(index) {
                            root.selectedCardIndex = index
                            root.goToSection("cardDetail")
                        })
                    }

                    if (currentSection === "cardDetail") {
                        var card = cardsModel.get(selectedCardIndex)
                        if (card) {
                            item.cardTitle = card.title
                            item.cardContent = card.content
                            item.cardStart = card.start
                            item.cardDeadline = card.deadline
                            item.cardPriority = card.priority
                            item.cardIndex = selectedCardIndex
                        }

                        item.cardDeleted.connect(function(index) {
                            cardsModel.remove(index)
                            root.goToSection("cardsFrame")
                        })
                    }
                }
            }
        }
    }
}
