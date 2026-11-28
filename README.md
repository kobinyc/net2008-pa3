# NET2008 PA3 - Containerized Infrastructure Pipeline
The pipeline validates JSON and XML reports and saves deployment evidence.
Processes web logs using Docker, Terraform, Ansible, and Python.
## Requirements
Docker Desktop, Terraform, Ansible, Python 3.
## Setup
Copy `infra/terraform.tfvars.example` to `infra/terraform.tfvars` and enter your student ID.
## Run
`./run.sh`
## Reports
Homepage: http://localhost:8800
JSON: http://localhost:8800/summary.json
XML: http://localhost:8800/summary.xml
## Destroy
`./run.sh destroy`
