# SimpleStorage Deployment

- Network: Ethereum Sepolia Testnet (chain ID 11155111)
- Contract: `SimpleStorage`
- Contract address: `0x1FF595D7B77fcB49EF53E08Cd800ba46FE2F0279`
- Deployment transaction hash: `0x16dd5cebdc4422cec967e00f07aaee63f5810f357d785e2c8acaf8bf8e837fb2`
- Etherscan (contract): https://sepolia.etherscan.io/address/0x1ff595d7b77fcb49ef53e08cd800ba46fe2f0279
- Etherscan (deployment transaction): https://sepolia.etherscan.io/tx/0x16dd5cebdc4422cec967e00f07aaee63f5810f357d785e2c8acaf8bf8e837fb2
- Verification status: Verified on Sepolia Etherscan (matching bytecode and ABI). Also verified as an Exact Match on Sourcify, Blockscout, and Routescan.
- Compiler: solc v0.8.34+commit.80d5c536, optimizer enabled (200 runs)

## ZKsync Era Testnet deployment

- Network: ZKsync Era Testnet, chain ID 312 (note: old ZKsync Sepolia chain ID 300 was shut down on 2026-12-11; the same RPC https://sepolia.era.zksync.dev now serves chain 312)
- Contract address: `0xFfB6FE45e17F0E2db8b47E446109250522f816C9`
- Explorer: https://sepolia.explorer.zksync.io/address/0xFfB6FE45e17F0E2db8b47E446109250522f816C9
- Gas funding: bridged 0.045 ETH from Ethereum Sepolia via the ZKsync bridge (L1 tx `0x95849ae9ab2e47ca70b3b59b656a18f6a6044662766d758f917c04039f2707f7`)
- Note: deployed with standard EVM bytecode through Remix Deploy & Run + MetaMask; the ZKsync Remix plugin was not used (its compilation server was unreachable), and current ZKsync executes EVM bytecode via its interpreter.
