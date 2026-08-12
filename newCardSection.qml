import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic


Rectangle {
    id: newCard_section
    anchors.fill: parent
    color: base_color

    property var cardsModel: null
    property var controller: null
    property var dataManager: null

    property string newTitle: ""
    property string newContent: ""
    property string newStart: ""
    property string newDeadline: ""
    property int newPriority: 1
    property int editIndex: -1

    property color base_color: controller.base_color
    property color base_2_color: controller.base_2_color
    property color bright_color: controller.bright_color
    property color mid_1_color: controller.mid_1_color
    property color mid_2_color: controller.mid_2_color

    property font barFont: controller.barFont
    property font titleFont: controller.titleFont
    property font contentFont: controller.contentFont

    property string activeDateField: ""

    signal cardAdded(string title, string content, string start, string deadline, int priority)
    signal cardEdited(string title, string content, string start, string deadline, int priority)

    ScrollView{
        anchors.fill: parent

        ColumnLayout{
            anchors.fill: parent
            anchors.margins: 10
            spacing: 20
            Column{
                Layout.fillWidth: true
                anchors.margins: 10
                spacing: 10

                Text{
                    text: "TITLE"
                    font: titleFont
                    color: bright_color
                }

                TextField{
                    id: title_field
                    Layout.fillWidth: true
                    placeholderText: "Введите название карточки"
                    text: newTitle
                    color: bright_color
                    font: contentFont

                    background: Rectangle {
                        color: base_2_color
                        radius: 5
                        border.color: title_field.activeFocus ? mid_1_color : bright_color
                        border.width: 1
                    }

                    onTextChanged: newTitle = text
                }

                Rectangle{
                    width: newCard_section.width - parent.anchors.margins
                    height: 2
                    color: base_2_color
                }
            }

            ColumnLayout{
                Layout.fillWidth: true
                Layout.fillHeight: true
                spacing: 10

                Text{
                    text: "DESCRIPTION"
                    font: titleFont
                    color: bright_color
                }

                ScrollView{
                    Layout.preferredWidth: parent.width - 20
                    Layout.preferredHeight: 200
                    clip: true

                    TextArea{
                        id: description_field
                        placeholderText: "Введите описание карточки"
                        text: newContent
                        color: bright_color
                        font: contentFont

                        background: Rectangle {
                            color: base_2_color
                            radius: 5
                            border.color: description_field.activeFocus ? mid_1_color : bright_color
                            border.width: 1
                        }

                        onTextChanged: newContent = text
                    }
                }

                Rectangle{
                    width: newCard_section.width - parent.anchors.margins
                    height: 2
                    color: base_2_color
                }
            }

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 5

                Text {
                    text: "START DATE"
                    font: barFont
                    color: bright_color
                }

                Button {
                    id: startDateButton
                    Layout.preferredWidth: 100
                    Layout.preferredHeight: 40

                    background: Rectangle {
                        color: base_2_color
                        radius: 5
                        border.color: startDateButton.activeFocus ? mid_1_color : bright_color
                        border.width: 1
                    }

                    contentItem: Text {
                        text: newStart || "Выберите дату"
                        color: bright_color
                        font: contentFont
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }

                    onClicked: {
                        calendarPopup.startMode = true
                        calendarPopup.open()
                        activeDateField = "start"
                    }
                }

                Text {
                    text: "DEADLINE"
                    font: barFont
                    color: bright_color
                }

                Button {
                    id: deadlineDateButton
                    Layout.preferredWidth: 100
                    Layout.preferredHeight: 40

                    background: Rectangle {
                        color: base_2_color
                        radius: 5
                        border.color: deadlineDateButton.activeFocus ? mid_1_color : bright_color
                        border.width: 1
                    }

                    contentItem: Text {
                        text: newDeadline || "Выберите дату"
                        color: bright_color
                        font: contentFont
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }

                    onClicked: {
                        calendarPopup.startMode = true
                        calendarPopup.open()
                        activeDateField = "deadline"
                    }
                }
            }

            Popup {
                id: calendarPopup
                width: 300
                height: 350
                padding: 10

                property bool startMode: true

                background: Rectangle {
                    color: base_color
                    border.color: bright_color
                    border.width: 1
                    radius: 10
                }

                ColumnLayout {
                    anchors.fill: parent
                    spacing: 10

                    RowLayout {
                        Layout.fillWidth: true

                        Button {
                            text: "<"
                            onClicked: monthGrid.month = monthGrid.month === 0 ? 11 : monthGrid.month - 1
                        }

                        Text {
                            Layout.fillWidth: true
                            text: monthGrid.month + 1 + " / " + monthGrid.year
                            font: titleFont
                            color: bright_color
                            horizontalAlignment: Text.AlignHCenter
                        }

                        Button {
                            text: ">"
                            onClicked: monthGrid.month = monthGrid.month === 11 ? 0 : monthGrid.month + 1
                        }
                    }

                    MonthGrid {
                        id: monthGrid
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        month: new Date().getMonth()
                        year: new Date().getFullYear()

                        delegate: Rectangle {
                            width: monthGrid.cellWidth
                            height: monthGrid.cellHeight
                            color: model.today ? mid_1_color :
                                   model.month === monthGrid.month ? base_2_color : "transparent"
                            radius: 3

                            Text {
                                anchors.centerIn: parent
                                text: model.day
                                color: model.month === monthGrid.month ? bright_color : "gray"
                                font: contentFont
                            }

                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    var selectedDate = new Date(monthGrid.year, monthGrid.month, model.day)
                                    var dateString = Qt.formatDate(selectedDate, "dd.MM.yyyy")

                                    if (calendarPopup.startMode) {
                                        if (activeDateField === "start"){
                                            newStart = dateString
                                        }else{
                                            newDeadline = dateString
                                        }
                                    }
                                    calendarPopup.close()
                                }
                            }
                        }
                    }

                    Button {
                        Layout.fillWidth: true
                        text: "Закрыть"
                        onClicked: calendarPopup.close()

                        background: Rectangle {
                            color: base_2_color
                            radius: 5
                        }

                        contentItem: Text {
                            text: "Закрыть"
                            color: bright_color
                            font: barFont
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                        }
                    }
                }
            }

            ColumnLayout {
                Layout.fillWidth: true
                Layout.preferredHeight: Math.min(350, 30 + 10 + todoModel.count * 50 + 10 + 30)
                spacing: 10

                Text {
                    text: "TODO LIST"
                    font: titleFont
                    color: bright_color
                    Layout.fillWidth: true
                }

                ListModel {
                    id: todoModel
                }

                Component {
                    id: todoDelegate
                    RowLayout {
                        Layout.fillWidth: true
                        Layout.maximumWidth: todoListView.width
                        height: 40
                        spacing: 10

                        Text {
                            text: index + 1 + "."
                            font: contentFont
                            color: bright_color
                            Layout.preferredWidth: 30
                        }

                        CheckBox {
                            id: todoCheckBox
                            checked: model.checked
                            indicator: Rectangle {
                                y: todo_field.y
                                width: 20; height: 20
                                radius: 4
                                color: todoCheckBox.checked ? bright_color : mid_1_color
                                border.color: todoCheckBox.pressed ? mid_1_color : mid_2_color
                                border.width: 2

                                Rectangle {
                                    anchors{
                                        fill: todoCheckBox
                                        centerIn: todoCheckBox
                                        margins: 3
                                    }

                                    radius: 2
                                    color: bright_color
                                    visible: todoCheckBox.checked
                                }
                            }

                            onClicked: {
                                todoModel.setProperty(index, "checked", !checked)
                            }
                        }

                        TextField {
                            id: todo_field
                            Layout.preferredWidth: 500
                            Layout.preferredHeight: 30
                            placeholderText: "Введите новую задачу"
                            text: model.text
                            color: bright_color
                            font: contentFont

                            background: Rectangle {
                                color: base_2_color
                                radius: 5
                                border.color: todo_field.activeFocus ? mid_1_color : bright_color
                                border.width: 1
                            }

                            onTextChanged: todoModel.setProperty(index, "text", text)
                        }

                        Button {
                            id: todo_delete_button
                            objectName: "todo_delete_button"
                            padding: 5

                            background: Rectangle {
                                color: todo_delete_button.hovered ? base_2_color : Qt.rgba(0, 0, 0, 0)
                                border.color: parent.pressed ? mid_1_color : mid_2_color
                                border.width: 1
                                radius: 5
                            }

                            contentItem: Text {
                                text: "✕"
                                color: bright_color
                                font: barFont
                            }

                            onClicked: {
                                todoModel.remove(index)
                            }
                        }
                    }
                }

                ListView {
                    id: todoListView
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    model: todoModel
                    spacing: 10
                    clip: true
                    delegate: todoDelegate
                }

                Button {
                    id: todo_append_button
                    objectName: "todo_append_button"
                    width: 100
                    Layout.preferredHeight: 30
                    padding: 5

                    background: Rectangle {
                        color: todo_append_button.hovered ? base_2_color : Qt.rgba(0, 0, 0, 0)
                        border.color: parent.pressed ? mid_1_color : mid_2_color
                        border.width: 1
                        radius: 5
                    }

                    contentItem: Text {
                        text: "+ Добавить задачу"
                        color: bright_color
                        font: barFont
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }

                    onClicked: {
                        todoModel.append({"text": "", "checked": false})
                        todoListView.positionViewAtEnd()
                    }
                }
            }

            ColumnLayout{
                Layout.fillWidth: true
                Layout.fillHeight: true
                spacing: 10

                Text{
                    text: "PRIORITY"
                    font: titleFont
                    color: bright_color
                }

                SpinBox {
                    id: spinBox_priority
                    Layout.preferredWidth: 100
                    Layout.preferredHeight: 30
                    from: 1
                    to: 10
                    stepSize: 1
                    value: newPriority

                    background: Rectangle{
                        color: base_2_color
                        radius: 5
                        border.color: bright_color
                        border.width: 1
                    }

                    up.indicator: Rectangle {
                        x: spinBox_priority.mirrored ? 0 : parent.width - width
                        y: 0
                        implicitWidth: 30
                        height: parent.height / 2
                        color: spinBox_priority.up.pressed ? mid_1_color : base_2_color
                        border.color: bright_color
                        border.width: 1

                        Text {
                            anchors.centerIn: parent
                            text: "▲"
                            color: bright_color
                            font.pixelSize: 10
                        }
                    }

                    down.indicator: Rectangle {
                        x: spinBox_priority.mirrored ? 0 : parent.width - width
                        y: parent.height / 2
                        width: 30
                        height: parent.height / 2
                        color: spinBox_priority.down.pressed ? mid_1_color : base_2_color
                        border.color: bright_color
                        border.width: 1

                        Text {
                            anchors.centerIn: parent
                            text: "▼"
                            color: bright_color
                            font.pixelSize: 10
                        }
                    }

                    contentItem: TextInput{
                        text: spinBox_priority.value
                        font: contentFont
                        color: bright_color
                        horizontalAlignment: Text.AlignHCenter - 20
                        verticalAlignment: Text.AlignVCenter
                        readOnly: !spinBox_priority.editable
                    }

                    onValueModified: {
                        output.text = "Current Priority: " + value
                        newPriority = value
                    }
                }

                Text {
                    id: output
                    font: contentFont
                    color: bright_color
                }

                Rectangle{
                    width: newCard_section.width - parent.anchors.margins
                    height: 2
                    color: base_2_color
                }
            }

            Row{
                Layout.fillWidth: true
                spacing: 10
                Button{
                    id: newCardSection_create_button
                    objectName: "newCardSection_create_button"
                    padding: 5
                    Layout.alignment: Qt.AlignBottom
                    anchors.margins: 10

                    background: Rectangle{
                        color: newCardSection_create_button.hovered ? base_2_color: Qt.rgba(0, 0, 0, 0)
                        border.color: parent.pressed ? mid_1_color : mid_2_color
                        border.width: 1
                        radius: 5
                    }

                    contentItem: Text{
                        text: controller.isEditing ? "Change" : "Create"
                        color: bright_color
                        font: barFont
                    }

                    onClicked: {
                        if (newTitle.trim() === "") {
                            creation_warning.visible = true
                            return
                        }

                        creation_warning.visible = false

                        if (dataManager) {
                            if (controller && controller.isEditing && editIndex >= 0) {
                                dataManager.updateCard(
                                    editIndex,
                                    newTitle,
                                    newContent,
                                    newStart,
                                    newDeadline,
                                    newPriority
                                )
                                if (cardsModel) {
                                    var card = cardsModel.get(editIndex)
                                    if (card) {
                                        card.title = newTitle
                                        card.content = newContent
                                        card.start = newStart
                                        card.deadline = newDeadline
                                        card.priority = newPriority
                                    }
                                }
                            } else {
                                dataManager.appendCard(
                                    newTitle,
                                    newContent,
                                    newStart,
                                    newDeadline,
                                    newPriority
                                )
                            }

                            if (cardsModel && typeof cardsModel.updateFromManager === 'function') {
                                cardsModel.updateFromManager()
                            }

                            if (controller) {
                                controller.isEditing = false
                                controller.goToSection("cardsFrame")
                            }
                        }
                    }
                }

                Button{
                    id: newCardSection_back_button
                    objectName: "newCardSection_back_button"
                    padding: 5
                    Layout.alignment: Qt.AlignBottom
                    anchors.margins: 10

                    background: Rectangle{
                        color: newCardSection_back_button.hovered ? base_2_color: Qt.rgba(0, 0, 0, 0)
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
                            if (controller.isEditing){
                                controller.selectedCardIndex = editIndex
                                controller.goToSection("cardDetail")
                            }
                            else{
                                controller.goToSection("cardsFrame")
                            }
                        }
                    }
                }
            }

            Text{
                id: creation_warning
                text: "Ошибка! Напишите хотя бы название"
                font: titleFont
                color: "#e74c3c"
                visible: false
            }
        }
    }
}