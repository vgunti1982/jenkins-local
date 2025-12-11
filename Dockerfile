FROM jenkins/jenkins:lts

USER root

# Update and install system dependencies
RUN apt-get update && apt-get install -y \
    git \
    curl \
    wget \
    unzip \
    python3 \
    python3-pip \
    python3-full \
    openssh-client \
    jq \
    ca-certificates \
    build-essential \
    vim \
    nano \
    && rm -rf /var/lib/apt/lists/*

# Install Terraform
RUN wget -q https://releases.hashicorp.com/terraform/1.5.0/terraform_1.5.0_linux_amd64.zip && \
    unzip terraform_1.5.0_linux_amd64.zip && \
    mv terraform /usr/local/bin/ && \
    rm terraform_1.5.0_linux_amd64.zip

# Install Ansible and Python dependencies
RUN pip3 install --break-system-packages --no-cache-dir \
    ansible==2.9.27 \
    jinja2 \
    pyyaml \
    paramiko \
    netaddr \
    jmespath

USER jenkins

EXPOSE 8080 50000
