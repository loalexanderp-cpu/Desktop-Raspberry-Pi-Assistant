"""Generate original alarm sound assets, without samples or external music."""
import math
import wave
from array import array
from pathlib import Path
RATE = 24000
OUT = Path(__file__).resolve().parents[1] / 'assets' / 'sounds'
MOTIFS = {'Chime': [(0, 72, 1.5, 0.8), (0.42, 76, 1.4, 0.65), (0.84, 79, 1.6, 0.65), (1.4, 84, 1.8, 0.5)], 'Soft': [(0, 60, 2, 0.65), (0, 67, 2, 0.35), (0.75, 64, 2, 0.55), (1.5, 71, 2, 0.5), (2.2, 72, 1.7, 0.6)], 'Pulse': [(i * 0.42, n, 0.65, 0.75) for i, n in enumerate([69, 76, 69, 76, 72, 79, 72, 79])], 'Aurora': [(i * 0.48, n, 2, 0.55) for i, n in enumerate([60, 67, 74, 76, 79, 74, 81])], 'Daybreak': [(i * 0.34, n, 1.3, 0.7) for i, n in enumerate([62, 66, 69, 73, 71, 74, 78, 81])], 'Rainlight': [(i * 0.39, n, 1.8, 0.6) for i, n in enumerate([81, 76, 79, 72, 76, 69, 74, 72])], 'Orbit': [(i * 0.3, n, 0.85, 0.7) for i, n in enumerate([57, 64, 69, 64, 59, 66, 71, 66, 62, 69, 74])]}
for name, notes in MOTIFS.items():
    samples = [0.0] * int(RATE * (max((s + d for s, n, d, g in notes)) + 0.25))
    for start, pitch, duration, gain in notes:
        freq = 440 * 2 ** ((pitch - 69) / 12)
        offset = int(start * RATE)
        for i in range(int(duration * RATE)):
            t = i / RATE
            env = min(1, t / 0.035) * math.exp(-2.8 * t / duration) * min(1, (duration - t) / 0.16)
            phase = 2 * math.pi * freq * t
            tone = math.sin(phase) + 0.24 * math.sin(2 * phase) * math.exp(-3 * t) + 0.09 * math.sin(3.01 * phase) * math.exp(-5 * t)
            samples[offset + i] += gain * env * tone
    peak = max((abs(v) for v in samples))
    pcm = array('h', (int(v / peak * 23000) for v in samples))
    with wave.open(str(OUT / (name + '.wav')), 'wb') as wav:
        wav.setparams((1, 2, RATE, 0, 'NONE', 'not compressed'))
        wav.writeframes(pcm.tobytes())
