"""Lightweight onset-driven phase tracker, independent of audio hardware."""
from collections import deque
from statistics import median

class Tracker:

    def __init__(self):
        self.onsets = deque(maxlen=12)
        self.period = None
        self.next = None
        self.last = -100.0
        self.last_pulse = -100.0

    def onset(self, t):
        if t - self.last < 0.19:
            return
        self.last = t
        self.onsets.append(t)
        if self.period is None:
            gaps = [b - a for a, b in zip(self.onsets, list(self.onsets)[1:]) if 0.3 <= b - a <= 1.0]
            if len(gaps) >= 3:
                p = median(gaps)
                if sum((abs(g - p) < 0.09 for g in gaps)) >= 3:
                    self.period = p
                    self.next = t + p
            return
        phase = self.next + round((t - self.next) / self.period) * self.period
        error = t - phase
        if abs(error) < self.period * 0.23:
            self.next += 0.22 * error
            self.period = max(0.3, min(1.0, self.period + 0.035 * error))

    def tick(self, t, offset=0.0):
        if self.period is None:
            return False
        if t - self.last > max(2.0, self.period * 4):
            self.__init__()
            return False
        if t >= self.next + offset:
            while self.next + offset <= t:
                self.next += self.period
            if t - self.last_pulse >= self.period * 0.65:
                self.last_pulse = t
                return True
        return False
