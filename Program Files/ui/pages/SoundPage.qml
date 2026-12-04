import QtQuick
import QtQuick.Controls
import "../components"
ScrollView {
    id: view
    required property var root
    anchors.fill: parent
    property bool musicOnly: root.page === 10
    visible: root.page === 9 || musicOnly
    clip: true
    contentWidth: availableWidth
    contentHeight: settingsColumn.implicitHeight
    onVisibleChanged: if (visible) spotify.refreshDevices()
    Column {
    id: settingsColumn
    width: view.availableWidth
    spacing: 8
    Row {
        spacing: 12
        Tap { text: "Back"; onClicked: root.page = musicOnly ? 1 : 5 }
        Txt { text: musicOnly ? "MUSIC SETTINGS" : "SOUND & DEVICES"; color: root.accent }
    }
    Txt { visible: !musicOnly; text: "Local alarm / timer output"; font.pixelSize: 17 }
    Row {
        visible: !musicOnly
        spacing: 10
        GlassComboBox { width: 450; height: 44; model: audio.devices; textRole: "name"; currentIndex: audio.deviceIndex; onActivated: audio.selectDevice(currentIndex) }
        Tap { text: "Test"; onClicked: audio.play(root.sound) }
        Tap { text: "Stop"; onClicked: audio.stop() }
    }
    Row {
        visible: !musicOnly
        spacing: 10
        Txt { text: "Alarm volume"; width: 155 }
        Slider { width: 350; from: 0; to: 100; value: audio.volume; onMoved: audio.setVolume(Math.round(value)) }
        Txt { text: audio.volume + "%" }
    }
    Row {
        visible: musicOnly
        spacing: 12
        Txt { text: "Censor lyrics"; width: 155 }
        Tap { text: root.censorLyrics ? "On" : "Off"; onClicked: root.censorLyrics = !root.censorLyrics }
        Txt { text: "Display only"; font.pixelSize: 16 }
    }
    Row {
        visible: musicOnly
        spacing: 12
        Txt { text: "Lyrics display"; width: 155 }
        GlassComboBox {
            width: 300
            height: 44
            model: ["Regular", "Single Line", "Karaoke"]
            currentIndex: Math.max(0, model.indexOf(root.lyricsMode))
            onActivated: root.lyricsMode = model[currentIndex]
        }
    }
    Row {
        visible: musicOnly
        spacing: 12
        Txt { text: "Syllable karaoke"; width: 155 }
        Tap { text: root.syllableKaraoke ? "On" : "Off"; onClicked: root.syllableKaraoke = !root.syllableKaraoke }
        Txt { text: "Good-bye"; font.pixelSize: 16 }
    }
    Row {
        visible: musicOnly
        spacing: 12
        Txt { text: "Reactive lyrics"; width: 155 }
        Tap { text: root.reactiveLyrics ? "On" : "Off"; onClicked: root.reactiveLyrics = !root.reactiveLyrics }
    }
    Row {
        visible: musicOnly
        spacing: 12
        Txt { text: "Album colors"; width: 155 }
        Tap { text: root.adaptiveColors ? "On" : "Off"; onClicked: root.adaptiveColors = !root.adaptiveColors }
        Txt { text: "Match cover art"; font.pixelSize: 16 }
    }
    Row {
        visible: musicOnly
        spacing: 12
        Txt { text: "Light Sync"; width: 155 }
        Tap { text: root.beatBorder ? "On" : "Off"; onClicked: root.beatBorder = !root.beatBorder }
        Txt { text: root.beatBorder ? ((root.visualData.beats || []).length ? "Synced beats" : root.manualBpm > 0 ? "Manual tempo" : beatDetector.status) : "Music-reactive lighting"; font.pixelSize: 14; width: 450; elide: Text.ElideRight }
    }
    Row {
        visible: musicOnly && root.beatBorder
        spacing: 12
        Txt { text: "Lighting style"; width: 155 }
        Tap { text: root.lightMode === "Ambient" ? "Ambient ✓" : "Ambient"; onClicked: root.lightMode = "Ambient" }
        Tap { text: root.lightMode === "Rave" ? "Rave ✓" : "Rave"; onClicked: root.lightMode = "Rave" }
    }
    Row {
        visible: musicOnly && root.beatBorder
        spacing: 12
        Txt { text: "Light color"; width: 155 }
        GlassComboBox { width: 300; height: 44; model: ["Album", "Fixed", "Rainbow"]; currentIndex: Math.max(0, model.indexOf(root.lightColor)); onActivated: root.lightColor = model[currentIndex] }
    }
    Row {
        visible: musicOnly && root.beatBorder
        spacing: 12
        Txt { text: "Intensity"; width: 155 }
        Slider { width: 300; from: 0; to: 100; value: root.lightIntensity; onMoved: root.lightIntensity = Math.round(value) }
        Txt { text: root.lightIntensity + "%" }
    }
    Row {
        visible: musicOnly && root.beatBorder
        spacing: 12
        Txt { text: "Bass sensitivity"; width: 155 }
        Slider { width: 300; from: 0; to: 100; value: root.bassSensitivity; onMoved: root.bassSensitivity = Math.round(value) }
        Txt { text: root.bassSensitivity + "%" }
    }
    Row {
        visible: musicOnly && root.beatBorder
        spacing: 12
        Txt { text: "Dynamic glow"; width: 155 }
        Slider { width: 300; from: 0; to: 100; value: root.dynamicGlow; onMoved: root.dynamicGlow = Math.round(value) }
        Txt { text: root.dynamicGlow + "%" }
    }
    Row {
        visible: musicOnly && root.beatBorder
        spacing: 12
        Txt { text: "Bass drops"; width: 155 }
        Tap { text: root.bassDrops ? "On" : "Off"; onClicked: root.bassDrops = !root.bassDrops }
    }
    Row {
        visible: musicOnly && root.beatBorder
        spacing: 12
        Txt { text: "Beat mode"; width: 155 }
        Tap { text: root.manualBpm === 0 ? "Automatic ✓" : "Automatic"; onClicked: root.manualBpm = 0 }
        Tap { text: root.manualBpm > 0 ? "Manual ✓" : "Manual"; onClicked: if (root.manualBpm === 0) root.manualBpm = 80 }
    }
    Column {
        visible: musicOnly && root.beatBorder && root.manualBpm === 0
        width: parent.width
        spacing: 6
        Txt { text: beatDetector.status; width: parent.width; wrapMode: Text.Wrap; font.pixelSize: 14 }
        Row {
            spacing: 12
            Txt { text: "Audio level"; width: 155 }
            ProgressBar { width: 150; from: 0; to: 1; value: beatDetector.level }
            Txt { text: "Beats: " + beatDetector.count + " / " + beatDetector.bpm + " BPM" }
            Tap { text: "Retry"; enabled: !!root.sp.playing && !root.night; onClicked: beatDetector.retry() }
        }
    }
    Row {
        visible: musicOnly && root.beatBorder && root.manualBpm === 0
        spacing: 10
        Txt { text: "Timing offset"; width: 155 }
        Tap { text: "−"; onClicked: root.beatOffset = Math.max(-150, root.beatOffset - 15) }
        Txt { text: root.beatOffset + " ms"; width: 100 }
        Tap { text: "+"; onClicked: root.beatOffset = Math.min(150, root.beatOffset + 15) }
        Tap { text: "Reset"; onClicked: root.beatOffset = 0 }
    }
    Row {
        visible: musicOnly && root.beatBorder && root.manualBpm > 0
        spacing: 12
        Txt { text: "Fallback tempo"; width: 155 }
        Tap { text: "−"; onClicked: root.manualBpm = root.manualBpm <= 40 ? 0 : root.manualBpm - 5 }
        Txt { text: root.manualBpm ? root.manualBpm + " BPM" : "Off"; width: 100 }
        Tap { text: "+"; onClicked: root.manualBpm = root.manualBpm === 0 ? 40 : Math.min(200, root.manualBpm + 5) }
    }
    Txt { text: "Spotify output · " + (root.sp.deviceName || "Not connected"); font.pixelSize: 17; width: 740; elide: Text.ElideRight }
    Row {
        spacing: 10
        GlassComboBox {
            id: devices
            width: 450; height: 44; model: (root.sp.devices || []).filter(function(d){return d.id && !d.is_restricted}); textRole: "name"
            enabled: root.sp.live
        }
        Tap { text: "Refresh"; enabled: root.sp.live; onClicked: spotify.refreshDevices() }
        Tap { text: "Transfer"; enabled: root.sp.live && devices.currentIndex >= 0; onClicked: spotify.transferDevice(devices.model[devices.currentIndex].id) }
    }
    Row {
        spacing: 10
        Txt { text: "Music volume"; width: 155 }
        Slider { width: 350; from: 0; to: 100; value: root.sp.volume || 0; enabled: root.sp.live && root.sp.supportsVolume && !root.sp.commandPending; onPressedChanged: if (!pressed && enabled) spotify.command("volume", Math.round(value)) }
        Txt { text: root.sp.supportsVolume ? (root.sp.volume || 0) + "%" : "Unavailable"; font.pixelSize: 16 }
    }
    Txt { text: root.sp.controlError || root.sp.status || ""; width: 740; elide: Text.ElideRight; font.pixelSize: 13 }
}
}
