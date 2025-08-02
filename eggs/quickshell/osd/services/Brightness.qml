pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

// Tracks monitor brightness via the state file written by ~/.local/bin/ddcbrightness
// ("<current> <max>", atomically replaced on every change). DDC/CI has no change
// events, so the script pushes them to us by writing this file.
Singleton {
  id: root

  readonly property real ratio: maxValue > 0 ? current / maxValue : 0

  // Emitted on every write of the state file, even if the value is unchanged,
  // so pressing "brighter" at 100% still shows the OSD.
  signal updated

  property real current: 0
  property real maxValue: 0
  // The first load (or failed load) at startup must not pop up the OSD.
  property bool initialLoadDone: false

  FileView {
    path: Quickshell.env("XDG_RUNTIME_DIR") + "/ddcbrightness"
    watchChanges: true

    onFileChanged: reload()

    onLoaded: {
      const [cur, max] = text().trim().split(/\s+/).map(Number);
      if (!isNaN(cur) && max > 0) {
        root.current = cur;
        root.maxValue = max;
        if (root.initialLoadDone)
          root.updated();
      }
      root.initialLoadDone = true;
    }

    // File missing (never written yet, or removed after a failed DDC write).
    onLoadFailed: root.initialLoadDone = true
  }
}
