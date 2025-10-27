FROM debian:bookworm-slim


LABEL org.opencountainers.image.title="sysadmin"
LABEL org.opencountainers.image.description="Debian-based sysadmin toolbox with useful CLIs, lsof/strance, and a timestamped prompted."
LABEL org.opencountainers.image.authors="tmtinktink"
LABEL org.opencountainers.image.licenses="MIT"


ENV LANG=C.UTF-8 \
    LC_ALL=C.UTF-8 \
    DEBIAN_FRONTEND=noninteractive


## Install sysadmin packages
RUN set -eux; \
    apt-get update; \
    apt-get install -y --no-install-recommends \
        bash \
        sudo \
        ca-certificates \
        apt-transport-https \
        gnupg \
        curl \
        wget \
        iproute2 \
        procps \
        coreutils \
        findutils \
        grep \
        sed \
        gawk \
        less \
        vim-tiny \
        tar \
        unzip \
        zip \
        jq \
        openssh-client \
        git \
        rsync \
        python3 \
        python3-pip \
        lsof \
        strace \
        iputils-ping \
        dnsutils \
        netcat-openbsd \
        psmisc \
        file \
        tree \
        openssl \
        tzdata \
        tcpdump \
        ethtool \
        whois \
        traceroute \
        tmux \
        htop \
        ncdu \
        ripgrep \
        fd-find \
        sshpass \
        uuid-runtime; \
    rm -rf /var/lib/apt/lists/*
 

## Install yaml processing: GO Binary
RUN set -eux; \
    YQ_VER=4.44.3; \
    ARCH="$(dpkg --print-architecture)"; \
    case "$ARCH" in \
      amd64)  YQ_ARCH=amd64 ;; \
      arm64)  YQ_ARCH=arm64 ;; \
      armhf)  YQ_ARCH=arm   ;; \
      i386)   YQ_ARCH=386   ;; \
      *) echo "Unsupported architecture: $ARCH" && exit 1 ;; \
    esac; \
    wget -q -O /usr/local/bin/yq \
      "https://github.com/mikefarah/yq/releases/download/v${YQ_VER}/yq_linux_${YQ_ARCH}"; \
    chmod +x /usr/local/bin/yq; \
    yq --version


## Create non root-user
RUN set -eux; \
    groupadd -g 1000 sysadmin; \
    useradd -m -u 1000 -g 1000 -s /bin/bash sysadmin; \
    usermod -aG sudo sysadmin; \
    echo "sysadmin ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/99-sysadmin-nopasswd; \
    chmod 0440 /etc/sudoers.d/99-sysadmin-nopasswd


# Timestamped & colorized prompt
RUN set -eux; \
  cat >> /home/sysadmin/.bashrc <<-'EOF'
# ----- custom prompt -----
# \D{%F %T} = YYYY-MM-DD HH:MM:SS (container local time)
# Colors: green for time, blue for user/host
PS1='\[\e[32m\][\D{%F %T}]\[\e[0m\] \[\e[34m\]\u@\h\[\e[0m\]:\w\$ '
export PAGER=less
export LESS='-R'
EOF

# Make user owner
RUN chown sysadmin:sysadmin /home/sysadmin/.bashrc


## Timezone for container
ENV TZ=America/Chicago
RUN set -eux; \
    ln -snf /usr/share/zoneinfo/$TZ /etc/localtime; \
    echo $TZ > /etc/Timezone


## Mount Points for state/config
RUN mkdir -p /data /home/sysadmin/config && \
    chown -R sysadmin:sysadmin /data /home/sysadmin/config
VOLUME ["/data"]


WORKDIR /home/sysadmin
USER sysadmin
CMD ["bash"]
