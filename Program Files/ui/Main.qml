import QtQuick
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Layouts
import QtCore
import "components"
import "pages"
ApplicationWindow {
    property alias alarmModel: alarms
    property alias lapModel: laps
    property alias spotifyDialog: connectDialog
    id: flowWindow
    visible: true;
    width: 800;
    height: 480;
    minimumWidth: 800;
    minimumHeight: 480;
    maximumWidth: 800;
    maximumHeight: 480
    title: "FLOW | Display emulator V5.11";
    color: "#101419"
    property int page: 0
    property bool showLyrics: false
    property bool adaptiveColors: false
    property bool beatBorder: false
    property string lightMode: "Ambient"
    property string lightColor: "Album"
    property int lightIntensity: 65
    property int bassSensitivity: 85
    property int dynamicGlow: 75
    property bool bassDrops: true
    property bool reactiveLyrics: true
    property bool syllableKaraoke: false
    property int manualBpm: 0
    property int beatOffset: 0
    property var visualData: spotify.visuals
    property string visualTrack: sp.trackId || ""
    property string visualArt: sp.art || ""
    property var albumPalette: adaptiveColors && visualData.track === visualTrack ? (visualData.palette || []) : []
    function refreshVisuals() { spotify.loadVisuals(visualTrack, visualArt, adaptiveColors || (beatBorder && lightColor === "Album"), false) }
    onVisualTrackChanged: refreshVisuals()
    onVisualArtChanged: refreshVisuals()
    onAdaptiveColorsChanged: refreshVisuals()
    onLightColorChanged: refreshVisuals()
    onBeatBorderChanged: refreshVisuals()
    property bool censorLyrics: false
    property string lyricsMode: "Regular"
    function displayLyric(line) {
        if (!censorLyrics) return line;
        return line.replace(/\b(?:motherfuck(?:er|ers|ing)?|fuck(?:s|ed|er|ers|ing)?|shit(?:s|ty|ting)?|bullshit|bitch(?:es|ing)?|asshole(?:s)?|bastard(?:s)?|damn(?:ed|it)?|cunt(?:s)?|dick(?:s)?|piss(?:ed|ing)?|whore(?:s)?|slut(?:s)?|nigg(?:a|as|er|ers)|faggot(?:s)?)\b/gi,
            function(word) { return Array(word.length + 1).join("#"); });
    }
    function trackTime(sec) {
        sec=Math.max(0,Math.floor(sec||0));
        return Math.floor(sec/60)+":"+("0"+sec%60).slice(-2)
    }
    function playbackTime() {
        return trackTime(sp.live?livePosition/1000:position)+" / "+trackTime(sp.live?sp.duration/1000:180)
    }
    property var sp: spotify.state
    property double livePosition: sp.position || 0
    onSpChanged: livePosition=sp.position || 0
    Timer {
        interval: 33;
        repeat:true;
        running:flowWindow.sp.live && flowWindow.sp.playing;
        onTriggered:flowWindow.livePosition=Math.min(flowWindow.sp.duration,flowWindow.livePosition+33)
    }
    property int activeLyricIndex: {
        if (!sp.live) return Math.floor(position/6);
        var lines=sp.lines || [];
        var i=-1;
        for(var j=0;j<lines.length;j++){ if(lines[j].at<=livePosition)i=j; else break; }
        return i;
    }
    function lyricLine(offset) {
        var lines=sp.lines || [];
        var i=-1;
        for(var j=0;j<lines.length;j++){
            if(lines[j].at<=livePosition)i=j;
            else break
        }
        var k=i+offset;
        return k>=0 && k<lines.length?lines[k].text:""
    }
    property date now: new Date()
    property bool playing: false
    property int position: 0
    property int track: 0
    property var tracks: ["Blue Horizon", "Quiet Orbit", "Morning Light"]
    property var lyrics: ["A quiet sky begins to glow", "Across the water, moving slow", "The morning finds a place to stay", "And carries all the clouds away", "We follow where the light may go", "A little world we call our own"]
    property real temp: 23.5
    property real humidity: 48
    property real lux: 320
    property real gas: 120
    property real brightness: 85
    property bool autoBright: false
    property bool night: false
    property int remaining: 300
    property bool counting: false
    property string notice: ""
    property bool use24: true
    property string theme: "Dark"
    property string sound: "Chime"
    property string alarmData: "[]"
    property string clockStyle: "Large"
    property string accent: "#83b9ff"
    property bool showDate: true
    property bool showRoom: true
    property bool showMusic: true
    property int editing: -1
    property int duration: 300
    property double deadline: 0
    ListModel {
        id: alarms
    }
    Settings {
        category: "V3";
        property alias adaptiveColors: flowWindow.adaptiveColors;
        property alias beatBorder: flowWindow.beatBorder;
        property alias lightMode: flowWindow.lightMode;
        property alias lightColor: flowWindow.lightColor;
        property alias lightIntensity: flowWindow.lightIntensity;
        property alias bassSensitivity: flowWindow.bassSensitivity;
        property alias dynamicGlow: flowWindow.dynamicGlow;
        property alias bassDrops: flowWindow.bassDrops;
        property alias reactiveLyrics: flowWindow.reactiveLyrics;
        property alias syllableKaraoke: flowWindow.syllableKaraoke;
        property alias manualBpm: flowWindow.manualBpm;
        property alias beatOffset: flowWindow.beatOffset;
        property alias lyricsMode: flowWindow.lyricsMode;
        property alias censorLyrics: flowWindow.censorLyrics;
        property alias brightness: flowWindow.brightness;
        property alias autoBright: flowWindow.autoBright;
        property alias night: flowWindow.night;
        property alias use24: flowWindow.use24;
        property alias theme: flowWindow.theme;
        property alias sound: flowWindow.sound;
        property alias alarmData: flowWindow.alarmData;
        property alias clockStyle: flowWindow.clockStyle;
        property alias accent: flowWindow.accent;
        property alias showDate: flowWindow.showDate;
        property alias showRoom: flowWindow.showRoom;
        property alias showMusic: flowWindow.showMusic
    }
    Component.onCompleted: {
        try {
            var a=JSON.parse(alarmData);
            for(var i=0;i<a.length;i++) {
                if(a[i].days===undefined) a[i].days=a[i].daily?127:0;
                alarms.append(a[i])
            }
        }
        catch(e) {
        }
    }
    function saveAlarms() {
        var a=[];
        for(var i=0;i<alarms.count;i++){
            var x=alarms.get(i);
            a.push({
                hour:x.hour,minute:x.minute,label:x.label,activeAlarm:x.activeAlarm,days:x.days,daily:x.days===127,last:x.last
            })
        }
        alarmData=JSON.stringify(a)
    }
    function editAlarm(i) {
        editing=i;
        var a=i<0?{
            hour:7,minute:0,label:"Alarm",days:127
        }
        :alarms.get(i);
        ah.currentIndex=a.hour;
        am.currentIndex=a.minute;
        al.text=a.label;
        editor.days=a.days;
        editor.open()
    }
    function repeatText(mask) {
        if(mask===0)return "Once";
        if(mask===127)return "Daily";
        if(mask===31)return "Weekdays";
        if(mask===96)return "Weekends";
        var names=["Mon","Tue","Wed","Thu","Fri","Sat","Sun"];
        return names.filter(function(n,i){
            return mask & (1<<i)
        }).join(" ")
    }
    function ring(message) {
        notice=message;
        audio.play(sound)
    }
    function startTimer() {
        if(!counting && remaining>0) {
            deadline=Date.now()+remaining*1000;
            counting=true
        }
    }
    function pauseTimer() {
        if(counting) {
            remaining=Math.max(0,Math.ceil((deadline-Date.now())/1000));
            counting=false
        }
    }
    function stopTimer() {
        counting=false;
        deadline=0;
        remaining=duration;
        if(notice==="Timer finished") {
            audio.stop();
            notice=""
        }
    }
    function adjustTimer(delta) {
        var current=counting?Math.max(0,Math.ceil((deadline-Date.now())/1000)):remaining;
        var next=Math.max(0,Math.min(359999,current+delta));
        remaining=next;
        if(counting){
            deadline=Date.now()+next*1000;
            if(next===0){
                counting=false;
                ring("Timer finished")
            }
        }
        else {
            duration=next
        }
    }
    function timeText(d) {
        return Qt.formatTime(d,use24?"HH:mm":"h:mm AP")
    }
    function alarmText(h,m) {
        var d=new Date();
        d.setHours(h,m,0,0);
        return timeText(d)
    }
    function clockText(seconds) {
        return ("0"+Math.floor(seconds/3600)).slice(-2)+":"+("0"+Math.floor(seconds/60)%60).slice(-2)+":"+("0"+seconds%60).slice(-2)
    }
    property bool stopwatchRunning: false
    property double stopwatchBase: 0
    property double stopwatchStarted: 0
    property double stopwatchElapsed: 0
    property double lastLap: 0
    ListModel {
        id: laps
    }
    function stopwatchValue() {
        return stopwatchBase + (stopwatchRunning ? audio.monotonicMs()-stopwatchStarted : 0)
    }
    function toggleStopwatch() {
        if(stopwatchRunning) {
            stopwatchBase=stopwatchValue();
            stopwatchRunning=false;
            stopwatchElapsed=stopwatchBase
        }
        else {
            stopwatchStarted=audio.monotonicMs();
            stopwatchRunning=true
        }
    }
    function resetStopwatch() {
        stopwatchRunning=false;
        stopwatchBase=0;
        stopwatchElapsed=0;
        lastLap=0;
        laps.clear()
    }
    function addLap() {
        if(!stopwatchRunning)return;
        var t=stopwatchValue();
        laps.insert(0,{
            number:laps.count+1,split:t-lastLap,total:t
        });
        lastLap=t
    }
    function stopwatchText(ms) {
        var cs=Math.floor(Math.max(0,ms)/10);
        var sec=Math.floor(cs/100);
        return String(Math.floor(sec/3600)).padStart(2,"0")+":"+String(Math.floor(sec/60)%60).padStart(2,"0")+":"+String(sec%60).padStart(2,"0")+"."+String(cs%100).padStart(2,"0")
    }
    Timer {
        interval: 33;
        repeat:true;
        running:flowWindow.stopwatchRunning && flowWindow.page===8;
        onTriggered:flowWindow.stopwatchElapsed=flowWindow.stopwatchValue()
    }
    onPageChanged: {
        if(page===8) stopwatchElapsed=stopwatchValue();
        if(page!==1) showLyrics=false
    }
    function changePage(n) {
        var order=[0,1,2,8,3,4,5];
        var i=order.indexOf(page);
        page=order[(i+(n>page?1:-1)+7)%7]
    }
    function nextTrack(d) {
        track=(track+d+tracks.length)%tracks.length;
        position=0
    }
    Timer {
        interval: 1000;
        running: true;
        repeat: true;
        onTriggered: {
            flowWindow.now=new Date();
            if(flowWindow.playing) {
                flowWindow.position++;
                if(flowWindow.position>=180) flowWindow.nextTrack(1)
            }
            if(flowWindow.counting) {
                flowWindow.remaining=Math.max(0,Math.ceil((flowWindow.deadline-Date.now())/1000));
                if(flowWindow.remaining===0) {
                    flowWindow.counting=false;
                    flowWindow.ring("Timer finished")
                }
            }
            var key=Qt.formatDateTime(flowWindow.now,"yyyy-MM-dd HH:mm");
            for(var i=0;i<alarms.count;i++){
                var a=alarms.get(i);
                if(a.activeAlarm && flowWindow.now.getHours()===a.hour && flowWindow.now.getMinutes()===a.minute && a.last!==key && (a.days===0 || (a.days & (1 << ((flowWindow.now.getDay()+6)%7))))){
                    alarms.setProperty(i,"last",key);
                    if(a.days===0)alarms.setProperty(i,"activeAlarm",false);
                    flowWindow.saveAlarms();
                    flowWindow.ring(a.label)
                }
            }
        }
    }
    Dialog {
        id:connectDialog;
        parent:stage;
        anchors.centerIn:parent;
        width:540;
        modal:true;
        title:"Connect Spotify";
        standardButtons:Dialog.Ok|Dialog.Cancel
        contentItem:Column{
            spacing:10;
            Text{
                text:"Enter your Spotify developer application client ID.";
                wrapMode:Text.WordWrap;
                width:500
            }
            TextField{
                id:clientId;
                width:500;
                placeholderText:"Client ID"
            }
            Text{
                text:"Browser sign-in uses http://127.0.0.1:8888/callback";
                wrapMode:Text.WordWrap;
                width:500
            }
        }
        onAccepted:spotify.connectAccount(clientId.text)
    }
    Dialog {
        id:editor;
        parent:stage;
        anchors.centerIn:parent;
        width:560;
        height:440;
        modal:true;
        padding:16
        property int days:127
        background:Rectangle {
            radius:18;
            color:flowWindow.theme==="Ocean"?"#163344":"#1b252d";
            border.color:"#526570"
        }
        header: Txt {
            text:flowWindow.editing<0?"Add alarm":"Edit alarm";
            font.pixelSize:24;
            leftPadding:16;
            topPadding:12;
            bottomPadding:4
        }
        contentItem: Column {
            spacing:8
            Row {
                anchors.horizontalCenter:parent.horizontalCenter;
                spacing:24
                Column {
                    Txt{
                        text:"Hour";
                        color:flowWindow.accent;
                        anchors.horizontalCenter:parent.horizontalCenter
                    }
                    Wheel{
                        id:ah;
                        model:24;
                        height:114
                    }
                }
                Column {
                    Txt{
                        text:"Minute";
                        color:flowWindow.accent;
                        anchors.horizontalCenter:parent.horizontalCenter
                    }
                    Wheel{
                        id:am;
                        model:60;
                        height:114
                    }
                }
            }
            TextField {
                id:al;
                width:parent.width;
                height:40;
                placeholderText:"Alarm name";
                color:"#edf4fa";
                placeholderTextColor:"#a4b5c5";
                font.pixelSize:18;
                background:Rectangle{
                    radius:8;
                    color:"#101419";
                    border.color:"#526570"
                }
            }
            Txt {
                text:"Repeat · "+flowWindow.repeatText(editor.days);
                font.pixelSize:16
            }
            Row {
                spacing:5;
                Repeater {
                    model:["Mon","Tue","Wed","Thu","Fri","Sat","Sun"];
                    Tap {
                        required property int index;
                        required property string modelData;
                        width:70;
                        height:40;
                        text:modelData;
                        background:Rectangle{
                            radius:8;
                            color:(editor.days & (1<<index))?"#365b50":"#101419";
                            border.color:(editor.days & (1<<index))?flowWindow.accent:"#526570"
                        }
                        onClicked:editor.days=editor.days ^ (1<<index)
                    }
                }
            }
            Row {
                spacing:6;
                Repeater {
                    model:["Once","Weekdays","Weekends","Daily"];
                    Tap {
                        required property int index;
                        required property string modelData;
                        width:126;
                        height:36;
                        text:modelData;
                        onClicked:editor.days=[0,31,96,127][index]
                    }
                }
            }
        }
        footer: Row {
            height:54;
            spacing:12;
            layoutDirection:Qt.RightToLeft;
            rightPadding:16;
            Tap{
                text:"Save";
                onClicked:editor.accept()
            }
            Tap{
                text:"Cancel";
                onClicked:editor.reject()
            }
        }
        onAccepted:{
            var a={
                hour:ah.currentIndex,minute:am.currentIndex,label:al.text||"Alarm",activeAlarm:flowWindow.editing<0?true:alarms.get(flowWindow.editing).activeAlarm,days:days,daily:days===127,last:""
            };
            if(flowWindow.editing<0)alarms.append(a);
            else alarms.set(flowWindow.editing,a);
            flowWindow.saveAlarms()
        }
    }
    Item {
        id: stage;
        width:800;
        height:480;
        anchors.centerIn: parent;
        scale: Math.min(flowWindow.width/800,flowWindow.height/480)
        Rectangle {
            anchors.fill: parent
            gradient: Gradient {
                orientation: Gradient.Horizontal
                GradientStop { position: 0; color: flowWindow.albumPalette.length === 4 && !flowWindow.night ? flowWindow.albumPalette[0] : (flowWindow.night ? "#080b10" : "#14243b"); Behavior on color { ColorAnimation { duration: 900 } } }
                GradientStop { position: 0.55; color: flowWindow.albumPalette.length === 4 && !flowWindow.night ? flowWindow.albumPalette[1] : (flowWindow.night ? "#10151e" : "#293c50"); Behavior on color { ColorAnimation { duration: 900 } } }
                GradientStop { position: 1; color: flowWindow.albumPalette.length === 4 && !flowWindow.night ? flowWindow.albumPalette[2] : (flowWindow.night ? "#14131d" : flowWindow.theme === "Ocean" ? "#164354" : "#302b46"); Behavior on color { ColorAnimation { duration: 900 } } }
            }
        }
        Image {
            anchors.fill: parent
            source: "../assets/frost.png"
            opacity: flowWindow.night ? 0.08 : 0.65
        }
        Txt {
            x: 32
            y: 13
            text: "flow."
            font.pixelSize: 22
            font.weight: Font.DemiBold
        }
        Txt {
            anchors.right: parent.right
            anchors.rightMargin: 32
            y: 17
            text: flowWindow.page === 0 ? "Emulator  ·  " + Math.round(flowWindow.temp) + "°C" : flowWindow.timeText(flowWindow.now)
            font.pixelSize: 14
            color: "#c5cfdf"
        }
        Item {
            x:24;
            y:54;
            width:752;
            height:354
            DragHandler {
                target:null;
                enabled:flowWindow.page===0 || flowWindow.page===4;
                xAxis.enabled:true;
                yAxis.enabled:false;
                onActiveChanged: if(!active && Math.abs(translation.x)>100) flowWindow.changePage(flowWindow.page+(translation.x<0?1:-1))
            }
            HomePage {
                root: flowWindow
            }
            MusicPage {
                root: flowWindow
            }
            LyricsPage {
                root: flowWindow
            }
            TimerPage {
                root: flowWindow
            }
            StopwatchPage {
                root: flowWindow
            }
            AlarmsPage {
                root: flowWindow
            }
            SensorsPage {
                root: flowWindow
            }
            SoundPage { root: flowWindow }
            SettingsPage {
                root: flowWindow
            }
            CustomizeHomePage {
                root: flowWindow
            }
            EmulatorToolsPage {
                root: flowWindow
            }
        }
        Tile {
            flow: flowWindow
            x: 32
            y: 414
            width: 736
            height: 58
            Row {
                anchors.centerIn: parent
                spacing: 4
                Repeater {
                    model: ["Home", "Music", "Timer", "Watch", "Alarms", "Sensors", "Settings"]
                    Button {
                        id: navButton
                        required property string modelData
                        required property int index
                        property int targetPage: [0,1,2,8,3,4,5][index]
                        property bool selected: flowWindow.page === targetPage || (targetPage === 1 && flowWindow.page === 10) || (targetPage === 5 && flowWindow.page >= 6 && flowWindow.page <= 7 || targetPage === 5 && flowWindow.page === 9)
                        width: 98
                        height: 50
                        text: modelData
                        onClicked: { flowWindow.page = targetPage; flowWindow.showLyrics = false }
                        contentItem: Column {
                            spacing: 2
                            NavigationIcon {
                                anchors.horizontalCenter: parent.horizontalCenter
                                kind: navButton.index
                                ink: navButton.selected ? flowWindow.accent : "#c5cfdf"
                            }
                            Text {
                                anchors.horizontalCenter: parent.horizontalCenter
                                text: navButton.text
                                color: "#edf4fa"
                                font.pixelSize: 12
                            }
                        }
                        background: Rectangle {
                            radius: 17
                            color: navButton.selected || navButton.down ? "#26ffffff" : "transparent"
                        }
                    }
                }
            }
        }
        BeatBorder { root: flowWindow; anchors.fill: parent; z: 9 }
        Rectangle {
            anchors.fill:parent;
            enabled:false;
            color:"black";
            opacity:1-(flowWindow.autoBright?Math.max(20,Math.min(100,flowWindow.lux/5)):flowWindow.brightness)/100;
            z:10
        }
        Rectangle {
            anchors.centerIn:parent;
            width:340;
            height:160;
            radius:18;
            color:"#293a43";
            visible:flowWindow.notice!=="";
            z:20;
            MouseArea{
                anchors.fill:parent
            }
            Column{
                anchors.centerIn:parent;
                spacing:20;
                Txt{
                    text:flowWindow.notice;
                    font.pixelSize:32
                }
                Tap{
                    text:"Dismiss";
                    onClicked:{
                        flowWindow.notice="";
                        audio.stop()
                    }
                }
            }
        }
    }
}
