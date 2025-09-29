default:
  @just --list

# run tests
test:
    #!/usr/bin/env bash
    set -euo pipefail
    # Load environment variables
    set -a
    source .env
    set +a

    # Run tests
    forge test

  
# Deploy contracts
deploy-contract:
  #!/usr/bin/env bash
  set -euo pipefail
  # Load network configuration
  set -a
  source .env
  set +a

    forge script script/UniV3SwapExtensionScript.s.sol:UniV3SwapExtensionScript \
    --sig "run()" \
    --rpc-url "${CHAIN_RPC_URL}" \
    --slow \
    --broadcast \
    -vvv \
      --verify \
      --verifier ${VERIFIER} \
      --verifier-url ${VERIFIER_URL} \
      --etherscan-api-key ${ETHERSCAN_API_KEY}
