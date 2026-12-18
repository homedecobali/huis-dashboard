# huis-dashboard (privé)

Doorgeefluik voor Home Assistant thuis. Home Assistant haalt deze repository
elke 5 minuten op (packages/dashboard_sync.yaml + sync.sh):

- `www/*` → `/config/www/`
- `packages/*.yaml` → `/config/packages/`, daarna `homeassistant.reload_all`

Alleen bestanden die hier staan en veranderd zijn worden overschreven; de vorige
versie gaat naar `/config/.huis_sync_backup/`. Geen geheimen in deze repository.
