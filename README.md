# Stellar Motion & Spectra Analysis using MATLAB

## Project Overview
This project processes spectroscopic data from 7 different stars to calculate their radial velocities relative to Earth. By identifying the minimum intensity point (the H-alpha line) and comparing it to its rest wavelength (656.28 nm), the script calculates the astronomical redshift ($z$) and categorizes whether a star is moving toward or away from us.

## Key Features
- **Vectorized Data Processing:** Evaluates matrix spectral data across multiple celestial bodies simultaneously.
- **Conditional Visualization:** Dynamically plots stellar profiles based on motion direction (dashed lines for blue-shifted/stationary stars, bold solid lines for red-shifted stars moving away).
- **Automated Filtering:** Isolates specific stars moving away based on logical indexing arrays.

## How to Run
1. Download the `stellar_motion.m` script and your `starData.mat` workspace file.
2. Open MATLAB and ensure both files are in your current working directory.
3. Run the script to view the generated figure and command window outputs.
