cd ~/DGKS-Token
nano dgks-airdrop.sh

#!/usr/bin/env bash
set -euo pipefail

# Configuración básica
RPC_URL="https://api.devnet.solana.com"
TREASURY_KEYPAIR="$HOME/.config/solana/treasury.json"
TOKEN_MINT="BvovX18p8c86ftT6ny8VmnqshdsMb53JgE3tr5FUk7wX"

echo "=== DGKS Airdrop Script (devnet) ==="
echo "RPC URL:        $RPC_URL"
echo "Treasury:       $TREASURY_KEYPAIR"
echo "Token (DGKS):   $TOKEN_MINT"
echo

# Lista de wallets y montos (en unidades de token, sin decimales extra)
# Formato: "WALLET MONTO"
RECIPIENTS=(
  "GRCcrmfGM8r47GceFYWj9zz2JHQGTrbWvYqpxVhudy6x 1000000"
  # Añade más líneas aquí:
  # "otraAddress1 500000"
  # "otraAddress2 250000"
)

# Asegurar que estamos en devnet y con la tesorería
solana config set --url "$RPC_URL" >/dev/null
solana config set --keypair "$TREASURY_KEYPAIR" >/dev/null

echo "Saldo DGKS de la tesorería antes del airdrop:"
spl-token accounts --owner "$(solana address)"
echo

for entry in "${RECIPIENTS[@]}"; do
  WALLET=$(echo "$entry" | awk '{print $1}')
  AMOUNT=$(echo "$entry" | awk '{print $2}')

  echo ">> Enviando $AMOUNT DGKS a $WALLET ..."
  spl-token transfer \
    "$TOKEN_MINT" \
    "$AMOUNT" \
    "$WALLET" \
    --allow-unfunded-recipient \
    --fund-recipient
  echo
done

echo "=== Airdrop completado ==="
echo "Saldo DGKS de la tesorería después del airdrop:"
spl-token accounts --owner "$(solana address)"
