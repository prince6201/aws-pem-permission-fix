# AWS PEM Permission Fix

This project fixes AWS EC2 PEM key permission.

## Usage

chmod +x pem_permission.sh

./pem_permission.sh your-key.pem

## Required Permission

AWS requires PEM file permission:

chmod 400 key.pem

## Solution 4: Create AMI and Change PEM Key (AWS Console Method)

If the old PEM file is lost, you cannot download the same key again. 
Create a new AMI and launch a new EC2 instance with a new key pair.

### Steps:

1. Open AWS Console

2. Go to:

EC2 → Instances

3. Select your existing EC2 instance

4. Create AMI:

Actions → Image and templates → Create image

5. Enter:

Image name:


6. Click:

Create Image

7. Go to:

EC2 → AMIs

8. Select the created AMI

9. Click:

Launch instance from AMI

10. Configure new instance:

Key pair:

# Create new key pair


Example: new-aws-key.pem



11. Download the new PEM file

12. Change permission:

```bash

chmod 400 new-aws-key.pem

# Connect to new EC2:

ssh -i new-aws-key.pem ubuntu@<PUBLIC_IP>


And stop the old EC2 
