import QtQuick
import QtQuick.Layouts
import QtQuick.Window
import QtQuick.Controls.Basic
import Qt5Compat.GraphicalEffects
import "."


Window {
    id: root
    width: 1920
    height: 1080
    minimumWidth: 960
    minimumHeight: 540
    visible: true
    visibility: Window.Maximized
    title: qsTr("Redact v.0")

    property var currentTheme: ({
        base: base_color,
        base_2: base_2_color,
        bright: bright_color,
        mid_1: mid_1_color,
        mid_2: mid_2_color
    })

    property var currentCardDetail: ({
        title: "Ваша новая карточка",
        content: "Здесь вы можете добавить много инетресного!",
        start: "",
        deadline: "",
        priority: 1
    })

    property string currentSection: "cardsFrame"
    property bool isEditing: false
    property int selectedCardIndex: 0

    property color base_color: Qt.rgba(2/255, 16/255, 16/255, 1)
    property color base_2_color: Qt.rgba(8/255, 31/255, 28/255, 1)
    property color bright_color: Qt.rgba(169/255, 175/255, 178/255, 1)
    property color mid_1_color: Qt.rgba(34/255, 75/255, 64/255, 1)
    property color mid_2_color: Qt.rgba(19/255, 49/255, 41/255, 1)

    property var priorityColors: {
        1: "#2ecc71",  // Зеленый
        2: "#27ae60",
        3: "#f1c40f",  // Желтый
        4: "#f39c12",
        5: "#e67e22",  // Оранжевый
        6: "#d35400",
        7: "#e74c3c",  // Красный
        8: "#c0392b",
        9: "#8e44ad",  // Фиолетовый
        10: "#2c3e50"  // Темный
    }

    function getPriorityColor(priority) {
        return priorityColors[priority] || base_2_color
    }

    function sort(tag) {
        cardsModel.clear()
        manager.sort(tag)
    }

    function loadTheme(){
        var colors = manager.loadTheme()

        if (colors){
            base_color = colors["base"]
            base_2_color = colors["base_2"]
            bright_color = colors["bright"]
            mid_1_color = colors["mid_1"]
            mid_2_color = colors["mid_2"]
        }
        manager.saveTheme(base_color, base_2_color, bright_color, mid_1_color, mid_2_color)
    }

    function applyTheme(theme) {
        base_color = theme.base
        base_2_color = theme.base_2
        bright_color = theme.bright
        mid_1_color = theme.mid_1
        mid_2_color = theme.mid_2

        currentTheme = theme
        manager.saveTheme(base_color, base_2_color, bright_color, mid_1_color, mid_2_color)
    }

    function goToSection(section) {
        currentSection = section
    }

    ListModel{
        id: cardsModel
        objectName: "cardsModel"

        function updateFromManager() {
            clear()
            var data = manager.cards
            for (var i = 0; i < data.length; i++) {
                var card = data[i]
                append({
                    "title": card.title,
                    "content": card.content,
                    "start": card.start,
                    "deadline": card.deadline,
                    "priority": card.priority
                })
            }
        }

        Component.onCompleted: {
            updateFromManager()
        }
    }

    Connections {
        target: manager
        enabled: manager !== null

        function onCardsChanged() {
            console.log("Сигнал cardsChanged - обновляем модель")
            cardsModel.updateFromManager()
        }

        function onDataLoaded() {
            console.log("Сигнал dataLoaded - обновляем модель")
            cardsModel.updateFromManager()
        }
    }

    property font barFont: Qt.font({
        family: "G8",
        pixelSize: 11,
        bold: false,
        italic: false,
        underline: false,
        weight: Font.Normal
    })

    property font titleFont: Qt.font({
        family: "G8",
        pixelSize: 18,
        bold: true,
        italic: false,
        underline: false,
        weight: Font.Normal
    })

    property font contentFont: Qt.font({
        family: "Cornerita",
        pixelSize: 14,
        bold: false,
        italic: false,
        underline: false,
        weight: Font.Normal
    })

    Component.onCompleted: {
        loadTheme()
    }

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
                        id: side_bar_button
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
                                id: side_bar_icon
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

                                ColorOverlay {
                                    anchors.fill: side_bar_icon
                                    source: side_bar_icon
                                    color: side_bar_button.pressed ? mid_1_color : bright_color
                                }
                            }

                            Text{
                                horizontalAlignment: parent.AlignHCenter
                                text: modelData
                                color: side_bar_button.pressed ? mid_1_color : bright_color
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
                    model: ["New", "Settings", "Tools", "Reference", "Themes"]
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

                        onClicked: {
                            if (modelData === "Themes"){
                                goToSection("themesSection")
                            }
                        }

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
                    case "themesSection": return "qrc:/qt/qml/redact_v_0/themes.qml"
                    default: return ""
                }
            }

            onLoaded: {
                if (item) {
                    item.controller = root

                    if (currentSection === "cardsFrame") {
                        item.cardsModel = cardsModel
                        item.cardSelected.connect(function(index) {
                            root.selectedCardIndex = index
                            root.goToSection("cardDetail")
                        })
                    }

                    if (currentSection === "cardDetail") {
                        item.cardsModel = cardsModel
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
                            manager.deleteCard(index);
                            cardsModel.remove(index)

                            if (cardsModel && typeof cardsModel.updateFromManager === 'function') {
                                cardsModel.updateFromManager()
                            }

                            root.goToSection("cardsFrame")
                        })

                        item.cardEditRequested.connect(function(index) {
                            isEditing = true
                            root.selectedCardIndex = index
                            root.goToSection("newCardSection")
                        })
                    }

                    if (currentSection === "newCardSection") {
                        item.dataManager = manager
                        item.cardsModel = cardsModel
                        var editCard = cardsModel.get(selectedCardIndex)
                        if (isEditing) {
                            item.editIndex = selectedCardIndex
                            item.newTitle = editCard.title
                            item.newContent = editCard.content
                            item.newStart = editCard.start
                            item.newDeadline = editCard.deadline
                            item.newPriority = editCard.priority
                        }
                    }
                }
            }
        }
    }
}
