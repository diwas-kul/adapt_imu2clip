#!/bin/bash
# run_training.sh - Scripts to run all pretraining experiments

# Activate conda environment if needed
# conda activate your_env_name

# Set project directory
PROJECT_DIR="/home/diwas/PhD/Code/adapt_imu2clip"
cd $PROJECT_DIR

# Function to run training
run_experiment() {
    CONFIG=$1
    GPU=$2
    echo "Starting experiment with config: $CONFIG"
    CUDA_VISIBLE_DEVICES=$GPU python pretrain.py \
        --config $CONFIG \
        --gpus 1 \
        --mixed-precision
}

# Train all 4 variants
# You can run these in parallel on different GPUs or sequentially

# 1. DeepConvLSTM (full body) + ResNet18
run_experiment "configs/pretrain_deepconv_fullbody_resnet18.yaml" 0

# 2. DeepConvLSTM (full body) + X3D-XS
run_experiment "configs/pretrain_deepconv_fullbody_x3d.yaml" 0

# 3. DeepConvLSTM (lower body) + ResNet18
run_experiment "configs/pretrain_deepconv_lower_resnet18.yaml" 0

# 4. DeepConvLSTM (lower body) + X3D-XS
run_experiment "configs/pretrain_deepconv_lower_x3d.yaml" 0

echo "All experiments completed!"
