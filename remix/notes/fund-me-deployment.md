# Fund Me Deployment

- **Course section:** Cyfrin Section 4 - Fund Me
- **Network:** ZKsync Era Testnet
- **Chain ID:** 312
- **Price feed:** Self-deployed `MockV3Aggregator` (official Chainlink mock), because there is no Chainlink ETH/USD feed on ZKsync Era Testnet (chain 312) yet. The ZKsync Sepolia (chain 300) feed from the course video is empty on chain 312.
- **MockV3Aggregator address used in `PriceConverter.sol`:** `0x6018a510802667100f8b2d0E97b65615a8109A40`
- **Mock constructor arguments:** decimals `8`, initial answer `200000000000` ($2,000 with 8 decimals)
- **FundMe contract:** `remix/contracts/FoundMe.sol` (contract name `FundMe`), using `remix/contracts/PriceConverter.sol` and `remix/contracts/MockV3Aggregator.sol`
- **Final FundMe address:** Not recorded in the workspace or terminal, so it is not listed here rather than guessed.

## Notes

- The mock feed is for testnet learning only. Never use a mock price feed in production, because anyone who controls it can set the price.
- On Sepolia, the real Chainlink ETH/USD feed is `0x694AA1769357215DE4FAC081bf1f309aDC325306`.
- Restore the `require(callSuccess)` check in `withdraw()` on Sepolia/mainnet; omitting it was a chain 312 testnet workaround (see `remix/notes/day-04-core-notes.md`).
