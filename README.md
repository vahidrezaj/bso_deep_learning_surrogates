# Deep Learning-Based Surrogate Models for Barents Sea Opening (BSO) Flow

This repository contains MATLAB scripts, trained models, and data used in the study:

**"Barents Sea Atlantification Driven by a Shift in Atmospheric Synoptic Timescale"**  
*Robinson Hordoir, Vahidreza Jahanmard, Pål Erik Isachsen, Ulrike Löptien, Heiner Dietze, Anne Britt Sandø, Vidar S. Lien*  
Preprint, 2025

---

## 📌 Description

This repository enables reproducibility of the experiments and results presented in the study. It provides trained deep learning (DL) surrogate models that emulate Barents Sea Opening (BSO) flows based on atmospheric variability, using sea level pressure (SLP) fields as input. Users can reproduce the findings and explore further scenarios linking BSO dynamics to atmospheric synoptic variability.

---

## 💻 Requirements

- MATLAB R2024a or later
- Deep Learning Toolbox

---

## 📁 Repository Structure

   ```matlab
data/ % Sea level pressure (SLP) input data (from ERA5) and simulated BSO flow from the NEMO-NAA10km model
functions/ % MATLAB helper functions
nets/ % Trained deep learning models (9 models with different random seeds)
figures/ % Figures referenced in Hordoir et al. (2025)
results/ % Output data corresponding to the figures presented in the reference paper
inference.m % Script to run inference using trained models
exchange_hf_experiment.m % Sensitivity experiment script (as described in the paper)
synoptic_slp_Tm_trend.m % Computing trend of SLP spectral mean period
   ```

---

## ▶️ Usage

1. Clone or download this repository.
2. Open MATLAB and set the current folder to the project root.
3. To run predictions using the trained surrogate models, execute:
   ```matlab
   inference
   ```
4. To replicate the sensitivity experiment described in the paper, run:
   ```matlab
   exchange_hf_experiment
   ```
5. To calculate SLP spectral mean period within the frequency range of 21 days, run:
   ```matlab
   synoptic_slp_Tm_trend
   ```

Modify paths as needed depending on your system configuration.

## 📖 Citation

If you use this code or data in your research, please cite the original paper. Citation details are provided in the [CITATION.cff](./CITATION.cff) file.

## 📜 License

This project is licensed under the [MIT License](https://opensource.org/license/mit).

## 📬 Contact

For questions or collaborations, please contact:

Vahidreza Jahanmard – [vahidreza.jahanmard@taltech.ee](mailto:vahidreza.jahanmard@taltech.ee)

Tallinn University of Technology