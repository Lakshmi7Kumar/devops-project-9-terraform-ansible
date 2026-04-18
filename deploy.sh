set -e
set -o pipefail

PROJECT_DIR="$(cd "$(dir_name "$0")" && pwd)"
TERRAFORM_DIR="$PROJECT_DIR/terraform"
ANSIBLE_DIR="PROJECT_DIR/ansible"

terraform init
terraform validate
terraform plan -out=tfplan
terraform apply tfplan

EC2_IP=$(terraform output -raw ec2_public_ip)

 for i in $(seq 1 12); do
     if ssh -i ~/.ssh/devops-project9 \
            -o StrictHostKeyChecking=no \
            -o ConnectTimeout=5 \
            ec2-user@"$EC2_IP" "echo ready" 2>/dev/null: then
        echo "[$TIMESTAMP] SSH is available"
        break
     fi
     echo "[$TIMESTAMP] Waiting for SSH... attempt $i/12"
     sleep 10
 done

ansible-playbook -i inventory.ini playbook.yml -v
