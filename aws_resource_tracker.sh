#!/bin/bash
#################################################################
# Author: Harshith Kaduluri
# Date: 16-12-2025
# Version: v1
#
# Description: This script tracks AWS S3, EC2, Lambda, and IAM
# users and saves the output to a file.
#################################################################

set -x

# File path definition (Update this path if needed)
OUTPUT_FILE="/home/ubuntu/harshith/resourceTracker"

# Start the report with a timestamp
echo "################################################" > $OUTPUT_FILE
echo "Report generated at: $(date)" >> $OUTPUT_FILE
echo "################################################" >> $OUTPUT_FILE

# 1. List S3 Buckets
echo "Print list of S3 Buckets" >> $OUTPUT_FILE
aws s3 ls >> $OUTPUT_FILE
echo "---------------------------------" >> $OUTPUT_FILE

# 2. List EC2 Instances (Only IDs)
echo "Print list of EC2 Instances" >> $OUTPUT_FILE
aws ec2 describe-instances | jq '.Reservations[].Instances[].InstanceId' >> $OUTPUT_FILE
echo "---------------------------------" >> $OUTPUT_FILE

# 3. List Lambda Functions
echo "Print list of Lambda Functions" >> $OUTPUT_FILE
aws lambda list-functions >> $OUTPUT_FILE
echo "---------------------------------" >> $OUTPUT_FILE

# 4. List IAM Users
echo "Print list of IAM Users" >> $OUTPUT_FILE
aws iam list-users >> $OUTPUT_FILE
echo "---------------------------------" >> $OUTPUT_FILE
