{ pkgs, ... }:

pkgs.writers.writePython3Bin "auto-clicker" {
  libraries = [ pkgs.python3Packages.python-uinput ];
  flakeIgnore = ["E265" "E225" "E501"];
}
''
import os
import time
import uinput
import random

MIN_CPS = 17
MAX_CPS = 20

keys = [uinput.BTN_LEFT]
with open("/tmp/auto-clicker.pid", "w") as f:
    f.write(str(os.getpid()))

print(f"Starting auto-clicker with random CPS between {MIN_CPS} and {MAX_CPS}")
print(f"PID: {os.getpid()} (saved to /tmp/auto-clicker.pid)")

device = uinput.Device(keys)
time.sleep(0.2)

try:
    while True:
        cps = random.uniform(MIN_CPS, MAX_CPS)
        delay = 1.0 / cps
        device.emit(uinput.BTN_LEFT, 1)
        device.emit(uinput.BTN_LEFT, 0)
        time.sleep(delay)
except KeyboardInterrupt:
    print("Auto-clicker stopped")
''
