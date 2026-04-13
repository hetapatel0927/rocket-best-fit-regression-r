# Rocket Best-Fit Regression (R)

## Overview
This project is an R-based menu-driven application that analyzes rocket distance data from an Excel file, applies non-linear regression models, and selects the best fit. It also supports extrapolation and generates a PDF plot of the results.

---

## Features
- Menu-driven console interface  
- File validation for user-provided Excel input  
- Reads data using `readxl`  
- Fits both power and exponential regression models  
- Computes sum of squared residuals (Sr)  
- Automatically selects the best-fit model  
- Supports extrapolation for future values  
- Generates PDF plot (`best_fit.pdf`)  

---

## Technologies Used
- R  
- readxl package  
- Linear regression (`lm`)  
- PDF plotting  

---

## How It Works
1. User selects **Best Fit** from menu  
2. Inputs Excel file name  
3. Program:
   - Loads data  
   - Applies power and exponential models  
   - Computes error for both  
   - Selects best model  
4. User can extrapolate new values  
5. Graph is saved as `best_fit.pdf`

---

## Input Format
Excel file must contain:
- Column 1 → Time  
- Column 2 → Distance  

---

## Output
- Model parameters (a, b)  
- Residual error (Sr)  
- Best-fit model  
- Extrapolated values  
- PDF graph output  

---

## Notes
- Ensure the Excel file is in the same directory as the script  
- Remove any system-specific paths before running  

---

## Author
Heta Patel
