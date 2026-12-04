"""Extract a small, dark album palette without adding image dependencies."""
from PySide6.QtGui import QImage, QColor
import requests

def album_palette(url):
    response = requests.get(url, timeout=5)
    response.raise_for_status()
    image = QImage.fromData(response.content).scaled(32, 32)
    if image.isNull():
        return []
    buckets = {}
    for y in range(image.height()):
        for x in range(image.width()):
            color = image.pixelColor(x, y)
            hue, sat, val, _ = color.getHsvF()
            if hue < 0 or sat < 0.15 or val < 0.12:
                continue
            bucket = int(hue * 12) % 12
            buckets[bucket] = buckets.get(bucket, 0) + sat * val
    if not buckets:
        return ['#24272d', '#383b42', '#292b31', '#c4c8d0']
    ranked = sorted(buckets, key=buckets.get, reverse=True)
    h = (ranked[0] + 0.5) / 12
    h2 = (ranked[1] + 0.5) / 12 if len(ranked) > 1 else (h + 0.08) % 1
    return [QColor.fromHsvF(h, 0.55, 0.22).name(), QColor.fromHsvF(h, 0.48, 0.34).name(), QColor.fromHsvF(h2, 0.55, 0.25).name(), QColor.fromHsvF(h, 0.45, 0.95).name()]
