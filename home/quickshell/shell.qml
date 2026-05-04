import QtQuick
import QtQuick.Layouts
import Quickshell

ShellRoot {
  PanelWindow {
    id: bar
    anchors {
      top: true
      left: true
      right: true
    }

    implicitHeight: 40
    color: "transparent"

    Rectangle {
      anchors.fill: parent
      anchors.margins: 8
      radius: 14
      color: "#dd282828"
      border.color: "#665c54"
      border.width: 1

      RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 14
        anchors.rightMargin: 14
        spacing: 14

        Text {
          text: "NOCTALIA"
          color: "#d79921"
          font.family: "JetBrains Mono"
          font.pixelSize: 13
          font.bold: true
          letterSpacing: 2
        }

        Row {
          spacing: 6
          Repeater {
            model: 10
            Rectangle {
              width: 28
              height: 22
              radius: 8
              color: index === 0 ? "#665c54" : "#3c3836"

              Text {
                anchors.centerIn: parent
                text: index + 1 === 10 ? "X" : String(index + 1)
                color: index === 0 ? "#fbf1c7" : "#928374"
                font.family: "JetBrains Mono"
                font.pixelSize: 11
                font.bold: true
              }
            }
          }
        }

        Text {
          Layout.fillWidth: true
          text: "dev@dev"
          color: "#83a598"
          font.family: "JetBrains Mono"
          font.pixelSize: 12
          elide: Text.ElideRight
        }

        Text {
          id: clock
          color: "#ebdbb2"
          font.family: "JetBrains Mono"
          font.pixelSize: 13
          font.bold: true

          function updateTime() {
            clock.text = Qt.formatDateTime(new Date(), "hh:mm")
          }

          Component.onCompleted: updateTime()

          Timer {
            interval: 1000
            running: true
            repeat: true
            onTriggered: clock.updateTime()
          }
        }
      }
    }
  }
}
