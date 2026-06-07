import os
import glob
import pandas as pd
import numpy as np
import json
import pickle
from sklearn.model_selection import train_test_split
from sklearn.preprocessing import StandardScaler
from imblearn.over_sampling import SMOTE

# Dataset: https://github.com/francescoriccio/SMASH
# Place raw CSVs into ml/raw_data/
# Each CSV has columns: timestamp, ax, ay, az, gx, gy, gz, label (0=normal, 1=crash)

def load_data(raw_dir):
    all_files = glob.glob(os.path.join(raw_dir, "*.csv"))
    dfs = []
    for f in all_files:
        df = pd.read_csv(f)
        # Standardise column names if needed
        # df.columns = ['timestamp', 'ax', 'ay', 'az', 'gx', 'gy', 'gz', 'label']
        dfs.append(df)

    if not dfs:
        print("No CSV files found in", raw_dir)
        return pd.DataFrame()

    full_df = pd.concat(dfs, ignore_index=True)
    full_df = full_df.dropna()
    return full_df

def compute_features(df):
    # Magnitude
    df['magnitude'] = np.sqrt(df['ax']**2 + df['ay']**2 + df['az']**2)

    # Jerk (difference / dt)
    # Assuming timestamp is in ms, convert to seconds
    dt = df['timestamp'].diff() / 1000.0
    dt.iloc[0] = 0.02 # Assume 50Hz for first sample if missing
    dt = dt.replace(0, 0.02) # Prevent division by zero

    df['jerk_x'] = df['ax'].diff() / dt
    df['jerk_y'] = df['ay'].diff() / dt
    df['jerk_z'] = df['az'].diff() / dt
    df['jerk_magnitude'] = np.sqrt(df['jerk_x']**2 + df['jerk_y']**2 + df['jerk_z']**2)

    # Gyro Magnitude
    df['gyro_magnitude'] = np.sqrt(df['gx']**2 + df['gy']**2 + df['gz']**2)

    return df.dropna()

def extract_stats(window):
    # [mean, std, min, max, rms] for [magnitude, jerk_magnitude, gyro_magnitude]
    features = []
    for col in ['magnitude', 'jerk_magnitude', 'gyro_magnitude']:
        data = window[col]
        features.extend([
            data.mean(),
            data.std(),
            data.min(),
            data.max(),
            np.sqrt(np.mean(data**2))
        ])
    return features

def segmentation(df, window_size=50, stride=10):
    X = []
    y = []

    for i in range(0, len(df) - window_size, stride):
        window = df.iloc[i : i + window_size]
        X.append(extract_stats(window))
        # Label 1 if any sample in window has label 1
        y.append(1 if window['label'].any() else 0)

    return np.array(X), np.array(y)

def main():
    raw_dir = 'ml/raw_data/'
    processed_dir = 'ml/processed/'
    os.makedirs(processed_dir, exist_ok=True)

    print("Loading data...")
    df = load_data(raw_dir)
    if df.empty: return

    print("Computing derived features...")
    df = compute_features(df)

    print("Segmenting into windows...")
    X, y = segmentation(df)

    print(f"Original class distribution: {np.bincount(y)}")

    # SMOTE oversampling
    print("Applying SMOTE...")
    smote = SMOTE(sampling_strategy=0.4, random_state=42)
    X_res, y_res = smote.fit_resample(X, y)
    print(f"Resampled class distribution: {np.bincount(y_res)}")

    # Split
    print("Splitting data...")
    X_train, X_temp, y_train, y_temp = train_test_split(X_res, y_res, test_size=0.3, stratify=y_res, random_state=42)
    X_val, X_test, y_val, y_test = train_test_split(X_temp, y_temp, test_size=0.5, stratify=y_temp, random_state=42)

    # Scale
    print("Scaling...")
    scaler = StandardScaler()
    X_train_scaled = scaler.fit_transform(X_train)
    X_val_scaled = scaler.transform(X_val)
    X_test_scaled = scaler.transform(X_test)

    # Save
    print("Saving processed data...")
    np.save(os.path.join(processed_dir, 'X_train.npy'), X_train_scaled)
    np.save(os.path.join(processed_dir, 'y_train.npy'), y_train)
    np.save(os.path.join(processed_dir, 'X_val.npy'), X_val_scaled)
    np.save(os.path.join(processed_dir, 'y_val.npy'), y_val)
    np.save(os.path.join(processed_dir, 'X_test.npy'), X_test_scaled)
    np.save(os.path.join(processed_dir, 'y_test.npy'), y_test)

    feature_names = []
    for sig in ['magnitude', 'jerk_magnitude', 'gyro_magnitude']:
        feature_names.extend([f'{sig}_{stat}' for stat in ['mean', 'std', 'min', 'max', 'rms']])

    with open(os.path.join(processed_dir, 'feature_names.json'), 'w') as f:
        json.dump(feature_names, f)

    with open(os.path.join(processed_dir, 'scaler.pkl'), 'wb') as f:
        pickle.dump(scaler, f)

    print("Data preparation complete.")

if __name__ == "__main__":
    main()
