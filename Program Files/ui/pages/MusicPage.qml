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
    visible:root.page===1 && !root.showLyrics
    opacity:visible?1:0;
    Behavior on opacity {
        NumberAnimation {
            duration:180
        }
    }
    Row {
        spacing:12;
        Txt{
            text:root.sp.live?"SPOTIFY":"DEMO MUSIC";
            color:root.accent;
            width:180
        }
        Tap{
            text:root.sp.live?"Disconnect":"Connect Spotify";
            width:180;
            height:40;
            onClicked:{
                if(root.sp.live)spotify.disconnectAccount();
                else root.spotifyDialog.open()
            }
        }
        Txt{
            text:root.sp.status||"";
            width:270;
            elide:Text.ElideRight;
            font.pixelSize:15
        }
        Tap {
            width: 48
            height: 44
            Accessible.name: "Music settings"
            contentItem: Item { NavigationIcon { anchors.centerIn: parent; kind: 6; ink: "#edf4fa" } }
            onClicked: root.page = 10
        }
    }
    Row {
        spacing:16;
        Rectangle {
            width:140;
            height:140;
            radius:12;
            color:"#293a43";
            Txt{
                anchors.centerIn:parent;
                text:"♫";
                font.pixelSize:60
            }
            Image{
                anchors.fill:parent;
                source:root.sp.live?(root.sp.art||""):"";
                fillMode:Image.PreserveAspectFit;
                asynchronous:true;
                opacity:status===Image.Ready?1:0;
                Behavior on opacity {
                    NumberAnimation {
                        duration:250
                    }
                }
            }
        }
        Column {
            spacing:6;
            width:590;
            Row {
                width: parent.width
                spacing: 6
                ExplicitBadge { id: musicBadge; visible: root.sp.live && !!root.sp.explicit; anchors.verticalCenter: parent.verticalCenter }
                Txt { text: root.sp.live ? root.sp.title : root.tracks[root.track]; font.pixelSize: 27; width: parent.width - (musicBadge.visible ? 29 : 0); elide: Text.ElideRight }
            }
            Txt{
                text:root.sp.live?root.sp.artist:"Flow demo · no audio";
                color:"#a4b5c5";
                width:parent.width;
                elide:Text.ElideRight
            }
            Tap{
                text:"Show Lyrics";
                width:180;
                onClicked:root.showLyrics=true
            }
        }
    }
    Slider {
        width:740;
        from:0;
        to:root.sp.live?Math.max(1,root.sp.duration):179;
        value:root.sp.live?root.livePosition:root.position;
        onMoved:{
            if(!root.sp.live)root.position=Math.round(value)
        }
        onPressedChanged:if(!pressed && root.sp.live)spotify.command("seek",Math.round(value))
    }
    Row {
        spacing:12;
        MediaButton {
            flow: root;
            mediaAction:"previous"
        }
        MediaButton {
            flow: root;
        }
        MediaButton {
            flow: root;
            mediaAction:"next"
        }
        Txt{
            text:root.playbackTime()
        }
    }
    Txt{
        text:root.sp.controlError||"";
        font.pixelSize:14;
        width:740;
        elide:Text.ElideRight;
        color:"#f0a39a"
    }
}
