"""Bass-weighted envelope with fast attack and slow loudness reference."""
import math

class LightSync:

    def __init__(self):
        self.ref = 0.001
        self.value = 0.0
        self.drop = 0.0

    def update(self, bass, percussion, rms, dt):
        bass = max(0.0, bass)
        ratio = bass / max(0.00035, self.ref)
        target = min(1.0, max(0.0, (ratio - 0.65) / 2.2)) * min(1.0, bass / 0.0015)
        if rms < 0.00015:
            target = 0.0
        self.drop = max(self.drop * math.exp(-dt / 0.24), max(0.0, min(1.0, (ratio - 2.4) / 2))) if rms >= 0.00015 else 0.0
        tau = 1.8 if bass > self.ref else 7.0
        self.ref += (bass - self.ref) * (1 - math.exp(-dt / tau))
        tau = 0.018 if target > self.value else 0.13
        self.value += (target - self.value) * (1 - math.exp(-dt / tau))
        return self.value
