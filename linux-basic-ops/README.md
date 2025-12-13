# Linux 基础运维项目（CentOS 7）

##  项目简介

本项目基于 **VMware + CentOS 7** 环境，完整模拟企业常见 Linux 服务器基础运维场景，涵盖用户权限管理、SSH 安全加固、防火墙配置、日志管理、磁盘与进程管理以及基础自动化脚本编写。
该项目作为运维工程师入门实践，用于证明本人具备 **Linux 基础运维实操能力**。



##  项目环境

- 操作系统：CentOS Linux 7.x
- 虚拟化平台：VMware Workstation
- 登录方式：SSH Key 登录
- 网络模式：NAT / 桥接



##  一、用户与权限管理

### 1. 创建运维用户
```bash
useradd ops -m -s /bin/bash
passwd ops
```

### 2. 授予 sudo 权限
```bash
usermod -aG wheel ops
```

### 3. sudo 验证
```bash
su - ops
sudo ls /root
```

---

##  二、SSH 安全加固

### 1. SSH 密钥登录配置
- 本地生成 SSH Key
- 配置 `authorized_keys`
- 设置权限：700 / 600

### 2. 禁用密码登录
修改 `/etc/ssh/sshd_config`：
```
PasswordAuthentication no
PubkeyAuthentication yes
```

重启 SSH 服务：
```bash
systemctl restart sshd
```

---

##  三、防火墙配置（firewalld）

### 1. 启用防火墙
```bash
systemctl enable firewalld --now
```

### 2. 放行常用端口
```bash
firewall-cmd --permanent --add-service=ssh
firewall-cmd --permanent --add-port=80/tcp
firewall-cmd --reload
```

---

##  四、系统时间与 NTP 同步

```bash
timedatectl set-timezone Asia/Shanghai
yum install -y chrony
systemctl enable --now chronyd
```

---

##  五、日志管理

### 常用日志查看
```bash
tail -f /var/log/messages
journalctl -u sshd
journalctl -p err -b
```

---

##  六、磁盘管理

```bash
df -h
du -sh /var/*
mount | grep sd
fdisk -l
```

---

##  七、进程与服务管理

```bash
ps aux | grep sshd
pstree -p
systemctl status sshd
systemctl restart sshd
```

---

##  八、网络基础操作

```bash
ip addr
netstat -tulnp
ip route
```

---

##  九、Shell 自动化脚本示例

### 系统巡检脚本（syscheck.sh）
```bash
#!/bin/bash
echo "===== 系统信息 ====="
hostnamectl

echo "===== 磁盘使用 ====="
df -h

echo "===== 内存使用 ====="
free -h

echo "===== 最近登录 ====="
last -n 5
```

执行：
```bash
chmod +x syscheck.sh
./syscheck.sh
```

---

##  项目结构说明

```text
linux-basic-ops/
├── README.md
├── scripts/
│   └── syscheck.sh
├── screenshots/
│   ├── ssh-login.png
│   ├── firewall-status.png
│   └── systemctl-status.png
```

---

##  项目收获

- 熟悉 Linux 服务器基础运维流程
- 掌握 SSH 安全加固与防火墙配置
- 能独立完成日志排查、进程管理
- 具备基础 Shell 自动化能力

---

##  说明

本项目为个人学习与运维能力展示项目.

