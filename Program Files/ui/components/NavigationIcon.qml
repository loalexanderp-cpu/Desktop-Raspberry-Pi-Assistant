import QtQuick

// Resolution-independent, monochrome navigation symbols.
Canvas {
    id: glyph
    property int kind: 0
    property color ink: "white"
    width: 24
    height: 24
    onKindChanged: requestPaint()
    onInkChanged: requestPaint()
    onAvailableChanged: if (available) requestPaint()
    onPaint: {
        var c = getContext("2d")
        c.clearRect(0, 0, width, height)
        c.strokeStyle = ink
        c.lineWidth = 1.7
        c.lineCap = "round"
        c.lineJoin = "round"
        function line(points) {
            c.beginPath()
            c.moveTo(points[0], points[1])
            for (var i = 2; i < points.length; i += 2) c.lineTo(points[i], points[i+1])
            c.stroke()
        }
        function circle(x,y,r) {
            c.beginPath()
            c.arc(x,y,r,0,2*Math.PI)
            c.stroke()
        }
        switch (kind) {
        case 0: // Home
            line([2,11,12,3,22,11])
            line([5,9,5,21,10,21,10,14,14,14,14,21,19,21,19,9])
            break
        case 1: // Music notes
            line([9,17,9,5,20,2,20,14])
            line([9,9,20,6])
            circle(6,17,3)
            circle(17,14,3)
            break
        case 2: // Countdown hourglass
            line([5,3,19,3])
            line([5,21,19,21])
            c.beginPath()
            c.moveTo(7,3)
            c.bezierCurveTo(7,9,10,10,12,12)
            c.bezierCurveTo(14,14,17,15,17,21)
            c.moveTo(17,3)
            c.bezierCurveTo(17,9,14,10,12,12)
            c.bezierCurveTo(10,14,7,15,7,21)
            c.stroke()
            break
        case 3: // Stopwatch
            circle(12,14,8)
            line([12,6,12,2])
            line([9,2,15,2])
            line([18,7,20,5])
            line([12,9,12,14,16,12])
            break
        case 4: // Alarm clock
            circle(12,12,8)
            line([12,7,12,12,16,14])
            line([3,5,7,2])
            line([17,2,21,5])
            line([7,19,5,22])
            line([17,19,19,22])
            break
        case 5: // Room temperature and humidity
            c.beginPath()
            c.moveTo(5,14)
            c.lineTo(5,5)
            c.arc(8,5,3,Math.PI,0)
            c.lineTo(11,14)
            c.arc(8,18,5,-0.9273,4.0689)
            c.closePath()
            c.stroke()
            line([8,8,8,18])
            c.beginPath()
            c.moveTo(18,5)
            c.bezierCurveTo(16,9,14,11,14,14)
            c.bezierCurveTo(14,19,22,19,22,14)
            c.bezierCurveTo(22,11,20,9,18,5)
            c.closePath()
            c.stroke()
            break
        case 6: // Settings gear
            c.beginPath();
            for (var j=0; j<32; j++) {
                var a=(j/32)*2*Math.PI-Math.PI/2
                var r=(j%4===1||j%4===2)?10:7.8
                var x=12+r*Math.cos(a), y=12+r*Math.sin(a);
                if(j===0)c.moveTo(x,y)
                else c.lineTo(x,y)
            }
            c.closePath()
            c.stroke()
            circle(12,12,3.4)
            break
        }
    }
}
