ARG NODE_VERSION=latest

FROM node:${NODE_VERSION}-bullseye

ENV DEBIAN_FRONTEND=noninteractive

# 必要なパッケージのインストール
RUN apt update && apt install -y \
    vim \
    sudo && \
    apt clean && \
    rm -rf /var/lib/apt/lists/*

RUN npm install --global pnpm

# sudoを実行可能にする
RUN usermod -aG sudo node
RUN echo 'node ALL=(ALL) NOPASSWD:ALL' >> /etc/sudoers

# 自動生成される作業ディレクトリをあらかじめ作成
RUN mkdir -p /workspaces/${localWorkspaceFolderBasename}/apps/frontend/node_modules && chown -R node:node /workspaces/${localWorkspaceFolderBasename}/apps/frontend/node_modules
RUN mkdir -p /workspaces/${localWorkspaceFolderBasename}/apps/backend/node_modules && chown -R node:node /workspaces/${localWorkspaceFolderBasename}/apps/backend/node_modules

RUN echo "alias ll='ls -la --color=auto'" >> /home/node/.bashrc

USER node
WORKDIR /workspace