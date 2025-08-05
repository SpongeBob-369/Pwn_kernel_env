#!/bin/bash
# Author: SpongeBob

gre='\033[34m'
blu='\033[36m'
yel='\033[33m'
red='\033[31m'
end='\033[0m'

# 仅支持 Ubuntu 20.04
echo -e "${red}[!] These commands only work on Ubuntu 20.04. Do you understand this?${end}"
echo -e "${gre}y = Yes, n = No  (y/N): ${end}\c"
read choice0

echo -e "${blu}\n[!] These commands require changing the APT source. Are you sure?${end}"
echo -e "${gre}y = Yes, n = No  (y/N): ${end}\c"
read choice1

if [[ "$choice0" == "y" && "$choice1" == "y" ]]; then
    echo -e "${blu}[*] Backing up /etc/apt/sources.list...${end}"
    sudo cp /etc/apt/sources.list /etc/apt/sources.list.bak.$(date +%F-%T)

    echo -e "${blu}[*] Writing new APT sources to /etc/apt/sources.list...${end}"
    sudo tee /etc/apt/sources.list > /dev/null << 'EOF'

deb http://mirrors.aliyun.com/ubuntu/ jammy main restricted universe multiverse
deb-src http://mirrors.aliyun.com/ubuntu/ jammy main restricted universe multiverse
deb http://mirrors.aliyun.com/ubuntu/ jammy-security main restricted universe multiverse
deb-src http://mirrors.aliyun.com/ubuntu/ jammy-security main restricted universe multiverse
deb http://mirrors.aliyun.com/ubuntu/ jammy-updates main restricted universe multiverse
deb-src http://mirrors.aliyun.com/ubuntu/ jammy-updates main restricted universe multiverse
deb http://mirrors.aliyun.com/ubuntu/ jammy-proposed main restricted universe multiverse
deb-src http://mirrors.aliyun.com/ubuntu/ jammy-proposed main restricted universe multiverse
deb http://mirrors.aliyun.com/ubuntu/ jammy-backports main restricted universe multiverse
deb-src http://mirrors.aliyun.com/ubuntu/ jammy-backports main restricted universe multiverse

deb https://mirrors.tuna.tsinghua.edu.cn/ubuntu/ jammy main restricted universe multiverse
# deb-src https://mirrors.tuna.tsinghua.edu.cn/ubuntu/ jammy main restricted universe multiverse
deb https://mirrors.tuna.tsinghua.edu.cn/ubuntu/ jammy-updates main restricted universe multiverse
# deb-src https://mirrors.tuna.tsinghua.edu.cn/ubuntu/ jammy-updates main restricted universe multiverse
deb https://mirrors.tuna.tsinghua.edu.cn/ubuntu/ jammy-backports main restricted universe multiverse
# deb-src https://mirrors.tuna.tsinghua.edu.cn/ubuntu/ jammy-backports main restricted universe multiverse
deb https://mirrors.tuna.tsinghua.edu.cn/ubuntu/ jammy-security main restricted universe multiverse
# deb-src https://mirrors.tuna.tsinghua.edu.cn/ubuntu/ jammy-security main restricted universe multiverse

EOF

    echo -e "${blu}[*] Running apt-get update...${end}"
    sudo apt-get update

    echo -e "${blu}[*] Success! APT sources have been updated.${end}"
else
    echo -e "${yel}[-] Operation cancelled.${end}"
    exit 1
fi