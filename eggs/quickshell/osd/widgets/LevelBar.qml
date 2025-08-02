import QtQuick
import qs

Rectangle {
  id: root

  property double ratio: 0
  property double ratioMax: 1.0
  property bool dimmed: false

  implicitHeight: 5
  radius: height / 2
  color: Theme.colorTrack
  opacity: dimmed ? 0.4 : 1.0

  Rectangle {
    anchors {
      left: parent.left
      top: parent.top
      bottom: parent.bottom
    }

    color: Theme.colorFill
    implicitWidth: parent.width / root.ratioMax * Math.min(root.ratioMax, root.ratio)
    radius: parent.radius
  }
}
