#!/usr/bin/env bash
# Run once on a fresh Ubuntu 24.04 EC2 instance: sudo bash setup-ec2.sh
set -euo pipefail
export DEBIAN_FRONTEND=noninteractive

# 2 GB swap so Jenkins and Docker builds do not run out of memory
if [ ! -f /swapfile ]; then
  fallocate -l 2G /swapfile
  chmod 600 /swapfile
  mkswap /swapfile
  swapon /swapfile
  echo '/swapfile none swap sw 0 0' >> /etc/fstab
fi

# Docker, Java (needed by Jenkins), Git, Ansible
apt-get update
apt-get install -y docker.io fontconfig openjdk-21-jre git curl wget ansible

# Node.js 24 (Jenkins runs npm ci and npm test on this machine)
curl -fsSL https://deb.nodesource.com/setup_24.x -o /tmp/nodesource.sh
bash /tmp/nodesource.sh
apt-get install -y nodejs

# Jenkins LTS
mkdir -p /etc/apt/keyrings
wget -qO /etc/apt/keyrings/jenkins-keyring.asc https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key
echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc] https://pkg.jenkins.io/debian-stable binary/" \
  > /etc/apt/sources.list.d/jenkins.list
apt-get update
apt-get install -y jenkins

# Let Jenkins and the ubuntu user run docker
usermod -aG docker jenkins
usermod -aG docker ubuntu
systemctl enable --now docker
systemctl enable jenkins
systemctl restart jenkins

echo
docker --version; node --version; java -version 2>&1 | head -1; ansible --version | head -1
systemctl is-active docker jenkins
