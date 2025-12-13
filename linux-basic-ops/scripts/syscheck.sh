#!/bin/bash
echo "===== 系统信息 ====="
hostnamectl

echo "===== 磁盘使用 ====="
df -h

echo "===== 内存使用 ====="
free -h

echo "===== 最近登录 ====="
last -n 5

echo "===== 运行中服务 ====="
systemctl list-units --type=service --state=running

