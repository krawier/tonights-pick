#!/usr/bin/env python3
"""Generate spin.wav: wheel ticks that slow down (same easing as the wheel animation) and a 'ding' at the end."""
import math
import random
import struct
import wave
from pathlib import Path

OUT = Path(__file__).resolve().parent.parent / "TonightsPick" / "Resources" / "spin.wav"
RATE = 44100
DURATION = 4.0          # must match the animation duration in SpinView
TOTAL_ANGLE = 5 * 360   # about how far the wheel turns
SLICE = 360 / 8         # one tick per slice passing the pointer

samples = [0.0] * int(RATE * (DURATION + 0.8))


def add(start, sound):
    i = int(start * RATE)
    for j, value in enumerate(sound):
        if i + j < len(samples):
            samples[i + j] += value


tick = [random.uniform(-1, 1) * math.exp(-j / (RATE * 0.003)) * 0.5 for j in range(int(RATE * 0.02))]
ding = [(math.sin(2 * math.pi * 880 * j / RATE) + 0.5 * math.sin(2 * math.pi * 1320 * j / RATE))
        * math.exp(-j / (RATE * 0.25)) * 0.4 for j in range(int(RATE * 0.8))]

# ease-out cubic: angle(t) = A * (1 - (1 - t/T)^3)  ->  time when the wheel reaches a given angle
angle = SLICE
while angle < TOTAL_ANGLE:
    add(DURATION * (1 - (1 - angle / TOTAL_ANGLE) ** (1 / 3)), tick)
    angle += SLICE
add(DURATION, ding)

with wave.open(str(OUT), "wb") as file:
    file.setnchannels(1)
    file.setsampwidth(2)
    file.setframerate(RATE)
    file.writeframes(b"".join(struct.pack("<h", int(max(-1, min(1, s)) * 32767)) for s in samples))
print(f"saved {OUT}")