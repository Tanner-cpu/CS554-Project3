# CS 454/554 Project 3 

## Requirements

- Local Docker installation and permissions to run containers
- Terraform CLI
- Internet for first provider and image download
- `curl` or a web browser
- No AWS/Azure account, billing credentials, or paid service

## Step 1: Build the provided application image

From the starter directory:

```bash
docker build -t cs454-project3-api:1.0 ./app
```

Check that the image exists:

```bash
docker image inspect cs454-project3-api:1.0
```

## Step 2: Implement your Terraform infrastructure

Complete the TODOs in `main.tf` and `outputs.tf`. The required architecture is:

```text
localhost:<host_port>
        |
        v
     HTTP API  ---- private Docker network ---- Redis
        |                                    |
  container:3000                        named volume:/data
```

The API listens on port **3000 inside its container**. The API code reads `REDIS_HOST` (default: `redis`), `REDIS_PORT` (default: `6379`), and `SERVICE_NAME` from environment variables. Make its Redis hostname resolve through Docker DNS on your Terraform-managed network.


## Step 3: Provision, test, change, and clean up

```bash 
terraform init
```

<img width="888" height="345" alt="Screenshot 2026-11-30 210309" src="https://github.com/user-attachments/assets/3518adee-0c66-4057-b37a-a385fbc8c6c5" />

```bash 
terraform fmt
```

<img width="900" height="55" alt="Screenshot 2026-11-30 214315" src="https://github.com/user-attachments/assets/ece71504-8d3d-479a-beba-d4492f8f2217" />

```bash 
terraform validate
```

<img width="895" height="62" alt="Screenshot 2026-11-30 214334" src="https://github.com/user-attachments/assets/0fcfd00e-cf1f-4f8b-901d-03b7d69cc8c8" />

```bash 
terraform plan
```

<img width="1008" height="1148" alt="Screenshot 2026-11-30 214400" src="https://github.com/user-attachments/assets/58359323-f785-438b-b3c3-c2b67b5fe25d" />
<img width="939" height="1147" alt="Screenshot 2026-11-30 214414" src="https://github.com/user-attachments/assets/24ad50cd-a8be-4492-b918-0fb24d9c2f4a" />
<img width="1059" height="459" alt="Screenshot 2026-11-30 214432" src="https://github.com/user-attachments/assets/48065e4e-f38b-4501-b377-edf95fb95d88" />

```bash 
terraform apply
```

<img width="1123" height="412" alt="Screenshot 2026-11-30 214628" src="https://github.com/user-attachments/assets/303dc330-3c06-449e-8387-b0e9c616de2a" />

```bash 
terraform output
```

<img width="909" height="70" alt="image" src="https://github.com/user-attachments/assets/9a8328a6-50b7-4694-abd9-b711d4701a3e" />

```bash 
curl http://localhost:8081
```

<img width="931" height="450" alt="Screenshot 2026-11-30 214911" src="https://github.com/user-attachments/assets/7314c782-7e05-439e-a240-603b2c61a43f" />

```bash 
terraform state list
```

<img width="901" height="139" alt="Screenshot 2026-11-30 214938" src="https://github.com/user-attachments/assets/05ff6a40-a30c-4195-a23c-12fa8961b1a1" />

Demonstrate an explicit variable change, document the before/after plan, and finish with:

```bash
terraform destroy
```
<img width="1027" height="412" alt="Screenshot 2026-11-30 215056" src="https://github.com/user-attachments/assets/45f4a9e5-705e-41e6-b373-0ad46398c6db" />


## Graduate extension (CS 554)

In addition to the baseline:

1. Refactor at least one real component into a Terraform module.
2. Demonstrate separate `dev` and `test` settings without duplicating the implementation.
3. Produce a controlled, reversible drift experiment with before/after plans.
4. Explain how state isolation, sensitive values, and collaboration would work on a team.

## Documentation 

## Parameterize and Evolve 
<img width="439" height="141" alt="Screenshot 2026-11-30 220723" src="https://github.com/user-attachments/assets/e55d7649-ecd0-441e-b96a-71d220a0b04b" />

When updating a nonsecret variable (the given port number), Terraform had to recreate the api container. It needed to destroy the previous one and create a new one to apply the port changes properly. 

## State, Persistence, and Lifecycle

Terraform believe it owns the following: 
module.web_service.data.docker_image.api
module.web_service.docker_container.api
module.web_service.docker_container.redis
module.web_service.docker_image.redis
module.web_service.docker_network.network
module.web_service.docker_volume.redis_data

To run additional tests, we could repalce the redis container directly with terraform apply -replace="docker_container.redis" -auto-approve. If a resource is changed manually outside of Terraform, a condition called configuration drift occurs. This could result is differing infrastructure setups across teams. 

## Engineering Explanation 
Terraform is a "flavor" of general-purpoise Infrastructure as Code that utilizes resources, such as Docker, to define the structure of an application. Docker, on the other hand, is a multi-container orchestration on a specific host. The container workload is the runtime execution of the application image (AWS - Amazon ECS, Azure - Container Apps). Network and Subnet Isolation is virtual networks that isolate workloads with firewalls and security group rules (AWS - Amazon VPC, Azure - Azure VNet). Persistent storage is storage that survives cotnainer restarts or replacements (AWS - Amazon EFS, Azure - Files). An external endpoint is a point tha texposes public traffic to internal private container ports (AWS - AWS ALB, Azure Application Gateway).




