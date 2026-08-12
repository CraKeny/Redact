import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic


Rectangle {
    id: cardsFrame
    anchors.fill: parent
    color: base_color

    property double cardsSize: 200
    property var cardsModel: null
    property var controller: null

    property color base_color: controller.base_color
    property color base_2_color: controller.base_2_color
    property color bright_color: controller.bright_color
    property color mid_1_color: controller.mid_1_color
    property color mid_2_color: controller.mid_2_color

    property font barFont: controller.barFont
    property font titleFont: controller.titleFont
    property font contentFont: controller.contentFont

    signal cardSelected(int index)

    function refreshCards() {
        if (cardsModel && typeof cardsModel.updateFromManager === 'function') {
            cardsModel.updateFromManager()
        }
    }

    Component{
        id: cardsDelegate
        Rectangle{
            id: card
            width: cardsSize
            height: (cardsSize * 4) / 3
            color: card.hovered ? base_color: base_2_color
            radius: 10
            border.width: 2
            border.color: bright_color

            property bool hovered: false

            MouseArea {
                anchors.fill: parent
                hoverEnabled: true
                onEntered: card.hovered = true
                onExited: card.hovered = false
                onClicked: {
                    cardsFrame.cardSelected(index)
                }
            }

            Column{
                anchors.fill: parent
                anchors.margins: 10
                spacing: 10

                Text{
                    id: cardTitle
                    width: parent.width
                    text: title
                    font: titleFont
                    color: bright_color
                    wrapMode: Text.WordWrap
                    elide: Text.ElideRight
                }

                Text{
                    id: cardContent
                    width: parent.width
                    text: content
                    font: contentFont
                    color: bright_color
                    maximumLineCount: 3
                    wrapMode: Text.WordWrap
                    elide: Text.ElideRight
                }

                Text{
                    id: cardDates
                    width: parent.width
                    text: start + "\n" + deadline
                    font: contentFont
                    color: bright_color
                }

                Rectangle{
                    width: 50; height: 50
                    color: controller.getPriorityColor(priority)
                    border.width: 1
                    border.color: bright_color
                    radius: 20
                    Text{
                        anchors.centerIn: parent
                        text: priority
                        font: titleFont
                        color: bright_color
                    }
                }
            }
        }
    }

    ColumnLayout{
        width: parent.width
        height: parent.height / 2 //Это костыль, поменяй!
        spacing: 10

        Row{
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.margins: 10
            spacing: 10

            ListView {
                id: cardsListView
                height: parent.height
                width: parent.width - newCardSection_button.width - parent.spacing - 20
                model: cardsModel
                spacing: 20
                clip: true
                delegate: cardsDelegate
                orientation: ListView.Horizontal
                snapMode: ListView.SnapToItem
            }

            Button{
                id: newCardSection_button
                objectName: "newCardSection_button"
                padding: 5
                anchors.margins: 10
                width: 50
                height: (cardsSize * 4) / 3

                background: Rectangle{
                    color: newCardSection_button.hovered ? base_2_color: Qt.rgba(0, 0, 0, 0)
                    border.color: parent.pressed ? bright_color : Qt.rgba(0, 0, 0, 0)
                    border.width: 2
                    radius: 5
                }

                contentItem: Text{
                    anchors.fill: parent
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    text: "+"
                    color: bright_color
                    font: titleFont
                }

                onClicked: {
                    if (controller) {
                        controller.isEditing = false
                        controller.goToSection("newCardSection")
                    }
                }
            }
        }

        ComboBox {
            id: newCardSection_filter
            Layout.fillHeight: true
            Layout.maximumHeight: 50
            Layout.margins: 10
            width: 200

            displayText: "Сортировать"

            contentItem: Text {
                text: newCardSection_filter.displayText
                font: barFont
                color: bright_color
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                leftPadding: 10
                rightPadding: 30
                elide: Text.ElideRight
            }

            model: ["По приоритету", "Против приоритета", "По дате начала", "По дате окончания"]

            background: Rectangle {
                color: newCardSection_filter.hovered ? base_2_color : Qt.rgba(0, 0, 0, 0)
                border.color: newCardSection_filter.pressed ? bright_color : Qt.rgba(0, 0, 0, 0)
                border.width: 1
                radius: 5
                implicitWidth: 200
                implicitHeight: 40
            }

            delegate: ItemDelegate {
                width: newCardSection_filter.width
                text: modelData
                font: barFont
                highlighted: newCardSection_filter.highlightedIndex === index

                contentItem: Text {
                    text: parent.text
                    font: parent.font
                    color: bright_color
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    elide: Text.ElideRight
                }

                background: Rectangle {
                    color: parent.highlighted ? base_2_color : base_color
                }
            }

            onCurrentTextChanged: {
                console.log("Выбран индекс: ", currentIndex)
                controller.sort(currentIndex)
            }
        }
    }
}
