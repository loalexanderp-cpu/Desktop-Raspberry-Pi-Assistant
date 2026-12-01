import QtQuick
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Layouts
import QtCore
import "../components"
Column {
    required property var root
    anchors.fill:parent;
    spacing:8;
    visible:root.page===1 && root.showLyrics
    opacity:visible?1:0;
    Behavior on opacity {
        NumberAnimation {
            duration:180
        }
    }
    Row {
        spacing:12;
        Tap{
            text:"Back";
            onClicked:root.showLyrics=false
        }
        Txt{
            text:root.sp.live?root.sp.title:root.tracks[root.track];
            width:450;
            elide:Text.ElideRight;
            font.pixelSize:24
        }
    }
    Txt{
        text:root.sp.live?root.sp.artist:"Flow demo";
        color:"#a4b5c5"
    }
    Item {
        width:752;
        height:195
        Column {
            anchors.centerIn:parent;
            spacing:10;
            width:740
            Repeater {
                model:3;
                Txt {
                    required property int index;
                    width:740;
                    horizontalAlignment:Text.AlignHCenter;
                    wrapMode:Text.WordWrap;
                    maximumLineCount:2;
                    elide:Text.ElideRight;
                    font.pixelSize:index===1?26:18;
                    font.bold:index===1;
                    color:index<=1?"#78a9ed":"#8394a6";
                    textFormat:Text.PlainText;
                    text: root.sp.live?((root.sp.lines||[]).length?root.lyricLine(index-1):(index===1?(root.sp.lyricsStatus||"No synchronized lyrics available"):"")):root.lyrics[(Math.floor(root.position/6)+index+root.lyrics.length-1)%root.lyrics.length]
                }
            }
        }
    }
    Slider {
        width:740;
        from:0;
        to:root.sp.live?Math.max(1,root.sp.duration):180;
        value:root.sp.live?root.livePosition:root.position;
        onMoved:if(!root.sp.live)root.position=Math.round(value);
        onPressedChanged:if(!pressed && root.sp.live)spotify.command("seek",Math.round(value))
    }
    Row {
        spacing:16;
        MediaButton {
            flow: root;
        }
        Txt{
            text:root.playbackTime()
        }
        Txt{
            text:root.sp.controlError||"";
            font.pixelSize:13;
            width:390;
            elide:Text.ElideRight;
            color:"#f0a39a"
        }
    }
}
