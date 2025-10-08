# Terraform Commands

## Core Commands

### `terraform init`

Initialize a working directory containing Terraform configuration files

```bash
terraform init
```

### `terraform plan`

Create an execution plan showing what Terraform will do

```bash
terraform plan
terraform plan -out=tfplan    # Save plan to file
terraform plan -var="key=value"    # Set variable values
```

### `terraform apply`

Apply the changes required to reach the desired state

```bash
terraform apply
terraform apply -auto-approve    # Skip confirmation prompt
terraform apply tfplan    # Apply from saved plan file
```

### `terraform destroy`

Destroy the infrastructure managed by Terraform

```bash
terraform destroy
terraform destroy -auto-approve    # Skip confirmation prompt
```

## State Management

### `terraform state`

Inspect and modify Terraform state

```bash
terraform state list    # List resources in state
terraform state show <resource>    # Show details of specific resource
terraform state rm <resource>    # Remove resource from state
terraform state mv <source> <destination>    # Move resource in state
```

### `terraform refresh`

Update the state file against real-world infrastructure

```bash
terraform refresh
```

## Validation and Formatting

### `terraform validate`

Check whether the configuration is valid

```bash
terraform validate
```

### `terraform fmt`

Format Terraform configuration files

```bash
terraform fmt    # Format current directory
terraform fmt -recursive    # Format all subdirectories
terraform fmt -check    # Check if files are formatted
```

## Output and Information

### `terraform output`

Show output values from the root module

```bash
terraform output    # Show all outputs
terraform output <name>    # Show specific output
terraform output -json    # Show outputs in JSON format
```

### `terraform show`

Show the current state or a saved plan

```bash
terraform show    # Show current state
terraform show tfplan    # Show saved plan
```

### `terraform graph`

Generate a visual representation of the configuration

```bash
terraform graph | dot -Tpng > graph.png
```

## Workspace Management

### `terraform workspace`

Manage workspaces

```bash
terraform workspace list    # List workspaces
terraform workspace show    # Show current workspace
terraform workspace new <name>    # Create new workspace
terraform workspace select <name>    # Switch workspace
terraform workspace delete <name>    # Delete workspace
```

## Import and Taint

### `terraform import`

Import existing infrastructure into Terraform state

```bash
terraform import <resource_type>.<name> <resource_id>
```

### `terraform taint`

Mark a resource for recreation

```bash
terraform taint <resource_type>.<name>
```

### `terraform untaint`

Remove taint from a resource

```bash
terraform untaint <resource_type>.<name>
```

## Advanced Commands

### `terraform console`

Interactive console for evaluating expressions

```bash
terraform console
```

### `terraform force-unlock`

Release a stuck lock on the current state

```bash
terraform force-unlock <lock_id>
```

### `terraform version`

Show Terraform version information

```bash
terraform version
```

## Common Options

### Global Options

- `-var="key=value"` - Set a variable value
- `-var-file="filename"` - Load variables from file
- `-auto-approve` - Skip interactive approval
- `-parallelism=n` - Limit concurrent operations
- `-refresh=false` - Skip refresh before plan/apply
- `-target=<resource>` - Target specific resource
- `-lock=false` - Disable state locking
- `-lock-timeout=0s` - Override state lock timeout

### Example Usage

```bash
# Initialize and plan with variables
terraform init
terraform plan -var="instance_type=t3.micro" -var-file="terraform.tfvars"

# Apply with auto-approve and targeting
terraform apply -auto-approve -target=aws_instance.web

# Destroy specific resource
terraform destroy -target=aws_instance.web
```
