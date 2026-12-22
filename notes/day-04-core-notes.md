# Day 4 - Fund Me

Cyfrin Section 4: Fund Me.

## Concepts learned

- **Oracle problem:** Contracts only see on-chain data. Off-chain data, such as the ETH/USD price, needs a supplier, and a single supplier is a centralization point. A hybrid contract combines on-chain code with off-chain data supplied through an oracle.
- **Chainlink:** Independent oracle nodes supply the data. The nodes are not exchanges; exchanges are where prices originate, and nodes aggregate data from multiple exchanges and other providers. Aggregation uses the median, and LINK fees/rewards plus staking and slashing provide incentives. Limits remain: nodes could collude, and a price can go stale. Trust is distributed, not eliminated.
- **PriceConverter library:** Internal library functions are inlined into the FundMe bytecode, so they get no buttons in Remix. Buttons appear only for FundMe public/external functions in its ABI. The library `getVersion` has no button unless FundMe exposes a wrapper for it. The buttons shown in the video at 7:13-7:16 were FundMe functions.
- **FundMe state and access control:** `msg.sender` identifies the caller. The `addressToAmountFunded` mapping records how much each address funded, and the `funders` array lists funders. `MINIMUM_USD` is a constant, `i_owner` is immutable and set in the constructor, and the `onlyOwner` modifier guards owner-only functions. A custom error such as `NotOwner()` is cheaper than a `require` with a string message.
- **Constant vs immutable:** A constant is fixed at compile time in the code (`MINIMUM_USD`), while an immutable is set once in the constructor at deployment (`i_owner`). Neither can change afterward, and both are cheaper to read. Because the owner is immutable, it cannot be swapped later.
- **transfer / send / call:** `transfer` forwards 2300 gas and reverts automatically on failure. `send` forwards 2300 gas and returns `false` on failure. `call` forwards chosen or all gas and returns `false` on failure. `send` and `call` therefore require checking the return value and reverting manually. On failure, the ETH does not leave, but earlier state changes are not rolled back unless the transaction reverts.
- **receive() vs fallback():** `receive()` handles ETH sent with no data. `fallback()` handles calls to unknown functions or ETH sent with data. FundMe routes plain sends into `fund()` through `receive()`/`fallback()`, so a plain MetaMask send deposits and is recorded via `receive()` -> `fund()`.
- **Reentrancy:** A `call` to a recipient contract runs its `receive()`/`fallback()` before the caller finishes. If balances are zeroed only after the call, an attacker can re-enter `withdraw()` repeatedly. The fix is checks-effects-interactions: update state first and transfer last. FundMe zeroes the funders before the call.
- **Unbounded funders array:** The `funders` array grows without bound, so the withdraw loop costs more gas over time and can eventually cause a denial of service. The `cheaperWithdraw` idea caches the array length to save gas.
- **Verification polling timeouts:** Etherscan/Routescan verification polling timeout warnings do not mean deployment or verification failed. Check the Contract Verification plugin's Receipts for an Exact Match, and do not redeploy.

## Failures I actually hit and fixes

- **`getVersion()` reverted:** The hardcoded feed `0xa516...a1D0` had no code on Sepolia/zkSync. The correct Sepolia ETH/USD feed is `0x694AA1769357215DE4FAC081bf1f309aDC325306`. Remix VM has no Chainlink feed, so a revert there is expected. Increasing gas does not fix calling an empty address.
- **`fund()` reverted on zkSync:** The video's feed `0xfEefF7c3fB57d18C5C6Cdd71e45D2D0b4F9377bF` was the ZKsync Sepolia (chain 300) feed. Chain 300 shut down on 2026-12-11, and that address is empty on ZKsync Era Testnet (chain 312). There is no Chainlink ETH/USD feed on chain 312 yet. Fix: deploy `MockV3Aggregator` myself (the official Chainlink mock via the `@chainlink/contracts` import, with the source commented in the file), with 8 decimals and an initial answer of `200000000000` ($2,000), and put the mock address in PriceConverter's `getPrice`/`getVersion`. An import-only file is normal; the import pulls in the official code.
- **Address copy error:** The mock address in `getPrice` was missing a leading `e` (39 hex digits), which pointed to a different, empty address. Copy all 40 hex digits exactly, and both places must match.
- **`withdraw()` reverted with 0.01 ETH in the Value field:** `withdraw()` is not payable, so attaching ETH reverts. Set the Remix Value field to 0.
- **`withdraw()` reverted on zkSync chain 312 even with Value 0:** The trace showed the ETH transfer executed, but `callSuccess` returned `false` in the EVM interpreter, so `require(callSuccess)` reverted after sending. Workaround for testnet learning: omit the `require`, commented in the code. Restore the `require` on Sepolia/mainnet, because an unchecked call failure is dangerous. Passing explicit gas in the `call` did not fix it. Separately, an unconditional `revert();` accidentally left at the end of `withdraw()` always cancels the transaction; it was removed.
- **Contract balance display not updating after a plain MetaMask send:** The on-chain record was correct (`addressToAmountFunded` was exact); the Remix balance display only refreshes on its own transactions, and a failed withdraw transaction forced a refresh. Displayed status is not the same as the underlying ledger state.
- **Muse mistakes corrected by Kevin:** Muse claimed a bytecode byte-pattern was a feed address (it was coincidental bytes, not in the code), and claimed the deployed contract was an old `transfer` version missing `getVersion` (FundMe has no `getVersion`; it is internal to the library). Lesson: check the source code and the trace before concluding.

## Security lens

- If `onlyOwner` is missing on `withdraw()`, anyone can drain the contract. The constructor's `msg.sender` decides who the owner is.
- An unchecked `send`/`call` return value causes a state/money mismatch.
- Oracle manipulation and stale prices are risks, and using a mock feed in production would let anyone set the price.
- Reentrancy depends on ordering: state changes before external calls. An unbounded loop over funders is a denial-of-service risk.
