# Azure Linux VM Demo (Terraform)

Spin up a minimal **Ubuntu 22.04 LTS** VM on Azure with a public IP, NSG, and **cloud-init** that installs Nginx and serves a basic landing page.


## Prerequisites

- Azure subscription + CLI authenticated (`az login`)
- Terraform ≥ 1.6
- An **SSH public key** (e.g. `~/.ssh/id_ed25519.pub`)

---

## Variables

Default values can be customized in `variables.tf`:

| Variable             | Default         | Description                                |
|----------------------|-----------------|--------------------------------------------|
| location             | `australiaeast` | Azure region to deploy resources           |
| prefix               | `rickdemo`      | Name prefix for all resource objects       |
| admin_username       | `azureuser`     | Admin username for the VM                  |
| admin_ssh_public_key | —               | Your SSH public key (required)             |
| allowed_ssh_cidr     | `0.0.0.0/0`     | CIDR range allowed SSH access (restrict!)  |
| vm_size              | `Standard_B1s`  | VM size (cheap dev/test)                   |

---

## Deployment

1. Initialize Terraform:

   ```sh
   terraform init
   ```

2. Preview the changes:

```sh
terraform plan  -var "admin_ssh_public_key=$(cat ~/.ssh/id_rsa.pub)"
```

3. Apply and create resources:

```sh
terraform apply -auto-approve \
  -var "admin_ssh_public_key=$(cat ~/.ssh/id_ed25519.pub)"
```

- (Optional, safer) Restrict SSH to your current IP:

```sh
MYIP="$(curl -s ifconfig.me)/32"
terraform apply -auto-approve \
  -var "admin_ssh_public_key=$(cat ~/.ssh/id_rsa.pub)" \
  -var "allowed_ssh_cidr=${MYIP}"
```

## Outputs

After apply, Terraform will print:

Public IP:

```sh
terraform output -raw vm_public_ip
```

SSH command:

```sh
terraform output ssh_command
```

## Test it

SSH into the VM:

```sh
ssh azureuser@<public-ip>
```

Open in browser:

```sh
echo "http://$(terraform output -raw vm_public_ip)"
```

You should see an Nginx page showing the VM hostname and public IP.

## Cleanup

```sh
terraform destroy -auto-approve \
  -var "admin_ssh_public_key=$(cat ~/.ssh/id_rsa.pub)"
```

## Notes

- VM image: Ubuntu 22.04 LTS (Gen2)

- NSG rules:

    - SSH (22) from allowed_ssh_cidr (default is open to all — tighten this!)

    - HTTP (80) from anywhere

- cloud-init installs Nginx and writes /var/www/html/index.html with hostname and IP.

- Adjust vm_size if you need more CPU/RAM.