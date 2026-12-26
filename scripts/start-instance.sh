#!/bin/bash

# Start the Linux Admin EC2 instance

set -euo pipefail

REGION="eu-west-2"
STACK_NAME="linux-admin-compute"

echo "Retrieving EC2 instance ID..."

INSTANCE_ID=$(aws cloudformation describe-stacks \
    --stack-name "$STACK_NAME" \
    --region "$REGION" \
    --query "Stacks[0].Outputs[?OutputKey=='InstanceId'].OutputValue | [0]" \
    --output text)

if [[ -z "$INSTANCE_ID" || "$INSTANCE_ID" == "None" ]]; then
    echo "Error: Could not retrieve the EC2 instance ID."
    exit 1
fi

echo "Instance ID: $INSTANCE_ID"

STATE=$(aws ec2 describe-instances \
    --instance-ids "$INSTANCE_ID" \
    --region "$REGION" \
    --query "Reservations[0].Instances[0].State.Name" \
    --output text)

echo "Current state: $STATE"

if [[ "$STATE" == "running" ]]; then
    echo "Instance is already running."
    exit 0
elif [[ "$STATE" == "stopped" ]]; then
    echo "Starting EC2 instance..."
    aws ec2 start-instances \
        --instance-ids "$INSTANCE_ID" \
        --region "$REGION"
    echo "Start request submitted successfully."
else
    echo "Cannot start instance. Current state: $STATE"
    exit 1
fi