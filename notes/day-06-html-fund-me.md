# Day 6 - HTML Fund Me

Cyfrin Section 8. A minimal web front end (`frontend/`) that talks to the
FundMe contract deployed on Anvil: Connect, fund, getBalance, withdraw.

## How a dApp front end works

- MetaMask injects `window.ethereum` into every web page. That object is the
  channel between the website and the wallet.
- `eth_requestAccounts` asks permission to see account addresses. Connecting
  never exposes the private key; the site can only request signatures, and
  each transaction still needs approval in the MetaMask popup.
- ethers.js pattern in every function:
  `BrowserProvider(window.ethereum)` for reading through the wallet's RPC,
  `provider.getSigner()` for the signing account, and
  `new ethers.Contract(contractAddress, abi, signer)` to call Solidity
  functions by name. The ABI is what lets ethers encode the call data.
- `fund()` sends the amount as the transaction `value` field
  (`ethers.parseEther` converts ETH to wei), not as a function argument.
- `getBalance()` needs only the provider, no signer: reads cost no gas and
  need no signature. `ethers.formatEther` converts wei back to ETH.
- After sending, `transactionResponse.wait(1)` waits for one block
  confirmation. Without it the UI would look finished while the transaction
  is still in the mempool.

## Function signatures and selectors

- A function signature is name plus argument types only:
  `fund()`, `transfer(address,uint256)`. No argument names, no spaces, no
  return types.
- The function selector is the first 4 bytes of
  `keccak256(signature)`, and it is the first 4 bytes of transaction data.
  Arguments follow, ABI-encoded in 32-byte words.
  `fund()` = `0xb60d4288`, `withdraw()` = `0x3ccfd60b` (verified with
  `cast sig`).
- Anyone can build this data and call the contract directly, without the
  website. Hiding a button is not security; the checks inside the contract
  (for example onlyOwner) are.

## What I actually hit

- fund failed before the MetaMask popup appeared, with an internal JSON-RPC
  error during `estimateGas`. Cause: MetaMask cached state from a previous
  Anvil session while the local chain had restarted. Deleting and re-adding
  the Anvil network cleared it. Clearing activity/nonce data in MetaMask
  settings fixes the same class of problem.
- Anvil log showed repeated `eth_call` reverts "didn't send enough eth" for
  selectors `0x01ffc9a7` (supportsInterface), `0x95d89b41` (symbol), and
  `0x313ce567` (decimals). MetaMask probes whether an address is a token
  contract; FundMe has none of those functions, so every probe fell into
  `fallback()`, which calls `fund()` with zero ETH and reverts. Expected
  noise, not a bug.
- withdraw from a non-owner account reverted in `estimateGas` with custom
  error `0x579610db` = `FundMe__NotOwner()`. Switching MetaMask to the
  deployer account made withdraw succeed. onlyOwner observed working from
  the front end, not just in tests.
- No dollar conversion shown for the Anvil network balance: a local chain
  token has no price feed, so MetaMask cannot display a fiat value. Normal
  for local networks.

## Security notes

- The front end is not trusted. Contract address and ABI are public, and
  the page can display anything. The signing popup — contract address,
  network, amount — is the user's last line of defense. A look-alike site
  asking to sign a different contract is the standard phishing pattern.
- Connect approval only reveals addresses. Money moves only when a
  transaction is signed.
- Anvil account keys are public. Never import them into a wallet profile
  that holds real funds, and never reuse them outside local testing.
