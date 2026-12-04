"""Standalone Windows WASAPI loopback onset detector."""
import json
import time
import sys
from collections import deque
from beat_tracker import Tracker
from light_sync import LightSync

def emit(**data):
    print(json.dumps(data), flush=True)

def main():
    import numpy as np
    import pyaudiowpatch as pa
    with pa.PyAudio() as audio:
        device = audio.get_default_wasapi_loopback()
        rate = int(device['defaultSampleRate'])
        channels = int(device['maxInputChannels'])
        size = 512
        fft_size = 4096
        rolling = np.zeros((fft_size, channels))
        band = (np.fft.rfftfreq(fft_size, 1 / rate) >= 45) & (np.fft.rfftfreq(fft_size, 1 / rate) <= 180)
        window = np.hanning(fft_size)[:, None]
        history = deque(maxlen=85)
        tracker = Tracker()
        lighting = LightSync()
        light_report = 0.0
        freqs = np.fft.rfftfreq(fft_size, 1 / rate)
        percussion_band = (freqs >= 1800) & (freqs <= 7000)
        previous = report = 0.0
        bpm = 0
        name = device['name']
        emit(status='Capturing: ' + name, level=0)
        with audio.open(format=pa.paFloat32, channels=channels, rate=rate, input=True, input_device_index=device['index'], frames_per_buffer=size) as stream:
            while True:
                samples = np.frombuffer(stream.read(size, exception_on_overflow=False), dtype=np.float32).reshape(-1, channels)
                rms = float(np.sqrt(np.mean(samples ** 2)))
                rolling = np.roll(rolling, -size, axis=0)
                rolling[-size:] = samples
                spectrum = np.abs(np.fft.rfft(rolling * window, axis=0))
                energy = float(np.mean(spectrum[band]))
                sub = float(np.mean(spectrum[(freqs >= 20) & (freqs < 60)]))
                low = float(np.mean(spectrum[(freqs >= 60) & (freqs <= 150)]))
                glow = lighting.update((0.65 * sub + 0.35 * low) / fft_size, float(np.mean(spectrum[percussion_band])) / fft_size, rms, size / rate)
                now = time.monotonic()
                if now - light_report >= 0.033:
                    emit(glow=glow, drop=lighting.drop)
                    light_report = now
                baseline = float(np.median(history)) if history else energy
                if len(history) > 16 and energy > max(0.02, baseline * 1.45) and (energy > previous * 1.1):
                    tracker.onset(now)
                if tracker.tick(now, -0.045 + (int(sys.argv[1]) / 1000 if len(sys.argv) > 1 else 0)):
                    emit(beat=True, bpm=round(60 / tracker.period))
                bpm = round(60 / tracker.period) if tracker.period else 0
                history.append(energy)
                previous = energy
                if now - report > 0.15:
                    emit(status=(('Tracking: ' if tracker.period else 'Learning rhythm: ') if rms > 0.0001 else 'Silent output: ') + name, level=min(1.0, rms * 5), bpm=bpm)
                    report = now
if __name__ == '__main__':
    try:
        main()
    except Exception as exc:
        emit(status=f'{type(exc).__name__}: {exc}')
        raise SystemExit(1)
