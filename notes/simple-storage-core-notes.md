# Simple Storage — Core Notes

- A contract is data: the deployment transaction carries code bytes; the code is stored in state at an address and executed by every node's EVM when called. It does not run continuously like a server.
- Code and storage are separate: code is the instructions; state variable values live in the contract's storage. The same code deployed twice means the same code, separate storage, and different addresses (the address derives from the deployer address + nonce).
- Reading a function: who can call it, and what state does it change? A public function is a vulnerability only when the state it changes controls asset movement (e.g. balances, owner). `store()` changing `myFavoriteNumber` harms no one because no assets are attached.
- Failed transactions still pay gas: nodes did the computation; free execution would allow DoS. The gas limit is a ceiling; only gas used is charged. Out-of-gas consumes the full limit.
- Chain upgrades can change gas costs: Sepolia's Glamsterdam upgrade (EIP-8037) raised code deposit to 1,530 gas/byte, so a 3,000,000 limit that worked in the course video failed; ~5,000,000 worked.
- "Verified" on an explorer only proves the published source compiles to the on-chain bytecode. It does not mean the code is safe.
- Each chain has its own ledger and explorer: Sepolia contracts on Sepolia Etherscan, ZKsync contracts on the ZKsync explorer. The same address on different chains means different state.
- Testnet balances can show $0 in MetaMask's aggregate view while the ETH amount is present; displayed status is not underlying state.
- L2 deployment flow: bridge assets first for gas, switch network, deploy the same way as L1.
