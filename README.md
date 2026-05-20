# n8nStarter

Projet de démarrage pour les workflows n8n.

## Structure du projet

```
n8nStarter/
├── workflows/
│   ├── active/      # Workflows en production
│   ├── draft/       # Workflows en cours de développement
│   └── archive/     # Workflows archivés / dépréciés
├── credentials/     # Templates de credentials (sans données sensibles)
├── docs/            # Documentation des workflows
├── scripts/         # Scripts utilitaires
├── .env.example     # Exemple de configuration (copier en .env)
└── README.md
```

## Démarrage rapide

1. Copier le fichier de configuration :
   ```bash
   cp .env.example .env
   ```

2. Remplir les valeurs dans `.env`

3. Lancer n8n :
   ```bash
   n8n start
   ```

## Conventions de nommage des workflows

- Préfixer par domaine : `email_`, `crm_`, `slack_`, etc.
- Utiliser des underscores : `email_welcome_sequence.json`
- Versionner si besoin : `email_welcome_v2.json`
