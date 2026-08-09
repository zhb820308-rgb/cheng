"""Convert three CST-exported spectra to the 61x3 CSV expected by infer.py."""

import argparse
from pathlib import Path

import numpy as np


def load_channel(path: Path) -> tuple[np.ndarray, np.ndarray]:
    """Match the sampling convention used by trainers/train_model.py."""
    data = np.loadtxt(path, skiprows=4, dtype=np.float32)
    if data.ndim != 2 or data.shape[1] < 2:
        raise ValueError(f"Invalid CST spectrum file: {path}")

    sampled = data[::4]
    if sampled.shape[0] != 61:
        raise ValueError(
            f"Expected 61 sampled frequency points in {path}, got {sampled.shape[0]}"
        )
    return sampled[:, 0], sampled[:, 1]


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Convert CST Sxx/Syy/Sxy files to a 61x3 spectrum CSV."
    )
    parser.add_argument("--sxx", required=True, type=Path)
    parser.add_argument("--syy", required=True, type=Path)
    parser.add_argument("--sxy", required=True, type=Path)
    parser.add_argument("--output", required=True, type=Path)
    args = parser.parse_args()

    frequency, sxx = load_channel(args.sxx)
    frequency_yy, syy = load_channel(args.syy)
    frequency_xy, sxy = load_channel(args.sxy)
    if not np.allclose(frequency, frequency_yy) or not np.allclose(frequency, frequency_xy):
        raise ValueError("Sxx, Syy, and Sxy frequency grids do not match")

    spectrum = np.column_stack((sxx, syy, sxy))
    args.output.parent.mkdir(parents=True, exist_ok=True)
    np.savetxt(args.output, spectrum, delimiter=",", header="Rxx,Ryy,Rxy", fmt="%.6f")
    print(f"Saved {spectrum.shape[0]}x{spectrum.shape[1]} spectrum: {args.output}")
    print(f"Frequency range: {frequency[0]:.2f}-{frequency[-1]:.2f} THz")


if __name__ == "__main__":
    main()