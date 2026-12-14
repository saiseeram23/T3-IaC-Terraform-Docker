# T3-IaC-Terraform-Docker
Provision a local Docker container using Terraform
# Terraform Docker Infrastructure

## 1. Project Overview

This project demonstrates Infrastructure as Code (IaC) using Terraform and Docker.

Terraform is used to automate the creation and management of Docker resources. Instead of manually creating containers through Docker commands, infrastructure is defined using Terraform configuration files.

In this project, Terraform builds a custom Nginx Docker image and deploys it as a Docker container. The application is accessible through a web browser.

## 2. Technologies Used

- Terraform
- Docker
- Docker Desktop
- Nginx
- HCL (HashiCorp Configuration Language)
- Git and GitHub
- Visual Studio Code

## 3. Project Architecture

The project follows this workflow:

1. Terraform connects to Docker Desktop using the Docker provider.
2. Terraform builds a custom Nginx Docker image using the Dockerfile.
3. Terraform creates a Docker container from the image.
4. Port mapping exposes the application on the host machine.
5. Users access the application through a web browser.

**Application URL:** http://localhost:8080

## 4. Project Directory Structure

```text
task-3-terraform-docker/
│
├── terraform/
│   ├── versions.tf
│   ├── provider.tf
│   ├── main.tf
│   ├── variables.tf
│   ├── terraform.tfvars
│   ├── outputs.tf
│   └── .terraform.lock.hcl
│
├── application/
│   ├── Dockerfile
│   └── html/
│       └── index.html
│
├── screenshots/
│
├── .gitignore
└── README.md
```

## 5. Terraform Configuration Files

| File | Purpose |
|---|---|
| versions.tf | Defines Terraform and provider version requirements |
| provider.tf | Configures the Docker provider |
| main.tf | Defines Docker image and container resources |
| variables.tf | Declares reusable input variables |
| terraform.tfvars | Provides variable values |
| outputs.tf | Displays deployment information |
| .terraform.lock.hcl | Locks the selected provider version |

## 6. Prerequisites

Install the following tools before running the project:

- Terraform
- Docker Desktop
- Git
- Visual Studio Code

Verify the installations:

```bash
terraform version
docker --version
git --version
```

Make sure Docker Desktop is running before executing Terraform commands.

## 7. Implementation Steps

### Step 1: Initialize Terraform

Navigate to the Terraform directory:

```bash
cd terraform
```

Initialize Terraform:

```bash
terraform init
```

This downloads the required Docker provider.

### Step 2: Format Configuration Files

```bash
terraform fmt
```

This formats Terraform configuration files.

### Step 3: Validate Configuration

```bash
terraform validate
```

This checks the Terraform configuration for errors.

### Step 4: Review Infrastructure Plan

```bash
terraform plan
```

This displays the resources Terraform plans to create or modify.

### Step 5: Deploy Infrastructure

```bash
terraform apply
```

Review the proposed changes and enter `yes` when prompted.

Terraform builds the Docker image and creates the container.

### Step 6: Access the Application

Open the browser:

http://localhost:8080

The custom Nginx application should be displayed.

### Step 7: Verify Docker Container

```bash
docker ps
```

### Step 8: Check Terraform State

List managed resources:

```bash
terraform state list
```

Inspect the Docker container:

```bash
terraform state show docker_container.nginx
```

Inspect the Docker image:

```bash
terraform state show docker_image.nginx
```

Display Terraform outputs:

```bash
terraform output
```

### Step 9: Destroy Infrastructure

After testing, remove the resources managed by Terraform:

```bash
terraform destroy
```

Enter `yes` when prompted.

Verify cleanup:

```bash
terraform state list
docker ps -a
```

Note: The custom Docker image may remain locally because `keep_locally = true` is configured in the Terraform resource.

## 8. Key Terraform Concepts Learned

- Infrastructure as Code (IaC)
- Terraform providers
- Terraform resources
- Input variables
- Terraform outputs
- Terraform initialization
- Terraform validation
- Terraform execution plan
- Terraform state management
- Infrastructure provisioning
- Infrastructure destruction

## 9. Benefits of Terraform

- Automates infrastructure provisioning.
- Reduces manual configuration.
- Provides repeatable deployments.
- Tracks infrastructure through state.
- Helps manage infrastructure changes.
- Supports version-controlled infrastructure configurations.

## 10. Conclusion

Successfully implemented a Docker-based infrastructure deployment using Terraform.

Created a custom Nginx Docker image, deployed a Docker container, accessed the application through a browser, inspected Terraform state, and practiced infrastructure cleanup.

This project provided practical experience with Infrastructure as Code and Terraform-based resource management.


# 11. How to Explain This Project in an Interview

## 1. Project Introduction (2–3 Minutes)

"I worked on an Infrastructure as Code project using Terraform and Docker.

The main objective was to understand how infrastructure can be provisioned automatically instead of creating resources manually.

First, I configured Terraform with the Docker provider. Then I created Terraform configuration files to define a custom Nginx Docker image and a Docker container.

I created a custom Dockerfile and an HTML page for the application. Terraform used that Dockerfile to build the image and deployed the container.

I configured port mapping from host port 8080 to container port 80, which allowed me to access the application through localhost:8080.

After deployment, I verified the container using Docker commands and inspected the resources using Terraform state commands.

Finally, I used terraform destroy to remove the infrastructure.

Through this project, I gained practical knowledge of Terraform providers, resources, variables, outputs, state management, planning, deployment and cleanup."

## 2. Real-Time Interview Questions and Answers

### Q1. What is Infrastructure as Code?

Infrastructure as Code is the practice of managing and provisioning infrastructure through configuration files instead of manually creating resources.

For example, instead of manually creating a Docker container, we define it in Terraform configuration files.

### Q2. What is Terraform?

Terraform is an Infrastructure as Code tool developed by HashiCorp. It allows us to provision and manage infrastructure using declarative configuration files written in HCL.

### Q3. What is a Terraform provider?

A provider is a plugin that allows Terraform to communicate with an infrastructure platform or service.

In my project, I used the Docker provider to communicate with Docker Desktop.

### Q4. What is a Terraform resource?

A resource represents an infrastructure component managed by Terraform.

In my project, I used:

- docker_image to build the Docker image.
- docker_container to create the Docker container.

### Q5. What is terraform init?

It initializes the Terraform working directory and downloads the required providers.

### Q6. What is terraform plan?

It shows the changes Terraform intends to make before applying them.

It helps us review infrastructure changes before deployment.

### Q7. What is terraform apply?

It executes the planned changes and creates, updates or deletes infrastructure resources.

### Q8. What is Terraform state?

Terraform state is a file that tracks the resources managed by Terraform and their associated attributes.

By default, this project uses local state stored in terraform.tfstate.

### Q9. What is terraform destroy?

It removes the infrastructure resources managed by the current Terraform configuration.

I used it to clean up the Docker container and image resources managed by Terraform.

### Q10. What is the difference between variables and outputs?

Variables are used to pass input values into Terraform configurations.

Outputs display useful information after infrastructure deployment.

For example, I used variables for the container name and port numbers, and outputs to display the container ID and application URL.

### Q11. What happens if someone manually changes infrastructure outside Terraform?

Terraform may detect differences between the configuration, state and actual infrastructure during a refresh or plan operation.

Depending on the change, Terraform may propose updating or replacing resources to bring them back in line with the configuration.

### Q12. How do you manage secrets in Terraform?

We should avoid hardcoding passwords, access keys and tokens in Terraform files.

We can use environment variables, secret managers and secure CI/CD integrations.

Marking a variable as sensitive hides its value in normal CLI output, but does not automatically prevent it from being stored in state.

### Q13. How do you use Terraform in a real-time DevOps environment?

In a real-time environment, Terraform is commonly used to provision infrastructure such as:

- AWS VPC and subnets.
- EC2 instances.
- IAM roles and policies.
- Security groups.
- Load balancers.
- ECS and EKS infrastructure.
- RDS databases.

We maintain Terraform code in Git, review changes through pull requests, execute plans through CI/CD pipelines and apply approved infrastructure changes.

For production, we generally use remote state with appropriate access controls and locking.

### Q14. Why did you use Docker with Terraform?

Docker provides containerization, while Terraform automates the creation and management of Docker resources.

Combining them helped me understand how Infrastructure as Code works with containerized applications.

### Q15. Is the Docker provider commonly used for production infrastructure?

The Docker provider is useful for local development, testing and managing Docker resources.

For production cloud workloads, teams commonly use Terraform to provision AWS ECS or EKS infrastructure and use those platforms to run and manage containers.

## 3. Real-Time Scenario-Based Questions

### Scenario 1: Your application is not accessible. What will you check?

"I would check whether the Docker container is running using docker ps. Then I would inspect the container logs using docker logs. I would also verify port mapping, application configuration and whether Docker is running correctly."

### Scenario 2: Terraform plan shows unexpected resource deletion. What will you do?

"I would not immediately execute terraform apply. First, I would inspect the plan, identify which resource is being deleted, understand why Terraform wants to delete it, and verify whether the configuration or infrastructure has changed unexpectedly."

### Scenario 3: Your Terraform state file gets deleted. What will you do?

"I would first check whether a backup or remote state version is available. In a production environment, we should use a remote backend with versioning and appropriate recovery procedures. If recovery is not possible, I would carefully evaluate the existing infrastructure and import resources into Terraform state where appropriate."

### Scenario 4: Multiple engineers are working on the same Terraform project. How do you manage state?

"We use a shared remote backend with state locking or an equivalent concurrency-control mechanism. This prevents multiple engineers from modifying the same state simultaneously."

## 4. Important Commands to Remember

| Command | Purpose |
|---|---|
| terraform init | Initialize Terraform |
| terraform fmt | Format configuration |
| terraform validate | Validate configuration |
| terraform plan | Preview changes |
| terraform apply | Apply changes |
| terraform destroy | Destroy managed resources |
| terraform state list | List managed resources |
| terraform state show | Inspect a resource |
| terraform output | Display outputs |
| terraform show | Display current state or plan details |

## 5. Important Interview Advice

- Explain only what you have actually implemented.
- Be clear that this project used the local Docker provider.
- Do not claim that you deployed this application on AWS.
- Understand the purpose of every Terraform file.
- Practise the commands without looking at notes.
- Be prepared to explain Terraform state and the plan/apply workflow.
- If you do not know an answer, explain what you understand rather than guessing.

**Remember:** Interviewers are interested in your understanding of the implementation, not just your ability to repeat definitions.
