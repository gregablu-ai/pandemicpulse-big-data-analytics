#!/bin/bash

# ============================================================
#  PANDEMIC PULSE — AVVIO AUTOMATICO
# ============================================================

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m'

log()  { echo -e "${CYAN}[$(date +%H:%M:%S)]${NC} $1"; }
ok()   { echo -e "${GREEN}✔ $1${NC}"; }
warn() { echo -e "${YELLOW}⚠ $1${NC}"; }
err()  { echo -e "${RED}✘ $1${NC}"; exit 1; }

PROJECT_DIR="$(pwd)"

echo -e "\n${BOLD}╔══════════════════════════════════════════╗"
echo -e "║        PANDEMIC PULSE — LAUNCHER         ║"
echo -e "╚══════════════════════════════════════════╝${NC}\n"

# 1. Docker Compose
log "Avvio Docker Compose..."
if docker compose up -d; then
    ok "Docker Compose avviato"
else
    err "Errore durante l'avvio di Docker Compose"
fi

log "Attesa avvio servizi (15s)..."
sleep 15

# 2. Dipendenze Python
log "Installazione dipendenze Python..."
if pip install -r requirements.txt -q; then
    ok "Dipendenze installate"
else
    err "Errore installazione requirements.txt"
fi

# Installa pyvis per la visualizzazione del grafo Neo4j
log "Installazione pyvis..."
pip install pyvis -q && ok "pyvis installato" || warn "pyvis non installato (grafo interattivo non disponibile)"

# 3. Import dati su MongoDB
log "Import dati su MongoDB (CSV → Spark → MongoDB)..."
if python3 2_spark_to_mongo.py; then
    ok "Import MongoDB completato"
else
    warn "2_spark_to_mongo.py ha restituito un errore (potrebbe già essere importato)"
fi

# 4. Neo4j Graph Analysis (background, stesso terminale)
log "Avvio Neo4j Graph Analysis in background..."
python3 8_neo4j_graph_analysis.py &
NEO4J_PID=$!
ok "Neo4j Graph Analysis avviato (PID: $NEO4J_PID)"

# 5. Kafka Consumer — nuovo terminale
log "Apertura nuovo terminale per Kafka Consumer..."
osascript -e "tell application \"Terminal\"
    activate
    do script \"echo '🔵 KAFKA CONSUMER'; cd '$PROJECT_DIR' && python3 7_kafka_consumer_adapted.py\"
end tell"
ok "Kafka Consumer → nuovo terminale aperto"
sleep 3

# 6. Kafka Producer — nuovo terminale
log "Apertura nuovo terminale per Kafka Producer..."
osascript -e "tell application \"Terminal\"
    activate
    do script \"echo '🟢 KAFKA PRODUCER'; cd '$PROJECT_DIR' && python3 6_kafka_producer_adapted.py\"
end tell"
ok "Kafka Producer → nuovo terminale aperto"

# Attendi che consumer e producer siano operativi
log "Attesa avvio Kafka Consumer/Producer (8s)..."
sleep 8

# 7. Dashboard Streamlit (foreground)
echo ""
echo -e "${BOLD}╔══════════════════════════════════════════╗"
echo -e "║           TUTTI I SERVIZI ATTIVI         ║"
echo -e "╠══════════════════════════════════════════╣"
echo -e "║  Dashboard:  http://localhost:8501       ║"
echo -e "║  Neo4j:      http://localhost:7474       ║"
echo -e "║  Username:   neo4j                       ║"
echo -e "║  Password:   pandemic_pulse_2024         ║"
echo -e "╚══════════════════════════════════════════╝${NC}\n"

log "Avvio Dashboard Streamlit..."
streamlit run 5_dashboard.py

trap "echo -e '\n${YELLOW}Chiusura in corso...${NC}'; \
      kill $NEO4J_PID 2>/dev/null; \
      docker compose down; \
      echo -e '${GREEN}Tutto spento.${NC}'" EXIT
