# Telematics Filtering Demo

A live Jupyter/RISE presentation demonstrating techniques for filtering noise from telematics time-series data.
Created for the Proemion Summit 2026

## Signals

| Signal | Type | Domain |
| --- | --- | --- |
| Odometer | Monotonic counter | km |
| Time Driven | Monotonic counter | seconds |
| Vehicle Speed | Continuous | 0 – 300 km/h |
| Engine RPM | Continuous / periodic | 0 – 8 000 RPM |

## Filtering Techniques Covered

1. **Monotonicity filtering** — rejects backward jumps and physically implausible rate-of-change
2. **Domain filtering** — rejects values outside valid physical bounds
3. **Sentinel / error-code filtering** — removes known discrete bad values (e.g. `-1`, `65535`)
4. **Fourier transform filtering** — low-pass filter via FFT to suppress high-frequency noise
5. **Neural network classification** — MLP trained live to classify signal vs. noise windows

## Setup

```bash
direnv allow   
```

or

```bash
pip install -r requirements.txt
```

## Running the Demo

```bash
jupyter notebook demo.ipynb
```

Then press **Alt+R** (or click the bar-chart icon in the toolbar) to launch the RISE slideshow.  
Navigate with **Space** / **Shift+Space**.
