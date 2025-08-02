import QtQuick
import Quickshell
import qs
import qs.services

Scope {
  id: root

  property bool shouldShowOsd: false
  // What the OSD currently displays: "volume" or "brightness"
  property string mode: "volume"

  function show(mode) {
    root.mode = mode;
    root.shouldShowOsd = true;
    hideTimer.restart();
  }

  Connections {
    target: Audio.sink?.audio ?? null

    function onVolumeChanged() {
      root.show("volume");
    }

    function onMutedChanged() {
      root.show("volume");
    }
  }

  Connections {
    target: Brightness

    function onUpdated() {
      root.show("brightness");
    }
  }

  Timer {
    id: hideTimer
    interval: Theme.hideDelay
    onTriggered: root.shouldShowOsd = false
  }

  // NOTE: The OSD window will be created and destroyed based on shouldShowOsd.
  // PanelWindow.visible could be set instead of using a loader.
  // using a loader will reduce the memory overhead when the window isn't open.
  LazyLoader {
    active: root.shouldShowOsd

    Osd {
      mode: root.mode
    }
  }
}
