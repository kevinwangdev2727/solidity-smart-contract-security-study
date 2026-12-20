# Day 2 — Remix Simple Storage: Failures and Fixes

Section 2 of the Cyfrin course, completed 2026-12-20. The course video is from 2024; most problems below came from the environment changing since then, not from code mistakes.

## What failed, why, and the fix

**1. Sepolia faucet would not give ETH**
Chainlink faucet required holding 1 LINK on mainnet. Fix: used Terra Faucet (0.005 Sepolia ETH/day, no mainnet balance needed). Lesson: never buy mainnet assets to get testnet funds; check faucet conditions first.

**2. First two deployments failed out of gas**
Remix gas limit 3,000,000, both transactions consumed the full limit and still paid ~0.0045 ETH each. Cause: Sepolia's Glamsterdam upgrade (EIP-8037, activated 2026-10-06) raised code deposit cost from 200 to 1,530 gas/byte, so the video-era limit no longer fits a ~2,284-byte contract. Fix: raise limit to ~5,000,000; limit is a ceiling, only gas used is charged. Lesson: failed transactions still pay for computation done; dated gas assumptions break.

**3. "Etherscan verification skipped" warning after successful deployment**
Deployment succeeded; only source verification was skipped because no API key was set. Fix: created a free Etherscan API key, and verified via Etherscan's Verify and Publish form (Exact Match). Also verified on Sourcify, Blockscout, Routescan. Lesson: deployment success and source verification are separate steps; "verified" only proves source matches bytecode, not that code is safe. Never put API keys in chat or GitHub.

**4. Remix UI did not match instructions**
No "Injected Provider" option; MetaMask is under Browser Extension. Settings gear is top-right, not bottom-left. Fix: checked current Remix docs. Lesson: verify current UI before following any guide, including AI instructions.

**5. Deployed contract disappeared from Remix**
Reopening Remix clears the deployed list. Fix: Deploy & Run, select contract, paste address into "At Address". The contract lives on-chain, not in the Remix session.

**6. Chainlist could not add zkSync Sepolia**
Error "Unable to connect... update RPC", and MetaMask rejected the RPC saying chain ID differs (312). Cause: ZKsync Sepolia (chain ID 300) was shut down 2026-12-11 and replaced by ZKsync Era Testnet (chain ID 312); the same RPC https://sepolia.era.zksync.dev now serves 312. Fix: delete the old 300 entry, add chain 312 manually. Old balances/history do not carry over.

**7. Bridged ETH showed $0 in MetaMask**
Bridged 0.045 ETH from Sepolia; aggregate balance showed $0.00 but the token list showed 0.0451 ETH. Cause: aggregate view excludes testnets / no price feed. Verified real balance via RPC eth_getBalance and bridge logs (chainId 312). Lesson: displayed status is not underlying state; check the ledger.

**8. ZKsync Remix plugin error**
"Failed to fetch solidity versions from the compilation server" (plugin v0.7.1 ALPHA, server unreachable). Fix: skipped the plugin; current ZKsync executes standard EVM bytecode via its interpreter, so deployed through normal Deploy & Run + MetaMask on chain 312. Lesson: video-era tooling may be dead; the underlying flow (bridge for gas, switch network, deploy) is unchanged.

**9. zkSync contract not on Etherscan**
Each chain has its own ledger and explorer. ZKsync contract 0xFfB6FE45e17F0E2db8b47E446109250522f816C9 is on https://sepolia.explorer.zksync.io. Confirmed code exists via eth_getCode.

## Concepts confirmed by doing

- A contract is data stored in state at an address; every node's EVM executes it when called. It does not run continuously.
- Code and storage are separate; same code twice = different addresses (deployer + nonce) and separate storage.
- A public function is a vulnerability only when the state it changes controls asset movement. store() is harmless because myFavoriteNumber is attached to no assets.
- Reading habit: who can call this, and what state changes?
- If a chain dies, token records remain but value goes to zero; value comes from the chain continuing to operate and being recognized.
