#!/bin/bash

# Token Sender Script Runner
# This script helps you run the Foundry token sender script

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}🚀 Token Sender Script Runner${NC}"
echo "=================================="

# Check if .env file exists
if [ ! -f ".env" ]; then
    echo -e "${YELLOW}⚠️  .env file not found!${NC}"
    echo "Please create a .env file with your configuration:"
    echo "cp env.example .env"
    echo "Then edit .env and add your PRIVATE_KEY and RPC_URL"
    exit 1
fi

# Check if addresses.csv exists
if [ ! -f "addresses.csv" ]; then
    echo -e "${RED}❌ addresses.csv file not found!${NC}"
    echo "Please create an addresses.csv file with the addresses you want to send ETH to."
    echo "Format:"
    echo "address"
    echo "0x742d35Cc6634C0532925a3b8D4C9db96C4b4d8b6"
    echo "0x1234567890123456789012345678901234567890"
    exit 1
fi

# Load environment variables
source .env

# Check if PRIVATE_KEY is set
if [ -z "$PRIVATE_KEY" ]; then
    echo -e "${RED}❌ PRIVATE_KEY not set in .env file${NC}"
    exit 1
fi

# Check if RPC_URL is set
if [ -z "$RPC_URL" ]; then
    echo -e "${YELLOW}⚠️  RPC_URL not set, using local Anvil instance${NC}"
    RPC_URL="http://localhost:8545"
fi

echo -e "${GREEN}✅ Configuration loaded successfully${NC}"
echo "RPC URL: $RPC_URL"
echo "Addresses file: addresses.csv"

# Count addresses in CSV
ADDRESS_COUNT=$(tail -n +2 addresses.csv | wc -l | tr -d ' ')
echo "Number of addresses: $ADDRESS_COUNT"

# Calculate total ETH needed
TOTAL_ETH=$(echo "scale=2; $ADDRESS_COUNT * 0.0004" | bc)
echo "Total ETH needed: $TOTAL_ETH ETH"

echo ""
echo -e "${YELLOW}⚠️  IMPORTANT: Make sure you have enough ETH in your wallet!${NC}"
echo "You need at least $TOTAL_ETH ETH + gas fees for all transactions."
echo ""

# Ask for confirmation
read -p "Do you want to proceed? (y/N): " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo -e "${YELLOW}Operation cancelled.${NC}"
    exit 0
fi

echo ""
echo -e "${GREEN}🚀 Running Token Sender Script...${NC}"
echo "=================================="

# Run the Foundry script
forge script script/TokenSender.s.sol:TokenSender \
    --rpc-url "$RPC_URL" \
    --broadcast \
    --verify

echo ""
echo -e "${GREEN}✅ Token sender script completed!${NC}"
echo "Check the output above for transaction details."
