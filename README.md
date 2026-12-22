# Solidity & Smart Contract Security Study

A personal study repository for learning blockchain, Solidity, and smart contract security from the ground up.

## Why this repository exists

I started with only play-to-earn gaming and token trading experience. This repository tracks my progress toward being able to:

- read relatively simple smart contract code on GitHub and understand it
- judge for myself why an AI-found vulnerability is actually vulnerable, and what might have been missed
- analyze real chain-hacking incidents on my own
- research AI-assisted methodology for finding smart contract vulnerabilities

## Study method

- Video first, then recall checks from memory
- Cover the whole course in segments, without skipping chapters
- Switch to hands-on coding as soon as the subject turns to code and tools
- Keep core notes per study day: what each concept is, and what it is not

Main course: [Learn Solidity Smart Contract Development | Full Cyfrin Updraft Course](https://www.youtube.com/watch?v=-1GB6m39-rM)

## Roadmap

- [x] Lesson 1 | Blockchain Basics
- [x] Section 2 | Remix - Simple Storage
- [x] Section 3 | Storage Factory
- [x] Section 4 | Fund Me
- [ ] Section 5 | AI Prompting
- [ ] Section 6 | Foundry Simple Storage
- [ ] Section 7 | Foundry Fund Me
- [ ] Section 8 | HTML Fund Me
- [ ] Section 9 | Foundry Smart Contract Lottery
- [ ] Section 10 | ERC20s
- [ ] Section 11 | NFTs
- [ ] Section 12 | DeFi Stablecoin
- [ ] Section 13 | Merkle Trees and Signatures
- [ ] Section 14 | Upgradable Smart Contracts
- [ ] Section 15 | Account Abstraction
- [ ] Section 16 | Smart Contract Security
- [ ] Section 17 | Smart Contract Auditing

## Repository structure

```text
.
├── notes/        # Core notes per study day
├── contracts/    # Solidity contracts written while studying
├── test/         # Tests for the contracts above
└── incidents/    # Analyses of real hacking incidents
```

## How I judge a vulnerability candidate

For every candidate, I ask:

1. Who can call it?
2. What on-chain state is required?
3. Where does the money come from, and how does it reach the attacker?
4. What invariant is broken?
5. Can existing defenses be bypassed?
6. Is there net profit after gas, fees, and repayment, proven by a fork PoC?

If any answer is missing, it is still a hypothesis, not a confirmed vulnerability.

## Principles

- Responsible disclosure only. No mainnet exploitation.
- Proof by local or fork reproduction, never by attacking live contracts.
- A displayed status is not the underlying state. Verify the ledger, not the label.
- Unknown is not safe. Unverified is not safe.

## Contact
- Email: kevinwangbus480@gmail.com
- Facebook: https://www.facebook.com/profile.php?id=61595823099876
- Instagram: https://www.instagram.com/kevin_wang480
- Discord: fstplayer
- Telegram: https://t.me/kevin_dont_ask_why
