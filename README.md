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

terraform init
<img width="888" height="345" alt="Screenshot 2026-11-30 210309" src="https://github.com/user-attachments/assets/3518adee-0c66-4057-b37a-a385fbc8c6c5" />

terraform fmt
<img width="900" height="55" alt="Screenshot 2026-11-30 214315" src="https://github.com/user-attachments/assets/ece71504-8d3d-479a-beba-d4492f8f2217" />

terraform validate
<img width="895" height="62" alt="Screenshot 2026-11-30 214334" src="https://github.com/user-attachments/assets/0fcfd00e-cf1f-4f8b-901d-03b7d69cc8c8" />

terraform plan
<img width="1059" height="459" alt="Screenshot 2026-11-30 214432" src="https://github.com/user-attachments/assets/48065e4e-f38b-4501-b377-edf95fb95d88" />
<img width="939" height="1147" alt="Screenshot 2026-11-30 214414" src="https://github.com/user-attachments/assets/24ad50cd-a8be-4492-b918-0fb24d9c2f4a" />
<img width="1008" height="1148" alt="Screenshot 2026-11-30 214400" src="https://github.com/user-attachments/assets/58359323-f785-438b-b3c3-c2b67b5fe25d" />

terraform apply
terraform output
curl http://localhost:8080
curl http://localhost:8080
terraform state list

If you configure a different host port, use that port in the curl command.

Expected response: JSON containing `localCount`, `redisCount`, and `redisError`. The Redis counter should increment across requests and `redisError` should be `null` once Redis is ready.

For the persistence test, replace only the API container and verify that the `redisCount` continues increasing. The Redis named volume should not be destroyed during this test. **This does not prove Redis durability across Redis-container replacement**; that would require a separately designed persistence test and suitable Redis persistence settings.

Demonstrate an explicit variable change, document the before/after plan, and finish with:

```bash
terraform destroy
```

Use the same variable file and workspace used for `apply` when running `destroy`. Identify and explain the final disposition of persistent volumes.

## Graduate extension (CS 554)

In addition to the baseline:

1. Refactor at least one real component into a Terraform module.
2. Demonstrate separate `dev` and `test` settings without duplicating the implementation.
3. Produce a controlled, reversible drift experiment with before/after plans.
4. Explain how state isolation, sensitive values, and collaboration would work on a team.

## Submission

Follow the Project 3 assignment in the official course Assessment Library for screenshots/logs, architecture diagram, narrative, and grading. Submit your own Git repository. Never commit `.terraform/`, `*.tfstate`, real secret variable files, or credential files.

## Source and learning references

- [Exercise 03: Compose services](../exercise-03-compose-services/README.md)
- [Exercise 06: Terraform IaC](../exercise-06-terraform-iac/README.md)
- [Terraform Docker provider](https://registry.terraform.io/providers/kreuzwerker/docker/latest/docs)

**Instructor note:** The starter's application image build has not been rerun as part of packaging. Test the full Project 3 solution separately before student release.
