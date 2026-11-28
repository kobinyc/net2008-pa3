#!/bin/bash
set -euo pipefail

cd "$(dirname "$0")"

export DOCKER_HOST="${DOCKER_HOST:-unix://${HOME}/.docker/run/docker.sock}"

mkdir -p evidence

if [[ "${1:-}" == "destroy" ]]; then
    terraform -chdir=infra destroy -auto-approve
    exit 0
fi

echo "Building Docker image..."
docker build -t net2008-pa3:1.0 ./app

echo "Initializing Terraform..."
terraform -chdir=infra init

echo "Creating infrastructure..."
terraform -chdir=infra apply -auto-approve 2>&1 | tee evidence/terraform_apply.txt

STUDENT_ID_LAST4=$(terraform -chdir=infra output -raw student_id_last4)
REPORT_URL=$(terraform -chdir=infra output -raw report_url)

echo "Running Ansible..."
ansible-playbook -i ansible/inventory.ini ansible/site.yml \
    -e "student_id_last4=${STUDENT_ID_LAST4}"

echo "Checking Ansible idempotence..."
ansible-playbook -i ansible/inventory.ini ansible/site.yml \
    -e "student_id_last4=${STUDENT_ID_LAST4}" \
    2>&1 | tee evidence/ansible_run2.txt

echo "Checking report website..."
python3 tools/check_report.py "$REPORT_URL" \
    2>&1 | tee evidence/check_report.txt

echo "Saving JSON evidence..."
docker exec pa3-report cat /out/summary.json > evidence/summary.json

echo "PA3 pipeline completed successfully!"
echo "Report website: $REPORT_URL"
