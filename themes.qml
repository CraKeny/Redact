import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic
import QtQml


Rectangle{
    id: themes_section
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

    property double themesHeight: 200

    ListModel{
        id: themes_model
        objectName: "themes_model"

        ListElement{
            title: "Standart"
            base: "#172123"
            base_2: "#313C33"
            bright: "#C0C9CE"
            mid_1: "#616A31"
            mid_2: "#848B40"
        }

        ListElement{
            title: "Ocean"
            base: "#061C2C"
            base_2: "#193347"
            bright: "#B7C7D6"
            mid_1: "#334B60"
            mid_2: "#6C7F91"
        }

        ListElement{
            title: "Cold Water"
            base: "#111520"
            base_2: "#1E2735"
            bright: "#D4d2df"
            mid_1: "#343a46"
            mid_2: "#665853"
        }

        ListElement{
            title: "Autumn"
            base: "#1d1510"
            base_2: "#232824"
            bright: "#c8deec"
            mid_1: "#463225"
            mid_2: "#8d582c"
        }

        ListElement{
            title: "Test"
            base: "#1d1510"
            base_2: "#232824"
            bright: "Red"
            mid_1: "#463225"
            mid_2: "Red"
        }
    }

    Component{
        id: themes_delegate
        Rectangle{
            height: themesHeight
            width: themes_section.width - 20
            anchors.margins: 10
            color: base_2_color

            MouseArea {
                anchors.fill: parent
                hoverEnabled: true
                onClicked: {
                    if (controller) {
                        controller.applyTheme({
                            title: title,
                            base: base,
                            base_2: base_2,
                            bright: bright,
                            mid_1: mid_1,
                            mid_2: mid_2
                        })
                    }
                }
            }

            RowLayout{
                Layout.fillWidth: true
                Layout.preferredHeight: themesHeight
                spacing: 10

                ColumnLayout{
                    id: colors
                    width: 400
                    Layout.fillHeight: true
                    Layout.margins: 20
                    spacing: 3
                    Repeater{
                        model: [base, base_2, mid_1, mid_2, bright]
                        Rectangle{
                            width: 300
                            height: 30
                            color: modelData
                            radius: 5
                        }
                    }
                }

                Text{
                    text: title
                    font: titleFont
                    color: bright_color
                }
            }
        }
    }

    ListView {
        id: themesListView
        anchors{
            fill: parent
            margins: 10
            bottomMargin: 60
        }
        model: themes_model
        spacing: 15
        clip: true
        delegate: themes_delegate
        orientation: ListView.Vertical

        ScrollBar.vertical: ScrollBar {}
    }

    Button{
        id: themes_back_button
        objectName: "themes_back_button"
        padding: 5
        anchors.bottom: parent.bottom
        anchors.margins: 10

        background: Rectangle{
            color: themes_back_button.hovered ? base_2_color: Qt.rgba(0, 0, 0, 0)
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
