import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic


Rectangle {
    id: body_section
    anchors.fill: parent
    color: base_color

    property var controller: null

    property color base_color: controller.base_color
    property color base_2_color: controller.base_2_color
    property color bright_color: controller.bright_color
    property color mid_1_color: controller.mid_1_color
    property color mid_2_color: controller.mid_2_color

    property font barFont: controller.barFont
    property font titleFont: controller.titleFont
    property font contentFont: controller.contentFont

    Image{
        anchors.fill: parent
        fillMode: Image.PreserveAspectCrop
        source: "resourses/bodyFrame.jpg"
    }

    Button{
        id: bodySection_new_button
        objectName: "bodySection_new_button"
        width: 53; height: 53
        padding: 5
        anchors.centerIn: parent
        anchors.verticalCenterOffset: 85

        background: Rectangle{
            color: bodySection_new_button.hovered ? base_2_color: Qt.rgba(0, 0, 0, 0)
            border.color: parent.pressed ? bright_color : Qt.rgba(0, 0, 0, 0)
            border.width: 2
            radius: 5
        }

        Image{
            anchors.centerIn: parent
            fillMode: Image.Pad
            source: "resourses/bodyFrame_new_icon.svg"
        }

        onClicked: {
            if (controller) {
                controller.goToSection("cardsFrame")
            }
        }
    }
}
