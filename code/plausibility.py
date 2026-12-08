"""Plausibility rule of the example prototype (synthetic project)."""

from statistics import mean, stdev


def is_plausible(value: float, window: list[float], k: float = 3.0) -> bool:
    """Return False if the value deviates more than k standard deviations."""
    if len(window) < 2:
        return True  # not enough history for a statistical decision
    s = stdev(window)
    if s == 0:
        return value == window[-1]
    z = (value - mean(window)) / s
    return abs(z) <= k
