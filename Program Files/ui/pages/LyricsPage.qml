import QtQuick
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Layouts
import QtCore
import "../components"
Column {
    required property var root
    id: lyricsPage
    anchors.fill:parent;
    spacing:6;
    clip: true;
    visible:root.page===1 && root.showLyrics
    opacity:visible?1:0;
    Behavior on opacity {
        NumberAnimation {
            duration:180
        }
    }
    Row {
        id: titleRow
        width: parent.width
        height: 44
        spacing:12;
        Tap{
            text:"Back"
            height: 44
            onClicked:root.showLyrics=false
        }
        ExplicitBadge { visible: root.sp.live && !!root.sp.explicit; anchors.verticalCenter: parent.verticalCenter }
        Txt{
            text:root.sp.live?root.sp.title:root.tracks[root.track];
            width: 560;
            elide:Text.ElideRight;
            font.pixelSize:24
        }
    }
    Txt{
        id: artistRow
        width: parent.width
        height: 20
        elide: Text.ElideRight
        text:root.sp.live?root.sp.artist:"Flow demo";
        color:"#a4b5c5"
    }
    Item {
        id: lyricArea
        width: parent.width
        height: Math.max(0, lyricsPage.height - titleRow.height - artistRow.height - followRow.height - seekBar.height - controlsRow.height - 5 * lyricsPage.spacing)
        clip: true
        readonly property color activeInk: "#83b9ff"
        readonly property color playedInk: "#78a9ed"
        readonly property color upcomingInk: "#c5cfdf"
        property bool following: true
        property bool singleLine: root.lyricsMode === "Single Line"
        property bool karaoke: root.lyricsMode === "Karaoke"
        property real lineProgress: {
            if (lineIndex < 0 || lineIndex >= lines.length) return 0;
            if (!root.sp.live) return (root.position % 6) / 6;
            var start = lines[lineIndex].at;
            var end = lineIndex + 1 < lines.length ? lines[lineIndex + 1].at : root.sp.duration;
            return Math.max(0, Math.min(1, (root.livePosition - start) / Math.max(1, end - start)));
        }
        function escapeHtml(text) {
            return text.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;");
        }
        function karaokeText(text, progress) {
            var words = text.match(/\S+|\s+/g) || [];
            var units = [], total = 0;
            for (var i=0; i<words.length; i++) {
                var word = words[i];
                if (/^\s+$/.test(word)) { units.push({text:word, weight:0}); continue; }
                var display = root.syllableKaraoke ? word.replace(/[A-Za-z]{4,}/g, function(w) { return karaokeHelper.hyphenate(w); }) : word;
                var pieces = root.syllableKaraoke ? (display.match(/[^-]+-?|-+/g) || [display]) : [display];
                for (var j=0;j<pieces.length;j++) {
                    var weight = Math.max(1, Math.pow(pieces[j].replace(/[^A-Za-z0-9#]/g, "").length, .75));
                    units.push({text:pieces[j], weight:weight}); total += weight;
                }
            }
            var elapsed=0, result="";
            for (var k=0;k<units.length;k++) {
                var u=units[k];
                if (!u.weight) { result += escapeHtml(u.text); continue; }
                var fraction=Math.max(0, Math.min(1, (progress*total-elapsed)/u.weight));
                var chars=Array.from(u.text);
                for (var c=0;c<chars.length;c++) {
                    var mix=Math.max(0, Math.min(1, fraction*chars.length-c));
                    var ink=Qt.rgba(.77-.26*mix,.81-.08*mix,.87+.13*mix,1);
                    result += '<font color="'+ink+'">'+escapeHtml(chars[c])+'</font>';
                }
                elapsed += u.weight;
            }
            return result;
        }
        function lineText(index) {
            return root.displayLyric(root.sp.live ? (lines[index] || {}).text || "" : lines[index] || "");
        }
        onSingleLineChanged: { following = true; Qt.callLater(function() { lyricArea.follow(false); }); }
        property int lineIndex: root.sp.live ? root.activeLyricIndex : root.activeLyricIndex % root.lyrics.length
        property string trackKey: root.sp.live ? (root.sp.trackId || "") : String(root.track)
        property var lines: root.sp.live ? (root.sp.lines || []) : root.lyrics
        property real scrollTarget: 0
        function follow(animated) {
            if (!following || !lyricsPage.visible || singleLine) return;
            scrollAnimation.stop();
            scrollTarget = Math.max(list.originY, Math.min(list.originY + Math.max(0, list.contentHeight - list.height), list.originY + Math.max(0, lineIndex) * 65 + Math.max(0, (list.height - 65) / 2) + 32.5 - list.height / 2));
            if (animated) { scrollAnimation.from = list.contentY; scrollAnimation.to = scrollTarget; scrollAnimation.start(); }
            else list.contentY = scrollTarget;
        }
        onLineIndexChanged: { follow(true); pulseAnimation.restart(); }
        onTrackKeyChanged: { following = true; Qt.callLater(function() { lyricArea.follow(false); }); }
        Connections { target: lyricsPage; function onVisibleChanged() { if (lyricsPage.visible) { lyricArea.following = true; Qt.callLater(function() { lyricArea.follow(false); }); } } }
        ListView {
            id: list
            anchors.fill: parent
            clip: true
            visible: !lyricArea.singleLine
            model: lyricArea.lines.length
            header: Item { height: Math.max(0, (list.height - 65) / 2); width: 1 }
            footer: Item { height: Math.max(0, (list.height - 65) / 2); width: 1 }
            boundsBehavior: Flickable.StopAtBounds
            onMovementStarted: { scrollAnimation.stop(); lyricArea.following = false; }
            onHeightChanged: if (lyricArea.following) Qt.callLater(function() { lyricArea.follow(false); })
            onContentHeightChanged: if (lyricArea.following) Qt.callLater(function() { lyricArea.follow(false); })
            delegate: Item {
                required property int index
                width: list.width
                height: 65
                property bool activeLine: index === lyricArea.lineIndex
                Txt {
                    anchors.centerIn: parent
                    width: parent.width - 42
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    wrapMode: Text.WordWrap
                    maximumLineCount: 2
                    elide: Text.ElideRight
                    textFormat: parent.activeLine && lyricArea.karaoke ? Text.StyledText : Text.PlainText
                    font.pixelSize: parent.activeLine ? 26 : 18
                    font.bold: parent.activeLine
                    color: parent.activeLine ? lyricArea.activeInk : index < lyricArea.lineIndex ? lyricArea.playedInk : lyricArea.upcomingInk
                    opacity: parent.activeLine ? 1 : Math.max(0, Math.min(1, (parent.y - list.contentY + 12) / 16, (list.contentY + list.height - parent.y - parent.height + 12) / 16))
                    scale: parent.activeLine ? scaleValue.value * (1 + (root.reactiveLyrics && root.beatBorder && lyricArea.karaoke ? .025 * beatDetector.glow : 0)) : 1
                    text: parent.activeLine && lyricArea.karaoke ? lyricArea.karaokeText(lyricArea.lineText(index), lyricArea.lineProgress) : lyricArea.lineText(index)
                }
            }
            ScrollBar.vertical: ScrollBar { policy: lyricArea.following ? ScrollBar.AlwaysOff : ScrollBar.AsNeeded }
        }
        Txt {
            anchors.centerIn: parent
            width: parent.width - 48
            height: parent.height
            visible: lyricArea.singleLine && lyricArea.lineIndex >= 0 && lyricArea.lines.length > 0
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
            wrapMode: Text.WordWrap
            font.pixelSize: 38
            minimumPixelSize: 16
            fontSizeMode: Text.Fit
            font.bold: true
            color: lyricArea.activeInk
            opacity: 1
            scale: scaleValue.value
            text: lyricArea.lineText(lyricArea.lineIndex)
        }
        NumberAnimation { id: scrollAnimation; target: list; property: "contentY"; duration: 330; easing.type: Easing.OutCubic }
        QtObject { id: pulseValue; property real value: 1 }
        QtObject { id: scaleValue; property real value: 1 }
        ParallelAnimation {
            id: pulseAnimation
            NumberAnimation { target: pulseValue; property: "value"; from: 0.55; to: 1; duration: 330 }
            NumberAnimation { target: scaleValue; property: "value"; from: 0.94; to: 1; duration: 330 }
        }
        Txt { anchors.centerIn: parent; visible: lyricArea.lines.length === 0; text: root.sp.lyricsStatus || "No synchronized lyrics available" }
    }
    Item {
        id: followRow
        width: parent.width
        height: visible ? 44 : 0
        visible: !lyricArea.following && !lyricArea.singleLine
        Tap {
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            width: 200
            height: 44
            visible: !lyricArea.following && !lyricArea.singleLine
            text: "Return to current"; onClicked: { lyricArea.following = true; lyricArea.follow(true); }
        }
    }
    Slider {
        id: seekBar
        width: parent.width
        height: 28
        from:0;
        to:root.sp.live?Math.max(1,root.sp.duration):180;
        value:root.sp.live?root.livePosition:root.position;
        onMoved:if(!root.sp.live)root.position=Math.round(value);
        onPressedChanged:if(!pressed && root.sp.live)spotify.command("seek",Math.round(value))
    }
    Row {
        id: controlsRow
        width: parent.width
        height: 50
        spacing:12;
        MediaButton { flow: root; mediaAction: "previous" }
        MediaButton { flow: root }
        MediaButton { flow: root; mediaAction: "next" }
        Txt{
            text:root.playbackTime()
        }
        Txt{
            text:root.sp.controlError||"";
            font.pixelSize:13;
            width:240;
            elide:Text.ElideRight;
            color:"#f0a39a"
        }
    }
}
