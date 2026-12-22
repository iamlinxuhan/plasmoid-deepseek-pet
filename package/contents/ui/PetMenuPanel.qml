pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import org.kde.kirigami as Kirigami
import "AnimCatalog.js" as Catalog

/*
 * 菜单本体（纯 Item）。普通桌面组件里套在 QQC2.Popup 里；
 * Layer Shell 模式里放进独立的 LayerPetMenuWindow，保证菜单自己也在最上层。
 * 视觉参考 XiaoFan-Pet 的浅色圆角卡片风格，使用独立的蓝色系配色，
 * 不随 Plasma 主题变化。左侧分类栏方便浏览大量动作。
 */
Rectangle {
    id: menu

    property bool petSleeping: false
    property bool hasSleep: true
    property int categoryIndex: 0
    property var actionListRef: actionGrid
    property var allCategories: []

    signal playRequested(string name)
    signal walkRequested(string name)
    signal idleRequested()
    signal turnRequested()
    signal sleepRequested()
    signal wakeRequested()
    signal resetRequested()
    signal chimeRequested()
    signal configureRequested()
    signal dismissRequested()

    readonly property string currentCategoryId: allCategories[categoryIndex] ? allCategories[categoryIndex].id : ""
    readonly property var currentActions: allCategories[categoryIndex] ? allCategories[categoryIndex].actions : []

    width: 504
    height: 576
    color: "transparent"
    focus: true
    Keys.onEscapePressed: menu.dismissRequested()

    component BlueButton: QQC2.Button {
        id: control
        property bool active: false

        implicitHeight: 30
        font.pixelSize: 12
        padding: 4

        background: Rectangle {
            radius: 8
            color: control.down ? "#a9cdf4"
                 : control.hovered ? "#d2e6fb"
                 : control.active ? "#c6dff9"
                 : "#e6f1fd"
            border.width: 1
            border.color: control.down ? "#4a86c8"
                        : control.hovered ? "#6fa1d4"
                        : "#8fb8de"
            Behavior on color { ColorAnimation { duration: 90 } }
            Behavior on border.color { ColorAnimation { duration: 90 } }
        }

        contentItem: Text {
            text: control.text
            color: "#20405f"
            font.pixelSize: control.font.pixelSize
            font.bold: control.font.bold
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
            elide: Text.ElideRight
        }
    }

    Component.onCompleted: rebuild()

    function rebuild() {
        var out = [];
        for (var i = 0; i < Catalog.CATEGORIES.length; i++) {
            out.push({ id: Catalog.CATEGORIES[i].id, actions: Catalog.CATEGORIES[i].actions });
        }
        var moves = [];
        for (var j = 0; j < Catalog.MOVES.actions.length; j++) {
            moves.push(Catalog.MOVES.actions[j].name);
        }
        out.push({ id: "走动", actions: moves });
        out.push({ id: "点击回应", actions: Catalog.CLICKS });
        allCategories = out;
        if (categoryIndex >= out.length) {
            categoryIndex = 0;
        }
    }

    function resetView() {
        categoryIndex = 0;
        resetTimer.restart();
    }

    Timer {
        id: resetTimer
        interval: 60
        repeat: false
        onTriggered: {
            categoryList.positionViewAtBeginning();
            actionGrid.contentY = 0;
        }
    }

    Kirigami.ShadowedRectangle {
        anchors.fill: parent
        anchors.margins: 1
        color: "#f6faff"
        radius: 14
        border.width: 1
        border.color: "#a9c4e0"
        shadow.size: 18
        shadow.color: Qt.rgba(0, 0, 0, 0.28)
        shadow.yOffset: 4
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 12
        spacing: 8

        // 标题栏
        RowLayout {
            Layout.fillWidth: true
            spacing: 8

            Text {
                Layout.fillWidth: true
                text: "大肥鱼桌宠"
                font.bold: true
                font.pixelSize: 15
                color: "#1d3550"
                elide: Text.ElideRight
            }

            BlueButton {
                text: "×"
                implicitWidth: 28
                implicitHeight: 26
                padding: 0
                onClicked: menu.dismissRequested()
            }
        }

        // 主体：左侧分类 + 右侧动作
        RowLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 10

            ListView {
                id: categoryList
                Layout.preferredWidth: 126
                Layout.fillHeight: true
                clip: true
                model: menu.allCategories
                currentIndex: menu.categoryIndex
                spacing: 4

                delegate: Item {
                    id: catItem

                    required property var modelData
                    required property int index

                    readonly property bool selected: index === menu.categoryIndex

                    width: ListView.view.width
                    height: 36

                    Rectangle {
                        anchors.fill: parent
                        radius: 8
                        color: catItem.selected
                               ? (catHover.containsMouse ? "#c3dcf8" : "#d2e6fb")
                               : (catHover.containsMouse ? "#e6f1fd" : "transparent")
                        border.width: catItem.selected ? 1 : 0
                        border.color: "#8fb8de"
                        Behavior on color { ColorAnimation { duration: 90 } }
                    }

                    Text {
                        anchors.left: parent.left
                        anchors.leftMargin: 12
                        anchors.right: parent.right
                        anchors.rightMargin: 8
                        anchors.verticalCenter: parent.verticalCenter
                        text: catItem.modelData.id
                        color: catItem.selected ? "#17324f" : "#466684"
                        font.pixelSize: 13
                        font.bold: catItem.selected
                        elide: Text.ElideRight
                    }

                    MouseArea {
                        id: catHover
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: menu.categoryIndex = catItem.index
                    }
                }
            }

            // 右侧动作区
            ColumnLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                spacing: 6

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 6

                    Text {
                        text: menu.currentCategoryId
                        font.bold: true
                        font.pixelSize: 13
                        color: "#2b6099"
                    }
                    Text {
                        text: menu.currentActions.length + " 项"
                        font.pixelSize: 11
                        color: "#6b8aa8"
                    }
                    Item { Layout.fillWidth: true }
                }

                Item {
                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    GridView {
                        id: actionGrid
                        anchors.fill: parent
                        anchors.rightMargin: 8
                        clip: true
                        model: menu.currentActions
                        cellWidth: width / 2
                        cellHeight: 35
                        boundsBehavior: Flickable.StopAtBounds
                        flickableDirection: Flickable.VerticalFlick

                        delegate: BlueButton {
                            id: actionButton

                            required property string modelData

                            width: actionGrid.cellWidth - 6
                            height: 30
                            text: modelData
                            onClicked: {
                                menu.playRequested(actionButton.modelData);
                                menu.dismissRequested();
                            }
                        }

                        onModelChanged: Qt.callLater(function () { contentY = 0; })
                    }

                    // 细滚动条
                    Rectangle {
                        visible: actionGrid.contentHeight > actionGrid.height
                        anchors.right: parent.right
                        anchors.rightMargin: 1
                        width: 4
                        radius: width / 2
                        color: "#7fa6cb"
                        opacity: 0.55
                        height: Math.max(28, actionGrid.height * actionGrid.height / actionGrid.contentHeight)
                        y: actionGrid.contentHeight > actionGrid.height
                           ? (actionGrid.height - height) * actionGrid.contentY / (actionGrid.contentHeight - actionGrid.height)
                           : 0
                        Behavior on y { SmoothedAnimation { duration: 80 } }
                    }
                }
            }
        }

        // 底部快捷操作
        RowLayout {
            Layout.fillWidth: true
            spacing: 6

            BlueButton {
                Layout.fillWidth: true
                Layout.preferredHeight: 32
                text: "待机"
                onClicked: { menu.idleRequested(); menu.dismissRequested(); }
            }
            BlueButton {
                Layout.fillWidth: true
                Layout.preferredHeight: 32
                text: "转身"
                onClicked: { menu.turnRequested(); menu.dismissRequested(); }
            }
            BlueButton {
                Layout.fillWidth: true
                Layout.preferredHeight: 32
                text: "回原位"
                onClicked: { menu.resetRequested(); menu.dismissRequested(); }
            }
            BlueButton {
                Layout.fillWidth: true
                Layout.preferredHeight: 32
                text: menu.petSleeping ? "叫醒" : "睡觉"
                active: menu.petSleeping
                visible: menu.hasSleep
                onClicked: {
                    if (menu.petSleeping) {
                        menu.wakeRequested();
                    } else {
                        menu.sleepRequested();
                    }
                    menu.dismissRequested();
                }
            }
            BlueButton {
                Layout.fillWidth: true
                Layout.preferredHeight: 32
                text: "报时"
                onClicked: { menu.chimeRequested(); menu.dismissRequested(); }
            }
            BlueButton {
                Layout.fillWidth: true
                Layout.preferredHeight: 32
                text: "设置"
                onClicked: { menu.configureRequested(); menu.dismissRequested(); }
            }
        }
    }
}
