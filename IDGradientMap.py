#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Created on Tue Oct 15 23:10:03 2024

@author: rb1764
"""
import os
import subprocess

# Path to the group average NIfTI file
group_average = '/scratch/groups/Projects/P1462/Ramya/PLORAS/CONTROLS/group_average.nii.gz'

# Directory containing individual NIfTI files
nifti_directory = '/scratch/groups/Projects/P1462/Ramya/PLORAS/Patients/NaN_FC/PG1/Gr_NaN_Arb'  # Update with your directory path

# Directory to save the subtracted results
output_directory = '/scratch/groups/Projects/P1462/Ramya/PLORAS/Patients/NaN_FC/PG1/ID/ID_ArB_GRA'  # Update with your directory path

# Make sure the output directory exists
os.makedirs(output_directory, exist_ok=True)

# Loop through all NIfTI files in the directory
for file_name in os.listdir(nifti_directory):
    if file_name.endswith(('.nii', '.nii.gz')):  # Check if it's a NIfTI file
        # Extract the base name without the extension for use in the output file name
        base_name = os.path.splitext(file_name)[0]
        if base_name.endswith('.nii'):
            base_name = os.path.splitext(base_name)[0]  # Remove additional extension in .nii.gz case

        # Construct the full paths for input and output files
        individual_nifti = os.path.join(nifti_directory, file_name)
        output_nifti = os.path.join(output_directory, f'ID{base_name}.nii.gz')

        # Construct the fslmaths command
        cmd = ['fslmaths', group_average, '-sub', individual_nifti, output_nifti]

        # Run the command using subprocess
        subprocess.run(cmd, check=True)

        print(f'Subtracted {file_name} from group average and saved as {output_nifti}')

print("All files processed.")
