# Tinyproxy - Lightweight HTTP/HTTPS Proxy

A fast, small-footprint HTTP/HTTPS proxy daemon for POSIX systems. Perfect for embedded deployments and resource-constrained environments.

## Key Features

- **Small footprint**: ~2MB memory usage
- **HTTPS support**: CONNECT method for secure connections
- **Transparent proxy**: No client configuration needed
- **Reverse proxy**: Front-end for multiple websites
- **Privacy controls**: Filter/modify HTTP headers
- **Access control**: IP/subnet restrictions

## Quick Start

### Basic Configuration

```bash
# Create minimal config
cat > tinyproxy.conf << EOF
Port 8888
Listen 127.0.0.1
Timeout 600
Allow 127.0.0.1
EOF

# Run proxy
tinyproxy -d -c tinyproxy.conf
```

### Usage Examples

```bash
# Test with curl
http_proxy=127.0.0.1:8888 curl example.com

# Environment variable for all requests
export http_proxy=http://127.0.0.1:8888
export https_proxy=http://127.0.0.1:8888
```

### Advanced Configuration

```bash
# Reverse proxy example
ReversePath "/example/" "http://www.example.com/"
ReverseOnly Yes

# Access control
Allow 192.168.1.0/24
Deny 192.168.1.100

# Header modification
AddHeader "X-My-Header" "Powered by Tinyproxy"
```

## Installation

```bash
# Ubuntu/Debian
sudo apt-get install tinyproxy

# CentOS/RHEL
sudo yum install tinyproxy

# From source
git clone https://github.com/tinyproxy/tinyproxy.git
```

## Configuration

1. `make install` to install Tinyproxy.
2. Edit `/etc/tinyproxy/tinyproxy.conf` to customize settings.

   ```conf
   Port 8888
   Listen 0.0.0.0
   Timeout 1200

   #Allow 0.0.0.0

   # Explicitly allow HTTPS ports
   #ConnectPort 443
   #ConnectPort 80
   ```

3. Create a service config file:

   ```conf
    [Unit]
    Description=Tinyproxy lightweight HTTP proxy
    After=network.target

    [Service]
    Type=simple
    ExecStart=/usr/sbin/tinyproxy -d -c /etc/tinyproxy/tinyproxy.conf
    Restart=on-failure

    [Install]
    WantedBy=multi-user.target
   ```

4. `sudo systemctl daemon-reload`: Reload systemd manager configuration.
5. `sudo systemctl start tinyproxy`: Start Tinyproxy service.
6. `sudo systemctl enable tinyproxy`: Enable Tinyproxy to start on boot.

## Resources

- [Official Documentation](https://tinyproxy.github.io/)
- [GitHub Repository](https://github.com/tinyproxy/tinyproxy)
- [IRC Support](irc://irc.libera.chat/#tinyproxy)
