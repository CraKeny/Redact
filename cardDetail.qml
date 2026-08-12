import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic

Rectangle {
    id: cardDetail
    anchors.fill: parent
    color: base_color

    property var root: null
    property var cardsModel: null
    property var controller: null
    property int cardIndex: 0

    property string cardTitle: ""
    property string cardContent: ""
    property string cardStart: ""
    property string cardDeadline: ""
    property int cardPriority: 1

    property color base_color: controller.base_color
    property color base_2_color: controller.base_2_color
    property color bright_color: controller.bright_color
    property color mid_1_color: controller.mid_1_color
    property color mid_2_color: controller.mid_2_color

    property font barFont: controller.barFont
    property font titleFont: controller.titleFont
    property font contentFont: controller.contentFont

    signal cardDeleted(int index)
    signal cardEditRequested(int index)

    Button{
        id: cardDetail_back_button
        objectName: "cardDetail_back_button"
        padding: 5
        anchors {
            bottom: parent.bottom
            left: parent.left
            margins: 10
        }

        background: Rectangle{
            color: cardDetail_back_button.hovered ? base_2_color: Qt.rgba(0, 0, 0, 0)
            border.color: parent.pressed ? mid_1_color : mid_2_color
            border.width: 1
            radius: 5
        }

        contentItem: Text{
            text: "Back"
            color: bright_color
            font: barFont
        }

        onClicked: {
            if (controller) {
                controller.goToSection("cardsFrame")
            }
        }
    }

    ScrollView{
        anchors {
            horizontalCenter: parent.horizontalCenter
            top: parent.top
            bottom: cardDetail_back_button.top
        }
        width: parent.width
        clip: true
        leftPadding: 100; rightPadding: 100
        topPadding: 60

        Column {
            id: column
            width: parent.width
            spacing: 20

            // Заголовок
            Text {
                width: parent.width
                text: cardTitle || "Без названия"
                font: titleFont || barFont
                color: bright_color
                wrapMode: Text.WordWrap
            }

            // Приоритет
            Rectangle {
                width: 120
                height: 30
                color: controller.getPriorityColor(cardPriority)
                radius: 5

                Text {
                    anchors.centerIn: parent
                    text: "Приоритет " + cardPriority
                    color: cardPriority === 1 ? "white" : "#333"
                }
            }

            // Даты
            Row {
                spacing: 20
                Text {
                    text: "📅 Старт: " + (cardStart || "Не указано")
                    color: bright_color
                    font: barFont
                }
                Text {
                    text: "⏰ Дедлайн: " + (cardDeadline || "Не указано")
                    color: bright_color
                    font: barFont
                }
            }

            // Разделитель
            Rectangle {
                width: parent.width
                height: 1
                color: bright_color
                opacity: 0.3
            }

            // Содержимое
            TextArea {
                id: contentTextArea
                width: parent.width
                implicitHeight: Math.max(300, contentTextArea.contentHeight + topPadding + bottomPadding)
                text: cardContent || "Нет содержимого"
                color: bright_color
                font: contentFont || barFont
                wrapMode: Text.WordWrap
                readOnly: true
                background: Rectangle {
                    color: base_2_color
                    radius: 10
                    border.color: bright_color
                    border.width: 1
                }
                padding: 15
            }

            Row{
                spacing: 10

                // Удалить карточку
                Button {
                    id: cardDetail_delete_button
                    hoverEnabled: true

                    background: Rectangle {
                        color: cardDetail_delete_button.hovered ? "#FF6B6B" : "#e74c3c"
                        radius: 5
                    }

                    contentItem: Text {
                        text: "Удалить карточку"
                        color: "white"
                        font: contentFont
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }

                    onClicked: {
                        cardDetail.cardDeleted(cardIndex)
                    }
                }

                // Изменить карточку
                Button {
                    id: cardDetail_change_button
                    height: cardDetail_delete_button.height
                    hoverEnabled: true

                    background: Rectangle {
                        color: cardDetail_change_button.hovered ? "#FF6B6B" : "#e74c3c"
                        radius: 5
                    }

                    contentItem: Text {
                        text: "Изменить"
                        color: "white"
                        font: contentFont
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }

                    onClicked: {
                        cardDetail.cardEditRequested(cardIndex)
                    }
                }
            }
        }
    }
}