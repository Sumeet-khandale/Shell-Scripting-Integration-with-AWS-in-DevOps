🪣 AWS S3 Event Triggering — Automation with Lambda & SNS
This project demonstrates how to automate workflows in AWS using S3 Event Triggers, AWS Lambda, and Amazon SNS with Shell Scripting.

Whenever a new object is uploaded to an S3 bucket, an event is triggered that automatically invokes a Lambda function. The Lambda function can then process the data and send notifications via SNS to subscribed users or systems.

🚀 Features
Automated S3 → Lambda → SNS event workflow

Full setup using Shell Script (no manual console work)

Creates and configures:

IAM Role with required permissions

S3 Bucket

Lambda Function

SNS Topic and Email Subscription

🧠 Project Overview
This script performs the following:

Creates an IAM Role with access to Lambda, S3, and SNS.

Creates an S3 Bucket where files will be uploaded.

Deploys a Lambda Function that gets triggered on s3:ObjectCreated:* events.

Creates an SNS Topic and subscribes an email address to receive notifications.

Automatically sends a test notification to verify the setup.

🏢 Real-World Use Cases
AWS S3 Event Triggering is widely used across industries for automation and data-driven workflows:

Netflix: Automatically processes video files uploaded to S3 for seamless content ingestion.

Airbnb: Uses event triggers to analyze guest reviews, bookings, and other stored data.

Expedia: Processes travel bookings and user profiles to improve recommendation systems.

⚙️ Setup Instructions
Clone the repository:

bash
Copy code
git clone https://github.com/Sumeet-khandale/Shell-Scripting-Integration-with-AWS-in-DevOps.git
cd Shell-Scripting-Integration-with-AWS-in-DevOps
Update your AWS credentials and region.

Modify the email address in the script for SNS subscription.

Run the script:

bash
Copy code
bash s3-lambda-sns-automation.sh
Check your email to confirm the SNS subscription.

Upload a test file to your S3 bucket and watch the automation flow in action!

🛡️ Notes
Replace your AWS Account ID in the Lambda function configuration if required.

Ensure your AWS CLI and IAM permissions are properly configured.

Do not commit any AWS secrets or access keys to version control.

📸 Architecture Overview
AWS S3 Lambda SNS Architecture

![alt text](image.png)