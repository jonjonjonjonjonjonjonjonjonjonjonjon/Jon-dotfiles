import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import Quickshell.Wayland

Item {
    id: root
    width: 1
    height: 1
    property var theme: DefaultTheme {}

    property int selectedIndex: 0

    function openMenu() {
        selectedIndex = 0;
        uptimeProc.running = true;
        menuWindow.visible = true;
        popupContainer.forceActiveFocus();
    }

    function executeSelected() {
        const commands = [
            ["systemctl", "poweroff"],
            ["systemctl", "reboot"],
            ["systemctl", "suspend"],
            ["pkill", "hyprland"]
        ];

        menuWindow.visible = false;
        actionProc.command = commands[selectedIndex];
        actionProc.running = true;
    }

    IpcHandler {
        target: "power"

        function toggle(): void {
            if (menuWindow.visible)
                menuWindow.visible = false;
            else
                root.openMenu();
        }
    }

    Process {
        id: uptimeProc
        command: ["uptime", "-p"]
        property string uptimeText: "Uptime: Calculating..."

        stdout: SplitParser {
            onRead: data => {
                uptimeProc.uptimeText =
                    data.trim().replace(/^up\s+/, "Uptime: ");
            }
        }
    }

    Process {
        id: actionProc
        command: []
        running: false
    }

    PanelWindow {
        id: menuWindow

        visible: false
        color: "#90000000"

        anchors {
            top: true
            bottom: true
            left: true
            right: true
        }

        WlrLayershell.layer: WlrLayer.Overlay
        WlrLayershell.keyboardFocus: visible
            ? WlrKeyboardFocus.Exclusive
            : WlrKeyboardFocus.None

        Shortcut {
            sequence: "Escape"
            onActivated: menuWindow.visible = false
        }
        Shortcut {
            sequence: "Right"
            onActivated: root.selectedIndex = (root.selectedIndex + 1) % 4
        }
        Shortcut {
            sequence: "Left"
            onActivated: root.selectedIndex = (root.selectedIndex + 3) % 4
        }
        Shortcut {
            sequence: "Return"
            onActivated: root.executeSelected()
        }

        MouseArea {
            anchors.fill: parent
            onClicked: menuWindow.visible = false
        }

        Rectangle {
            id: popupContainer
            width: 600
            height: 350
            anchors.centerIn: parent
            color: root.theme.bgBase
            //radius: 20
            border.color: root.theme.bgBorder
            border.width: 1
            focus: true

            MouseArea {
                anchors.fill: parent
                onClicked: mouse.accepted = true
            }

            ColumnLayout {
                anchors.centerIn: parent
                spacing: 30

                ColumnLayout {
                    Layout.alignment: Qt.AlignHCenter
                    spacing: 5

                    Text {
                        text: "Session"
                        color: root.theme.textPrimary
                        font.pixelSize: 26
                        font.bold: true
                        font.family: Theme.fontFamily
                        Layout.alignment: Qt.AlignHCenter
                    }

                    Text {
                        text: uptimeProc.uptimeText
                        color: root.theme.textSecondary
                        font.pixelSize: 14
                        font.family: Theme.fontFamily
                        Layout.alignment: Qt.AlignHCenter
                    }
                }

                RowLayout {
                    Layout.alignment: Qt.AlignHCenter
                    spacing: 15

                    Repeater {
                        model: [
                            { title: "Shutdown", icon: "" },
                            { title: "Reboot", icon: "" },
                            { title: "Suspend", icon: "" },
                            { title: "Log Out", icon: "󰍃" }
                        ]

                        Rectangle {
                            required property int index
                            required property var modelData

                            property bool isSelected:
                                root.selectedIndex === index

                            width: 120
                            height: 120
                            //radius: 24
                            color: isSelected
                                ? root.theme.accentPrimary
                                : root.theme.bgSurface

                            Behavior on color {
                                ColorAnimation { duration: 150 }
                            }

                            ColumnLayout {
                                anchors.centerIn: parent
                                spacing: 15

                                Text {
                                    text: modelData.icon
                                    font.pixelSize: 36
                                    font.family: "JetBrainsMono Nerd Font"
                                    color: isSelected
                                        ? root.theme.textPrimary
                                        : root.theme.textPrimary
                                    Layout.alignment: Qt.AlignHCenter
                                }

                                Text {
                                    text: modelData.title
                                    font.pixelSize: 15
                                    font.bold: true
                                    font.family: Theme.fontFamily
                                    color: isSelected
                                        ? Theme.foregroundFor(root.theme.accentPrimary)
                                        : root.theme.textPrimary
                                    Layout.alignment: Qt.AlignHCenter
                                }
                            }

                            MouseArea {
                                anchors.fill: parent
                                hoverEnabled: true
                                cursorShape: Qt.PointingHandCursor
                                onEntered: root.selectedIndex = index
                                onClicked: root.executeSelected()
                            }
                        }
                    }
                }

                Text {
                    text: "Use arrow keys to navigate, Enter to select, Esc to cancel"
                    color: root.theme.textSecondary
                    font.pixelSize: 12
                    font.family: Theme.fontFamily
                    Layout.alignment: Qt.AlignHCenter
                }
            }
        }
    }
}
