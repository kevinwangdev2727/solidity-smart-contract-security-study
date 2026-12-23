# Day 1 Core Notes — Blockchain Basics

Date: 2026-12-16 (completed 2026-12-17 with the updated Lesson 1)

## One sentence to remember

> A blockchain lets many nodes, with no central administrator, maintain the same transaction order and the same state.

```text
current state + signed transaction execution = new state
```

## 1. State and transactions

- **State** is the full set of values the network has agreed on at a point in time: balances, token supply, NFT owners, contract variables.
- A **transaction** is a signed command to change state: "Kevin sends 30 to A", "call withdraw() on this contract".
- Reading contract code, the first question is always: **what state does it change?**
- Signing moves no balance. Sender debit and recipient credit happen together when the transaction executes inside a block. Right after inclusion a fork can still displace it; confirmations/finality make reversal impractical.

## 2. Smart contracts, on-chain / off-chain

- A **smart contract** is a program deployed on-chain. It does not run continuously like a server; nodes execute and verify it when a transaction calls it.
- "Unbreakable agreement" does not mean bug-free. Vulnerable code, admin powers, or bad external data execute exactly as coded.
- **On-chain**: executed/recorded on the blockchain. Verifiable by all, slower, costs gas.
- **Off-chain**: outside the blockchain (game-server combat calculation, websites, exchange internal ledgers). Faster, but you trust the operator.
- **Hybrid contract**: on-chain code using off-chain data/computation, usually via an oracle. Correct code can still pay wrongly if server/oracle input is manipulated or stale.

## 3. Hashes and block linking

- A hash is a data **fingerprint**, not a reward. A tiny change produces a completely different hash.
- Each block includes the previous block's hash, so changing a past transaction breaks every later link.
- Hashes let you **detect** changes. Consensus decides which record is canonical.

## 4. Gas

- **gas used**: actual computation/storage work. **gas limit**: maximum allowed. **gas price**: price per unit.
- `fee ≈ gas used × gas price`. Complex contracts use more gas; congestion mainly raises gas price.
- Ordering is influenced by priority fee and block-producer choice, not gas amount alone.
- On Ethereum the base fee is burned; the priority fee goes to the validator.

## 5. Keys, addresses, signatures

```text
secret phrase → seed → derivation path → private key → public key → hash → address
```

- The secret phrase is the root that can regenerate account private keys — more critical than any single key.
- Public key is derived by elliptic-curve math (`private key × generator point`), not encryption.
- An Ethereum address is the last 20 bytes of the Keccak-256 hash of the public key.
- A signature proves the private-key holder approved the exact transaction contents (recipient, amount, nonce, fees, chain ID, call data). It does not prove real-world identity. The private key itself is never sent.

## 6. Transaction verification

Nodes do not trust the block proposer; they check directly:

1. Signature, 2. nonce, 3. balance/max fee, 4. execution against current state in block order (rule violations revert, but used gas is still paid), 5. re-execution by other nodes comparing the resulting state root.

- A **transaction hash** identifies the exact signed transaction and deduplicates propagation.
- Before inclusion, transactions wait in mempools, which differ per node. No official execution has happened.
- A block fixes the exact transaction list and order; validators execute that list from the parent state, not their own mempool order.
- A block producer may pre-execute locally to build a candidate. That is temporary calculation, not canonical state.

## 7. Block candidates and mempool

Signed transactions propagate to mempools. The producer selects a subset and order within capacity, pre-executes, and builds a header (previous hash, transaction summary, state root, gas used). Late transactions wait for later blocks.

- **Mined** = PoW candidate succeeds. **Proposed** = PoS validator publishes a block. **Minting** = issuing new tokens/NFTs, not creating a block.

## 8. Consensus

Consensus picks one transaction order and one canonical record among competing valid histories (double-spend and fork problems). It does not make invalid signatures or nonexistent balances valid.

- Fake node identities are cheap (Sybil attack), so influence is weighted by scarce resources.
- **Proof of Work**: weight = hashpower/electricity. Majority hashpower enables a 51% attack.
- **Proof of Stake**: weight = staked coins. Ethereum validators lock ETH and can be slashed.
- An attacker can build an altered record locally, but cannot get it accepted as canonical without costly resources.

## 9. UTXO vs account model

- **UTXO (Bitcoin)**: state is the set of unspent outputs; balance is their sum. UTXOs are consumed whole and new outputs (including change) are created. Example: spend from a 70 UTXO, send 40, fee 1 → recipient 40, change 29.
- **Account model (Ethereum)**: state is per-address balance, nonce, and for contracts code/storage. No change output.
- ERC-20 balances live in the token contract's storage: `balances[Kevin] = 100`.

## 10. Holding, depositing, staking

- Native coin (ETH) is an account balance recorded by the chain — not deposited into a contract.
- ERC-20 holding is a balance entry in the token contract's ledger; the contract is the ledger, not a custodian.
- Depositing into a game/DeFi contract moves tokens there; withdrawal then depends on that contract's code and permissions.
- Network PoS staking is protocol-level validator collateral. Project/DeFi staking is depositing into a project's contract — a different thing.
- A project can call an operator-controlled contract "PoS staking" and steal funds. Dangerous powers: operator-only full withdrawal, unlimited mint, proxy upgrade, pause/blacklist, excessive token approval.
- Key question: **who can move assets inside the contract, under what conditions?**

## 11. Connection to vulnerability judgment

Most exploits do not break hashes or signatures. They send formally valid transactions that cause unintended state transitions and break economic invariants.

Six questions for any candidate: 1) Who can call it? 2) What on-chain state is required? 3) Where does the money come from and how does it reach the attacker? 4) What invariant is broken? 5) Can existing defenses be bypassed? 6) Is there net profit after gas/fees/repayment, proven by a fork PoC? Missing any answer means hypothesis, not confirmed vulnerability.

## 12. L1, L2, rollups, bridges

- **L1**: base chain (Ethereum). All nodes verify; capacity-limited, gas rises under congestion.
- **L2**: scaling system on top of L1; executes many transactions on L2, records data/result summaries on L1 to borrow its security. Not the same as an arbitrary off-chain server, because L1 contracts verify state transitions or allow challenges.
- **Rollup flow**: transactions → sequencer orders → L2 execution → batch data + new state root to L1 → verification or challenge under L1 rules.
- **Sequencer** orders L2 transactions (centralization = censorship/order trust). **State root** summarizes the whole L2 state. **Data availability** = can anyone obtain batch data to verify/withdraw.
- **Optimistic rollup**: state assumed correct; anyone can submit a fraud proof during the challenge period; L1 withdrawals can wait. Trust assumption: at least one honest watcher.
- **ZK rollup**: batch submitted with a validity proof verified by an L1 contract; no challenge wait, faster withdrawals; costs are proof generation and circuit complexity.
- **Bridge**: coins do not literally cross chains. Lock/burn on one side, mint/release on the other. Canonical bridges connect to rollup rules; third-party bridges add operator trust. Locked assets concentrate in one place, making bridges hack targets.
- Core invariant: amount created/released on the destination must not exceed amount locked/burned on the source.

### Rollup evaluation terms

- **Data availability**: can anyone get the data to reconstruct/verify the batch? On L1 is strong; a committee is a trust assumption.
- **State validation**: how correctness of the new state root is checked (fraud proof vs validity proof).
- **Sequencer failure**: if it stops/censors, can users force inclusion via L1?
- **Proposer failure**: if whoever submits batches to L1 stops, can someone else submit?
- **Exit window**: guaranteed time to withdraw before a malicious upgrade takes effect.
- Stage 0/1/2 grades how much the operator must be trusted; sequencer/proposer liveness must still be checked separately.

### Multiple bridges and wrapped tokens

Locking transfers tokens to the bridge contract; they release only under its rules. Each bridge issues its own wrapped token backed only by its own collateral. If one bridge is hacked, its wrapped token loses backing; others are not directly affected. Locking a wrapped token into another bridge stacks claims on claims.

### Addresses and finality

- Same private key = same address on Ethereum and EVM L2s, but balances/state are separate per chain. Both address and network matter when sending.
- **Finality**: a block/transaction can no longer practically be reverted. Bitcoin: probabilistic (more confirmations = safer). Ethereum PoS: economic finality via validator votes and slashing risk. L2 finality is layered: sequencer acceptance is weak; batch on L1 is stronger; proof/challenge completion approaches L1 finality.

### Bridge status display vs balance

Bridge transfer is two non-atomic stages on two chains. The UI message status (Sending → Validating → Executing) is procedure state, not balance state: ETH can already be reflected at the L2 address while status still shows Sending. Displayed status is not underlying state.

## 13. Why deploy code, and why NFTs exist

- Both Bitcoin and Ethereum blocks contain transactions; the difference is what transactions can do. Bitcoin transactions mainly move UTXOs under limited scripts. Ethereum transactions can transfer ETH, deploy contracts, and call functions. Contract code is stored in the contract account's state and called by address.
- Deploying code means rules execute by public code instead of a company server: token ledgers, exchanges, lending, game rewards, voting without intermediaries. Bugs and hidden admin powers execute as coded — trust shifts from people to verifying code and authority structure.
- Fungible tokens are quantity ledgers (`balances[Kevin] = 100`). NFTs record an owner per unique item (`ownerOf[#7] = Kevin`); items are not interchangeable. Images/game data usually live off-chain; on-chain keeps ownership and metadata pointers.
- Example — MapleStory N character NFT: trading moves the `ownerOf[tokenId]` record; level/playability/account-link are judged by the game server. An NFT guarantees an ownership record, not game operation. If the server closes, the record remains but play does not.
