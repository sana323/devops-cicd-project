\# End-to-End Automated CI/CD Pipeline using Jenkins, Ansible and Docker on AWS EC2



\## Project Overview



This project demonstrates an automated Continuous Integration and Continuous Deployment (CI/CD) pipeline using Git, GitHub, Jenkins, Ansible and Docker on AWS EC2 instances.



Whenever a developer pushes code changes to GitHub, a GitHub Webhook automatically triggers Jenkins. Jenkins builds a Docker image, pushes it to Docker Hub, and triggers Ansible to deploy the latest image on a remote Docker server.



The objective is to automate the application build and deployment process with minimal manual intervention.



\## Architecture



```text

Developer

&#x20;   |

&#x20;   | Git Push

&#x20;   v

GitHub Repository

&#x20;   |

&#x20;   | GitHub Webhook

&#x20;   v

Jenkins EC2 Instance

&#x20;   |

&#x20;   | 1. Clone Repository

&#x20;   | 2. Build Docker Image

&#x20;   | 3. Login to Docker Hub

&#x20;   | 4. Push Docker Image

&#x20;   |

&#x20;   v

Docker Hub

&#x20;   |

&#x20;   | Latest Docker Image

&#x20;   v

Jenkins triggers Ansible through SSH

&#x20;   |

&#x20;   v

Ansible EC2 Instance

&#x20;   |

&#x20;   | Executes deploy.yml

&#x20;   | Connects through SSH

&#x20;   v

Docker EC2 Instance

&#x20;   |

&#x20;   | Pulls Latest Image

&#x20;   | Creates Application Container

&#x20;   v

Application Deployed Successfully

```



\## Technologies Used



| Technology | Purpose |

|---|---|

| AWS EC2 | Hosting Jenkins, Ansible and Docker servers |

| Git | Version control |

| GitHub | Source code repository |

| GitHub Webhook | Automatically triggers Jenkins |

| Jenkins | CI/CD pipeline automation |

| Docker | Containerization |

| Docker Hub | Docker image repository |

| Ansible | Configuration management and deployment |

| Linux | Server administration |

| SSH | Secure communication between servers |

| Java 21 | Application development |



\## AWS Infrastructure



The project uses three separate EC2 instances:



\*\*1. Jenkins Server\*\*

\- Hosts Jenkins.

\- Clones source code from GitHub.

\- Builds Docker images.

\- Pushes images to Docker Hub.

\- Triggers Ansible deployment through SSH.



\*\*2. Ansible Server\*\*

\- Hosts Ansible.

\- Maintains the inventory file and deployment playbook.

\- Connects to the Docker server using SSH.

\- Automates Docker image deployment.



\*\*3. Docker Server\*\*

\- Hosts Docker Engine.

\- Pulls the latest image from Docker Hub.

\- Creates and runs the application container.



\## Project Structure



```text

devops-cicd-project/

│

├── app/

│   └── Main.java

│

├── Dockerfile

│

└── README.md

```



\## Application Details



A simple Java Hello World application is used to demonstrate the CI/CD workflow.



The Dockerfile:



```dockerfile

FROM eclipse-temurin:21-jdk



WORKDIR /app



COPY app/Main.java .



RUN javac Main.java



CMD \["java", "Main"]

```



The Dockerfile uses Java 21, compiles the Java source file and runs the application inside a Docker container.



\## CI/CD Pipeline Stages



\*\*Stage 1: Clone GitHub Repository\*\*



Jenkins retrieves the latest source code from the GitHub repository.



\*\*Stage 2: Build Docker Image\*\*



Jenkins builds a Docker image using the Dockerfile.



\*\*Stage 3: Login to Docker Hub\*\*



Jenkins authenticates with Docker Hub using credentials stored securely in Jenkins.



\*\*Stage 4: Push Image to Docker Hub\*\*



The newly built Docker image is pushed to the Docker Hub repository.



\*\*Stage 5: Deploy using Ansible\*\*



Jenkins connects to the Ansible server through SSH and executes the deployment playbook.



Ansible then connects to the Docker server, pulls the latest image, removes the previous container if present, and creates a new container.



\## Ansible Configuration



The Ansible inventory file defines the remote Docker server.



Example:



```ini

\[docker]

docker-server ansible\_host=<DOCKER\_PRIVATE\_IP> ansible\_user=ec2-user ansible\_ssh\_private\_key\_file=<SSH\_PRIVATE\_KEY\_PATH>

```



The `deploy.yml` playbook automates the Docker deployment:



```yaml

\---

\- name: Deploy Java Application using Docker

&#x20; hosts: docker

&#x20; become: true



&#x20; tasks:

&#x20;   - name: Pull Docker image from Docker Hub

&#x20;     command: docker pull sanaaah/devops-cicd-project:latest



&#x20;   - name: Stop existing container

&#x20;     command: docker stop devops-app

&#x20;     ignore\_errors: true



&#x20;   - name: Remove existing container

&#x20;     command: docker rm devops-app

&#x20;     ignore\_errors: true



&#x20;   - name: Run application container

&#x20;     command: docker run -d --name devops-app sanaaah/devops-cicd-project:latest

```



\## GitHub Webhook Integration



GitHub Webhooks are configured to notify Jenkins whenever code is pushed to the repository.



Jenkins uses the \*\*GitHub hook trigger for GITScm polling\*\* option to automatically start the pipeline.



This eliminates the need to manually click Build Now after every code update.



\## Deployment Verification



After successful deployment, the application output can be verified using Docker logs:



```bash

docker logs devops-app

```



Expected output:



```text

Hello World!

Welcome to my DevOps CI/CD Project!

```



The application is a console-based Java program, so its output is verified through Docker logs.



\## Key Learnings



\- Managing source code using Git and GitHub.

\- Configuring Jenkins and creating CI/CD pipelines.

\- Building and managing Docker images and containers.

\- Integrating Jenkins with Docker Hub.

\- Configuring SSH key-based authentication between EC2 instances.

\- Creating Ansible inventory files and YAML playbooks.

\- Automating remote deployments using Ansible.

\- Configuring GitHub Webhooks for automatic pipeline triggering.

\- Understanding communication between multiple AWS EC2 instances.



\## Conclusion



This project demonstrates an automated CI/CD workflow that integrates GitHub, Jenkins, Docker Hub, Ansible and AWS EC2.



It reduces manual deployment steps and demonstrates how code changes can be automatically built, containerized and deployed through a CI/CD pipeline.

