#!/bin/bash
# ============================================
# Créer un nouveau client n8n
# Usage : ./scripts/new-client.sh nom_client
# ============================================

CLIENT_NAME=$1

if [ -z "$CLIENT_NAME" ]; then
  echo "❌ Erreur : Fournissez un nom de client"
  echo "   Usage : ./scripts/new-client.sh nom_client"
  exit 1
fi

CLIENT_DIR="clients/$CLIENT_NAME"

if [ -d "$CLIENT_DIR" ]; then
  echo "❌ Le client '$CLIENT_NAME' existe déjà."
  exit 1
fi

# Copier le template
cp -r clients/template "$CLIENT_DIR"

# Remplacer NOM_CLIENT dans le .env.example
sed -i '' "s/nom_client/$CLIENT_NAME/g" "$CLIENT_DIR/.env.example"

# Copier en .env
cp "$CLIENT_DIR/.env.example" "$CLIENT_DIR/.env"

# Générer une clé de chiffrement unique
ENCRYPTION_KEY=$(openssl rand -hex 32)
sed -i '' "s/changeme_clé_unique_par_client/$ENCRYPTION_KEY/g" "$CLIENT_DIR/.env"

echo "✅ Client '$CLIENT_NAME' créé dans $CLIENT_DIR"
echo "👉 Éditez le fichier : $CLIENT_DIR/.env"
echo "   - Définissez CLIENT_DOMAIN"
echo "   - Définissez N8N_BASIC_AUTH_PASSWORD"
echo ""
echo "🚀 Pour lancer :"
echo "   cd $CLIENT_DIR && docker compose up -d"
