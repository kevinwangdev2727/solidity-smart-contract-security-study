-include .env

.PHONY: all build test coverage snapshot format clean anvil deploy deploy-sepolia fund withdraw install

all: build

build:
	forge build

test:
	forge test

coverage:
	forge coverage

snapshot:
	forge snapshot

format:
	forge fmt

clean:
	forge clean

anvil:
	anvil

install:
	forge install foundry-rs/forge-std
	forge install smartcontractkit/chainlink-brownie-contracts
	forge install Cyfrin/foundry-devops

# Local Anvil deployment. Uses the encrypted keystore account "defaultKey".
deploy:
	forge script script/DeployFundMe.s.sol:DeployFundMe --rpc-url $(ANVIL_RPC_URL) --account defaultKey --broadcast

# Sepolia deployment with Etherscan verification.
# SEPOLIA_RPC_URL and ETHERSCAN_API_KEY come from .env (never committed).
deploy-sepolia:
	forge script script/DeployFundMe.s.sol:DeployFundMe --rpc-url $(SEPOLIA_RPC_URL) --account sepoliaKey --broadcast --verify --etherscan-api-key $(ETHERSCAN_API_KEY) -vvvv

# Interaction scripts read the most recent deployment from broadcast/
# via foundry-devops, so no contract address is hardcoded.
fund:
	forge script script/Interactions.s.sol:FundFundMe --rpc-url $(ANVIL_RPC_URL) --account defaultKey --broadcast

withdraw:
	forge script script/Interactions.s.sol:WithdrawFundMe --rpc-url $(ANVIL_RPC_URL) --account defaultKey --broadcast
