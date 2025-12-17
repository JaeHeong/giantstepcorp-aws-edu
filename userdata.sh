#!/bin/bash
# 1. 시스템 업데이트 및 기본 도구 설치 (Git, MySQL 클라이언트 등)
yum update -y
yum install -y git mariadb105 ruby wget
# (mariadb105 패키지를 설치하면 mysql 명령어를 사용할 수 있습니다)

# 2. Node.js 설치
yum install -y nodejs npm

# 3. 개발 도구 그룹 설치 (npm install 시 컴파일 필요한 패키지 대비)
yum groupinstall -y "Development Tools"

# 4. PM2 전역 설치
npm install -g pm2

# 5. 프로젝트 클론
su - ec2-user -c "git clone https://github.com/JaeHeong/giantstepcorp-aws-edu.git /home/ec2-user/giantstepcorp-aws-edu"

echo "Development Environment Setup Complete!" > /home/ec2-user/setup_complete.txt