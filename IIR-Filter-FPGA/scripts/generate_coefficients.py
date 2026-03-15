import numpy as np
from scipy import signal

fs = 48000
fc = 1000

w = fc / (fs/2)

b, a = signal.butter(2, w)

scale = 2**14

print("Fixed Point Coefficients (Q2.14 format)\n")

print("b0 =", int(b[0]*scale))
print("b1 =", int(b[1]*scale))
print("b2 =", int(b[2]*scale))

print("a1 =", int(a[1]*scale))
print("a2 =", int(a[2]*scale))