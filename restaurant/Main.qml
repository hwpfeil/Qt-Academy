import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts

ApplicationWindow {
    id: appWindow

    /* Your menu ordering application should contain the following:

    - A variety of Controls from the Qt Quick Controls module
    such as Page, Pane, Button, Slider, RadioButton or Dials.
    - An ApplicationWindow that has a suitably appetising background
    - A cuisine-themed font to use across your whole design.
    - A restaurant name that you can put in the ApplicationWindow header.
    - Customise the ApplicationWindow palette to adjust your Controls' colors
    - Organise your menu into visual Pages with titles for Starters, Mains and Desserts,
    listing some menu items, showing a price and a quantity selection.
    - The total cost of the selected items should be shown in the ApplicationWindow footer
    - Consider how your design could be made from re-usable components as QML Files
    - Add a Button for "submitting" the order and show a visual status that the order
    is busy being processed, and then completed. A Timer can be used to simulate this.
    - If using anchors to arrange your design becomes complex, try using
    RowLayout and ColumnLayout from the Qt Quick Layouts module.
    */

    width: 700
    height: 800
    visible: true
    title: qsTr("Chez Brauhouse")

    Palette {
        id: lightPalette
        dark: "black"
        window: "white"
        windowText: "black"
    }

    FontLoader {
        id: germanFont
        source: "fonts/BreitkopfFraktur.ttf"
    }

    Item {
        id: menuCover
        visible: true
        // provide a green border
        anchors.fill: parent
        Rectangle {
            id: topBorder
            color: "green"
            height: 40
            anchors {
                top: menuCover.top
                left: menuCover.left
                right: menuCover.right
            }
            Text {
                id: housNammen
                anchors.top: parent.bottom
                anchors.horizontalCenter: parent.horizontalCenter
                text: "Chez Brathaus"
                font.family: "Breitkopf Fraktur"
                font.pointSize: 52
            }
        }
        Rectangle {
            id: leftBorder
            color: "green"
            width: 40
            anchors {
                left: menuCover.left
                top: topBorder.bottom
                bottom: parent.bottom
            }
        }
        Rectangle {
            id: rightBorder
            color: "green"
            width: 40
            anchors {
                right: menuCover.right
                top: topBorder.bottom
                bottom: menuCover.bottom
            }
        }
        Rectangle {
            id: bottomBorder
            color: "green"
            height: 40
            anchors {
                left: leftBorder.right
                right: rightBorder.left
                bottom: menuCover.bottom
            }
        }
        Text {
            id: traditionNammen
            y: 120
            anchors.horizontalCenter: parent.horizontalCenter
            text: "Traditional German Cuisine"
            font.family: "Breitkopf Fraktur"
            font.pointSize: 24
        }
        Image {
            id: coverImage
            anchors.centerIn: parent
            scale: 0.7
            source: "images/traditional-german-food.webp"
        }

        Text {
            x: 300
            y: 650
            font.pointSize: 24
            font.family: "Breitkopf Fraktur"
            text: "Clicken Sie here to order..."
            MouseArea {
                anchors.fill: parent
                onClicked: {
                    menuCover.visible = false
                    menu.visible = true
                    menuFooter.visible = true
                }
            }
        }
    }
    Item {
        id: menu
        anchors.fill: parent
        visible: false
        Image {
            anchors.centerIn: parent
            source: Qt.resolvedUrl("images/RhineCastle.jpg")
            fillMode: Image.PreserveAspectCrop
            opacity: 0.3
        }

        readonly property real totalOrderCost: starters.subtotal +
                                               mains.subtotal +
                                               sides.subtotal +
                                               tipSlider.value
        palette: lightPalette

        Pane {
            anchors {
                left: parent.left
                right: parent.horizontalCenter
                top: parent.top
                bottom: parent.bottom
            }

            padding: 8

            background: Rectangle {
                color: "transparent"
                border.color: palette.windowText
            }

            ColumnLayout {
                anchors.fill: parent

                MenuSection {
                    id: starters
                    title: qsTr("Starters")
                    Layout.fillWidth: true

                    item1 {
                        name: qsTr("Potato Pancakes")
                        cost: 10
                    }
                    item2 {
                        name: qsTr("Sauerkraut Quiche")
                        cost: 12
                    }
                    item3 {
                        name: qsTr("Bratkartoffeln")
                        cost: 15
                    }
                }

                MenuSection {
                    id: mains

                    title: qsTr("Mains")

                    Layout.fillWidth: true

                    item1 {
                        name: qsTr("Rouladen")
                        cost: 20
                    }
                    item2 {
                        name: qsTr("Saurbraten")
                        cost: 25
                    }
                    item3 {
                        name: qsTr("Wienershnitzel")
                        cost: 28
                    }
                }
            }
        }

        Pane {
            anchors {
                left: parent.horizontalCenter
                right: parent.right
                top: parent.top
                bottom: parent.bottom
            }
            padding: 8

            background: Rectangle {
                color: "transparent"
                border.color: palette.windowText
            }

            ColumnLayout {
                anchors.fill: parent

                MenuSection {
                    id: sides

                    title: qsTr("Sides")

                    Layout.fillWidth: true

                    item1 {
                        name: qsTr("Thuringian Bratwurst")
                        cost: 10
                    }
                    item2 {
                        name: qsTr("Konigsberger Klopse")
                        cost: 12
                    }
                    item3 {
                        name: qsTr("German Potato Salad")
                        cost: 15
                    }
                }

                MenuSection {
                    id: desserts

                    title: qsTr("Desserts")

                    Layout.fillWidth: true

                    item1 {
                        name: qsTr("Apfelkuchen")
                        cost: 15
                    }
                    item2 {
                        name: qsTr("Bayerische Creme")
                        cost: 18
                    }
                    item3 {
                        name: qsTr("Raisin Stollen")
                        cost: 12
                    }
                }

                Label {
                    id: diningOptionsLabel

                    Layout.fillWidth: true
                    font.pixelSize: 30
                    text: qsTr("Dining Options")
                }

                RowLayout {

                    RadioButton {
                        id: eatInRadioButton

                        text: qsTr("Eat In")
                    }

                    RadioButton {
                        id: takeawayButton

                        text: qsTr("Take away")
                    }
                }

                Label {
                    id: tipLabel

                    Layout.fillWidth: true
                    font.pixelSize: 30
                    text: qsTr("Tip Amount")
                }

                RowLayout {

                    Slider {
                        id: tipSlider

                        Layout.fillWidth: true

                        from: 0
                        to: 100
                        stepSize: 10
                        snapMode: Slider.SnapAlways
                    }

                    Label {
                        id: tipValue

                        font.pixelSize: 30
                        text: `$${tipSlider.value}`
                    }
                }
            }
        }
    }

    Pane {
        id: orderProcessing

        visible: false
        anchors.centerIn: parent
        width: appWindow.width / 2
        height: appWindow.height / 3

        background: Rectangle {
            color: palette.window
            border.color: palette.windowText
        }

        ColumnLayout {
            anchors.centerIn: parent

            Label {
                id: orderStatus
                text: qsTr("Processing Order: $%1").arg(menu.totalOrderCost)
                Layout.alignment: Qt.AlignHCenter
            }
            BusyIndicator {
                running: visible
                Layout.alignment: Qt.AlignHCenter
            }
        }
    }

    Pane {
        id: orderProcessed

        visible: false
        anchors.centerIn: parent
        width: appWindow.width / 2
        height: appWindow.height / 3

        background: Rectangle {
            color: palette.window
            border.color: palette.windowText
        }

        Label {
            text: qsTr("Order Processed!")
            anchors.centerIn: parent
        }

        TapHandler {
            onTapped: orderProcessed.visible = false
        }
    }

    Timer {
        id: orderProcessingTimer
        interval: 2000
        repeat: false
        onRunningChanged: if(running) {
                              orderProcessing.visible = true
                          }

        onTriggered: {
            orderProcessing.visible = false
            orderProcessed.visible = true
        }
    }

    footer: Pane {
        id: menuFooter
        visible: false
        padding: 8

        background: Rectangle {
            color: palette.window
            opacity: 0.5
        }

        RowLayout {
            anchors.fill: parent

            Label {
                id: orderTotal
                text: qsTr("Total Order Cost: $%1").arg(menu.totalOrderCost)
                font.pixelSize: 30
                Layout.fillWidth: true
            }

            Button {
                id: orderButton
                text: qsTr("Order Now")
                enabled: menu.totalOrderCost > 0 &&
                         (eatInRadioButton.checked || takeawayButton.checked)
                onClicked: orderProcessingTimer.restart()
            }
        }
    }
}

