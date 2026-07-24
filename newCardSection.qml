import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic


Rectangle {
    id: newCard_section
    anchors.fill: parent
    color: base_color

    property var controller: null

    Button{
        id: newCardSection_back_button
        objectName: "newCardSection_back_button"
        padding: 5
        anchors.bottom: parent.bottom
        anchors.margins: 10

        background: Rectangle{
            color: newCardSection_back_button.hovered ? base_2_color: Qt.rgba(0, 0, 0, 0)
            border.color: parent.pressed ? bright_color : Qt.rgba(0, 0, 0, 0)
            border.width: 2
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
}
