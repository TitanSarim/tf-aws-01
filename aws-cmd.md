# HERE IS THE LIST OF AWS CLI COMMANDS

## Set Env variable of aws cli

### Method 1: Using PowerShell (Recommended)

```powershell
# Load environment variables from .env file
Get-Content .env | ForEach-Object {
    if ($_ -match '^([^=]+)=(.*)$') {
        [Environment]::SetEnvironmentVariable($matches[1], $matches[2], 'Process')
    }
}

# Or set individual variables
$env:AWS_ACCESS_KEY_ID = "your-access-key"
$env:AWS_SECRET_ACCESS_KEY = "your-secret-key"
$env:AWS_DEFAULT_REGION = "us-east-1"
```

### Method 2: Using AWS Configure

```bash
aws configure
# Enter your Access Key ID, Secret Access Key, Region, and Output format
```

### Method 3: Using AWS CLI with inline credentials

```bash
aws iam list-users --profile your-profile-name
```

### Method 4: Using PowerShell with .env file (Alternative)

```powershell
# If you have a .env file, use this PowerShell function
function Load-EnvFile {
    param([string]$FilePath)
    Get-Content $FilePath | ForEach-Object {
        if ($_ -match '^([^#][^=]+)=(.*)$') {
            [Environment]::SetEnvironmentVariable($matches[1].Trim(), $matches[2].Trim(), 'Process')
        }
    }
}

# Usage
Load-EnvFile -FilePath ".env"
```

## List All Users

```
aws iam list-users
```

**Note:** This command requires `iam:ListUsers` permission. If you get an AccessDenied error, the user doesn't have sufficient permissions.

## Troubleshooting Access Denied Errors

### Check Current User Identity

```bash
aws sts get-caller-identity
```

### Check User's Attached Policies

```bash
aws iam list-attached-user-policies --user-name tf-user
aws iam list-user-policies --user-name tf-user
```

### Alternative Commands (Usually have fewer permission requirements)

```bash
# List S3 buckets (often has broader access)
aws s3 ls

# List EC2 instances
aws ec2 describe-instances

# Get account information
aws sts get-caller-identity

# List IAM roles (might have different permissions)
aws iam list-roles

# List IAM groups
aws iam list-groups
```

## Granting IAM Permissions

### Option 1: Attach AWS Managed Policy

```bash
# Attach IAMReadOnlyAccess policy (read-only access to IAM)
aws iam attach-user-policy --user-name tf-user --policy-arn arn:aws:iam::aws:policy/IAMReadOnlyAccess

# Or attach PowerUserAccess (most services except IAM)
aws iam attach-user-policy --user-name tf-user --policy-arn arn:aws:iam::aws:policy/PowerUserAccess
```

### Option 2: Create Custom Policy

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": [
        "iam:ListUsers",
        "iam:GetUser",
        "iam:ListGroups",
        "iam:ListRoles"
      ],
      "Resource": "*"
    }
  ]
}
```

### Option 3: Add to Existing Group

```bash
# Add user to a group with appropriate permissions
aws iam add-user-to-group --user-name tf-user --group-name YourGroupName
```
