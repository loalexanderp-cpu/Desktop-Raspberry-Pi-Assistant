import QtQuick
import QtQuick.Controls

ComboBox {
    id: control
    font.pixelSize: 17
    leftPadding: 14
    rightPadding: 34
    opacity: enabled ? 1 : 0.5
    contentItem: Text {
        text: control.displayText
        font: control.font
        color: "#edf4fa"
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
    }
    indicator: Canvas {
        x: control.width - 25
        y: (control.height - height) / 2
        width: 14
        height: 10
        onPaint: {
            var ctx = getContext("2d")
            ctx.clearRect(0, 0, width, height)
            ctx.strokeStyle = "#dce9f5"
            ctx.lineWidth = 2
            ctx.beginPath()
            ctx.moveTo(2, 2)
            ctx.lineTo(7, 7)
            ctx.lineTo(12, 2)
            ctx.stroke()
        }
    }
    background: Rectangle {
        radius: 16
        border.color: "#55ffffff"
        gradient: Gradient {
            GradientStop { position: 0; color: "#42ffffff" }
            GradientStop { position: 1; color: "#18ffffff" }
        }
    }
    delegate: ItemDelegate {
        width: control.width - 12
        height: 44
        highlighted: control.highlightedIndex === index
        contentItem: Text {
            text: control.textAt(index)
            color: "#edf4fa"
            font: control.font
            elide: Text.ElideRight
            verticalAlignment: Text.AlignVCenter
        }
        background: Rectangle {
            radius: 10
            color: highlighted ? "#44658a" : "transparent"
        }
    }
    popup: Popup {
        y: control.height + 4
        width: control.width
        padding: 6
        implicitHeight: Math.min(contentItem.implicitHeight + 12, 220)
        contentItem: ListView {
            clip: true
            implicitHeight: contentHeight
            model: control.popup.visible ? control.delegateModel : null
            currentIndex: control.highlightedIndex
            ScrollIndicator.vertical: ScrollIndicator {}
        }
        background: Rectangle {
            radius: 16
            color: "#f02b3d52"
            border.color: "#66ffffff"
        }
    }
}
