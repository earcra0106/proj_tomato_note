#!/bin/bash
sudo chown -R node:node /workspaces/$LOCAL_WORKSPACE_FOLDER_BASENAME/frontend/node_modules
sudo chown -R node:node /workspaces/$LOCAL_WORKSPACE_FOLDER_BASENAME/backend/node_modules

pnpm config set store-dir /workspaces/.pnpm-store

echo "Post-create script executed."