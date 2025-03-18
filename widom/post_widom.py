import numpy as np
import glob

# Constants
kB = 8.617333262e-5  # Boltzmann constant in eV/K
T = 300  # Temperature in K

# Get all files matching the pattern
files = ["AB_file", "AC_file", "BA_file", "BC_file", "CA_file", "CB_file"]

# Process each file
results = {}
for file in files:
    try:
        # Load data (assuming two columns, separated by whitespace)
        data = np.loadtxt(file)
        
        # Compute the average of the second column
        avg_value = np.mean(data[:, 1])
        
        # Compute the required quantity: -kB * T * ln(average)
        if avg_value > 0:  # Ensure no log of zero or negative
            result = -kB * T * np.log(avg_value)
        else:
            result = None  # Handle cases where log is undefined
        
        results[file] = result
    except Exception as e:
        results[file] = f"Error processing file: {e}"

# Print results
for file, value in results.items():
    print(f"{file}: {value}")
