# techfest-aws
Tech Fest website on AWS using Terraform and Ansible.

## Design decisions
- **Network:** VPC 10.20.0.0/16 with two public /24 subnets in two availability zones (region ap-southeast-2). No NAT gateway, to save cost.
- **Web server:** Nginx. Files are sent with the Ansible template module.
- **Load balancer:** Nginx on EC2 (round robin). No ALB hourly charge, but it is a single point of failure.
- **Security:** HTTP open to all, SSH only from my IP. The private key stays outside the repo.
- **State:** Stored in a private, encrypted, versioned S3 bucket.
- **Cost:** t3.micro instances, project tags, destroyed after use.
- **Extra feature:** GitHub Actions runs terraform fmt and validate.

## How to run
1. In `terraform/`: `terraform init`, then `terraform apply`
2. In `ansible/`: `bash make_inventory.sh`
3. `ansible all -i inventory.ini -m ping`
4. `ansible-playbook -i inventory.ini site.yml`

## Remove everything
In `terraform/`: `terraform destroy`
