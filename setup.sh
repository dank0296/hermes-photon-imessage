#!/bin/bash
set -e

echo "📱 Hermes Photon iMessage Bridge Setup"
echo "======================================="
echo ""

PROJECT_DIR="${1:-$HOME/photon-imessage-bridge}"

# Get credentials
read -p "Photon Project ID: " PROJECT_ID
read -sp "Photon Project Secret: " PROJECT_SECRET
echo ""

if [ -z "$PROJECT_ID" ] || [ -z "$PROJECT_SECRET" ]; then
  echo "❌ Project ID and Secret are required."
  echo "   Get them at https://dashboard.photon.dev"
  exit 1
fi

echo ""
echo "📦 Scaffolding project..."
npx create-spectrum-project@latest "$PROJECT_DIR" \
  --providers imessage \
  --pm npm \
  -y \
  --no-git

cd "$PROJECT_DIR"
npm install dotenv

echo ""
echo "🔑 Saving credentials..."
cat > .env <<ENVEOF
PROJECT_ID=$PROJECT_ID
PROJECT_SECRET=$PROJECT_SECRET
ENVEOF
echo "📝 Installing bridge code..."
curl -sS https://raw.githubusercontent.com/dank0296/hermes-photon-imessage/main/src/bridge.ts -o src/index.ts

echo ""
echo "✅ Setup complete!"
echo ""
echo "   Start: cd $PROJECT_DIR && npm start"
echo "   Then send an iMessage to your linked number."
echo ""
echo "   ⚠️  Shared token = 1 concurrent connection per project."
echo "   For multiple machines, create separate Photon projects."