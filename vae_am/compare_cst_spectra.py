"""Compare CST-exported Sxx/Syy/Sxy magnitude data against a VAE target spectrum."""

import argparse
import csv
import json
import re
from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np


CHANNELS = ("Rxx", "Ryy", "Rxy")


def load_cst_channel(path: Path) -> tuple[np.ndarray, np.ndarray, bool]:
    """Load legacy CST magnitude exports or CSV complex S-parameter exports."""
    text = path.read_text(encoding="utf-8", errors="replace")
    header = text.splitlines()[:3]
    is_db = any(re.search(r"magnitude\s*/\s*db", line, re.IGNORECASE) for line in header)
    is_complex_csv = any("frequency_thz,real,imaginary" in line.lower() for line in header)
    data = np.loadtxt(path, comments="#", delimiter="," if is_complex_csv else None, dtype=np.float64)
    if data.ndim != 2 or data.shape[1] < 2:
        raise ValueError(f"CST file must contain frequency and value columns: {path}")

    frequency = data[:, 0]
    if is_complex_csv:
        if data.shape[1] < 3:
            raise ValueError(f"Complex CST CSV must contain frequency, real, and imaginary columns: {path}")
        value = np.hypot(data[:, 1], data[:, 2])
    else:
        value = data[:, 1]
    if is_db:
        value = np.power(10.0, value / 20.0)
    return frequency, value, is_db


def load_target(path: Path) -> np.ndarray:
    target = np.loadtxt(path, delimiter=",", comments="#", dtype=np.float64)
    if target.shape != (61, 3):
        raise ValueError(f"Target must have shape (61, 3), got {target.shape}: {path}")
    return target


def sample_or_validate(frequency: np.ndarray, values: np.ndarray) -> tuple[np.ndarray, np.ndarray]:
    """Accept native 61-point data or match the training convention for 241 points."""
    if frequency.size == 241:
        frequency, values = frequency[::4], values[::4]
    if frequency.size != 61:
        raise ValueError(f"Expected 61 or 241 CST samples, got {frequency.size}")
    expected = np.linspace(40.0, 100.0, 61)
    if not np.allclose(frequency, expected, atol=1e-5):
        raise ValueError(
            f"CST frequency grid must be 40-100 THz at 1 THz intervals; got "
            f"{frequency[0]:.6g}-{frequency[-1]:.6g} THz"
        )
    return frequency, values


def main() -> None:
    parser = argparse.ArgumentParser(description="Compare CST spectra with a 61x3 target spectrum.")
    parser.add_argument("--sxx", required=True, type=Path, help="CST Sxx export")
    parser.add_argument("--syy", required=True, type=Path, help="CST Syy export")
    parser.add_argument("--sxy", required=True, type=Path, help="CST Sxy export")
    parser.add_argument("--target", required=True, type=Path, help="Target 61x3 CSV")
    parser.add_argument("--output", required=True, type=Path, help="Output directory")
    args = parser.parse_args()

    target = load_target(args.target)
    loaded = [load_cst_channel(path) for path in (args.sxx, args.syy, args.sxy)]
    frequency, first_values, _ = loaded[0]
    frequency, first_values = sample_or_validate(frequency, first_values)
    simulated = [first_values]
    input_units = ["dB" if loaded[0][2] else "linear"]

    for channel_frequency, channel_values, is_db in loaded[1:]:
        channel_frequency, channel_values = sample_or_validate(channel_frequency, channel_values)
        if not np.allclose(frequency, channel_frequency, atol=1e-5):
            raise ValueError("CST channel frequency grids do not match")
        simulated.append(channel_values)
        input_units.append("dB" if is_db else "linear")

    simulated = np.column_stack(simulated)
    error = simulated - target
    abs_error = np.abs(error)
    mae_by_channel = abs_error.mean(axis=0)
    rmse_by_channel = np.sqrt(np.mean(error**2, axis=0))
    metrics = {
        "source": "CST full-wave simulation",
        "target": str(args.target.resolve()),
        "frequency_thz": {"start": float(frequency[0]), "stop": float(frequency[-1]), "points": int(frequency.size)},
        "input_units": dict(zip(CHANNELS, input_units)),
        "mae": {**dict(zip(CHANNELS, map(float, mae_by_channel))), "overall": float(abs_error.mean())},
        "rmse": {**dict(zip(CHANNELS, map(float, rmse_by_channel))), "overall": float(np.sqrt(np.mean(error**2)))},
        "max_absolute_error": {
            channel: float(abs_error[:, index].max()) for index, channel in enumerate(CHANNELS)
        },
    }

    args.output.mkdir(parents=True, exist_ok=True)
    np.savetxt(
        args.output / "cst_spectrum_linear.csv", simulated, delimiter=",", header="Rxx,Ryy,Rxy", fmt="%.6f"
    )
    with (args.output / "cst_vs_target.csv").open("w", newline="", encoding="ascii") as handle:
        writer = csv.writer(handle)
        writer.writerow(["frequency_thz", "target_Rxx", "target_Ryy", "target_Rxy", "cst_Rxx", "cst_Ryy", "cst_Rxy", "error_Rxx", "error_Ryy", "error_Rxy"])
        for index in range(frequency.size):
            writer.writerow([f"{frequency[index]:.6f}", *[f"{value:.6f}" for value in target[index]], *[f"{value:.6f}" for value in simulated[index]], *[f"{value:.6f}" for value in error[index]]])
    (args.output / "metrics.json").write_text(json.dumps(metrics, indent=2) + "\n", encoding="ascii")

    colors = ("#d62728", "#1f77b4", "#228b22")
    fig, axes = plt.subplots(3, 1, figsize=(10, 9), sharex=True)
    for index, (channel, color) in enumerate(zip(CHANNELS, colors)):
        axes[index].plot(frequency, target[:, index], color=color, linewidth=2, label=f"Target {channel}")
        axes[index].plot(frequency, simulated[:, index], color=color, linewidth=2, linestyle="--", label=f"CST {channel}")
        axes[index].set_ylabel("Magnitude")
        axes[index].set_ylim(-0.05, 1.05)
        axes[index].grid(alpha=0.3)
        axes[index].legend(loc="best")
        axes[index].set_title(f"{channel}: MAE={mae_by_channel[index]:.4f}, RMSE={rmse_by_channel[index]:.4f}")
    axes[-1].set_xlabel("Frequency (THz)")
    fig.suptitle(f"CST Full-Wave Simulation vs Target (overall MAE={metrics['mae']['overall']:.4f})")
    fig.tight_layout()
    fig.savefig(args.output / "cst_vs_target.png", dpi=180)
    plt.close(fig)

    print(f"Saved comparison results to: {args.output}")
    print("CST values were converted from dB magnitude to linear magnitude where required.")
    print(f"Overall MAE:  {metrics['mae']['overall']:.6f}")
    print(f"Overall RMSE: {metrics['rmse']['overall']:.6f}")
    for index, channel in enumerate(CHANNELS):
        print(f"{channel}: MAE={mae_by_channel[index]:.6f}, RMSE={rmse_by_channel[index]:.6f}")


if __name__ == "__main__":
    main()