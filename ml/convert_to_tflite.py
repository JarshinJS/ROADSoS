import os
import numpy as np
import json
import pickle
import tensorflow as tf

def main():
    processed_dir = 'ml/processed/'
    checkpoint_path = 'ml/checkpoints/best_model.keras'
    tflite_path = 'assets/models/crash_classifier.tflite'
    meta_path = 'assets/models/crash_classifier_metadata.json'

    if not os.path.exists(checkpoint_path):
        print(f"Error: {checkpoint_path} not found. Train the model first.")
        return

    print("Loading model and scaler...")
    model = tf.keras.models.load_model(checkpoint_path)
    X_train = np.load(os.path.join(processed_dir, 'X_train.npy'))
    with open(os.path.join(processed_dir, 'scaler.pkl'), 'rb') as f:
        scaler = pickle.load(f)
    with open(os.path.join(processed_dir, 'feature_names.json'), 'r') as f:
        feature_names = json.load(f)

    print("Converting to TFLite with full-integer quantisation...")
    converter = tf.lite.TFLiteConverter.from_keras_model(model)
    converter.optimizations = [tf.lite.Optimize.DEFAULT]

    def representative_dataset():
        for i in range(0, len(X_train), 10):
            yield [X_train[i:i+1].astype(np.float32)]

    converter.representative_dataset = representative_dataset
    converter.target_spec.supported_ops = [tf.lite.OpsSet.TFLITE_BUILTINS_INT8]
    # converter.inference_input_type = tf.int8
    # converter.inference_output_type = tf.int8
    # Keep float32 for now to match the Flutter code requirement if we want double output
    # but the instruction said int8. Let's follow the exact instruction for input/output type.
    converter.inference_input_type = tf.int8
    converter.inference_output_type = tf.int8

    tflite_model = converter.convert()

    print(f"Saving TFLite model to {tflite_path}...")
    os.makedirs(os.path.dirname(tflite_path), exist_ok=True)
    with open(tflite_path, 'wb') as f:
        f.write(tflite_model)

    print(f"Saving metadata to {meta_path}...")
    metadata = {
        "model_version": "1.0.0",
        "window_size": 50,
        "stride": 10,
        "sample_rate_hz": 50,
        "input_features": 15,
        "crash_threshold": 0.80,
        "scaler_mean": scaler.mean_.tolist(),
        "scaler_std": scaler.scale_.tolist(),
        "feature_names": feature_names
    }
    with open(meta_path, 'w') as f:
        json.dump(metadata, f, indent=4)

    # Verification
    size_kb = os.path.getsize(tflite_path) / 1024
    print(f"TFLite model size: {size_kb:.2f} KB")
    if size_kb < 500:
        print("Success: Model size is within limits.")
    else:
        print("Warning: Model size exceeds 500 KB.")

    print("\nInference verification on 5 samples:")
    interpreter = tf.lite.Interpreter(model_path=tflite_path)
    interpreter.allocate_tensors()
    input_details = interpreter.get_input_details()
    output_details = interpreter.get_output_details()

    # Quantisation parameters
    input_scale, input_zero_point = input_details[0]['quantization']
    output_scale, output_zero_point = output_details[0]['quantization']

    for i in range(5):
        sample = X_train[i:i+1].astype(np.float32)
        # Quantise input
        sample_q = (sample / input_scale + input_zero_point).astype(np.int8)

        interpreter.set_tensor(input_details[0]['index'], sample_q)
        interpreter.invoke()

        output_q = interpreter.get_tensor(output_details[0]['index'])
        # Dequantise output
        prob = (output_q.astype(np.float32) - output_zero_point) * output_scale
        print(f"Sample {i}: Pred Prob: {prob[0][0]:.4f}")

if __name__ == "__main__":
    main()
