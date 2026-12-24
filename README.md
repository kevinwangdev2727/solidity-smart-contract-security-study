# Solidity & Smart Contract Study

A personal study repository for learning blockchain, Solidity, and smart contracts from the ground up.

## Why this repository exists

I started with only play-to-earn gaming and token trading experience. This repository tracks my progress toward being able to:

- read relatively simple smart contract code on GitHub and understand it
- write, compile, and deploy smart contracts myself
- explain how the contracts I study work, in my own words

## How I am learning

### Starting point and goal

I (Kevin) started with only play-to-earn gaming and token trading experience, and no blockchain development knowledge. I decided to study so I can understand these systems for myself instead of relying on other people's explanations.

My goal is to learn blockchain, Solidity, and smart contracts from zero: to read contract code and understand it, and to write and deploy contracts myself.

### Main material

My main material is the Cyfrin Updraft full course video ["Learn Solidity Smart Contract Development | Full 2024 Cyfrin Updraft Course"](https://www.youtube.com/watch?v=1GD6m39-rM). I cover the whole video in segments, with no skipping chapters, even though parts are dated. Dated tool, UI, and network parts are patched in place from current sources and recorded in my notes.

### Method

- Video first, then recall checks from memory.
- Follow-up why/how questions to test and deepen understanding.
- Hands-on coding in Remix myself once code and tools begin.
- Deploy to testnets (Sepolia and ZKsync Era Testnet).
- Core notes per study day with only concepts actually learned, plus failures actually experienced and their fixes.

### How I use AI (Muse)

Muse is my study partner and tutor. It explains concepts technically as they appear and asks recall and angle-changing questions to test whether I actually understand them.

The course video was made in an earlier era of AI. Its Section 5, "AI Prompting," teaches writing prompts to get code snippets and answers out of a chatbot: you describe your problem in text, the chatbot guesses at an answer from that description, and you carry the answer back to your code and check whether it fits. That way of working is now outdated.

Today AI agents exist, and that changes how I can study. An agent does not have to guess from my description of a problem. It can open my actual Remix workspace and read the code I really wrote, check live chain state and transaction traces, work out why a call reverted, edit code with explanatory comments, compile it, organize my notes and commit them to GitHub, and check current documentation when the video's UI or networks are dated.

This makes learning much easier in a few concrete ways:

- Stuck points that would once have taken hours of searching — a dead testnet feed, an empty address where a contract was expected, a quirk of how an interpreter behaves — can be diagnosed quickly from real evidence: my code, the trace, and the live state of the chain.
- The dated parts of the course get patched in place. When a network, tool, or UI in the video no longer matches reality, the agent checks current documentation and live state so I learn the current way of doing the same thing instead of getting stuck on something obsolete.
- Notes and commits get organized without manual busywork, so my study time goes into understanding and coding rather than filing.

The boundaries stay the same, though. I write, run, and deploy the code myself and make the final decisions. AI output is verified against the code, transaction traces, and live network state, not trusted blindly. The agent can be wrong, and when it is, I correct it with evidence — for example, today the agent misread a bytecode pattern as a price feed address, and my own code disproved that reading. The learning goal is my own judgment, not dependence on the agent.

## Study method

- Video first, then recall checks from memory
- Cover the whole course in segments, without skipping chapters
- Switch to hands-on coding as soon as the subject turns to code and tools
- Keep core notes per study day: what each concept is, and what it is not

Main course: [Learn Solidity Smart Contract Development | Full Cyfrin Updraft Course](https://www.youtube.com/watch?v=1GD6m39-rM)

## Roadmap

- [x] Lesson 1 | Blockchain Basics
- [x] Section 2 | Remix - Simple Storage
- [x] Section 3 | Storage Factory
- [x] Section 4 | Fund Me
- [ ] Section 5 | AI Prompting
- [x] Section 6 | Foundry Simple Storage
- [x] Section 7 | Foundry Fund Me
- [x] Section 8 | HTML Fund Me
- [ ] Section 9 | Foundry Smart Contract Lottery
- [ ] Section 10 | ERC20s
- [ ] Section 11 | NFTs
- [ ] Section 12 | DeFi Stablecoin
- [ ] Section 13 | Merkle Trees and Signatures
- [ ] Section 14 | Upgradable Smart Contracts
- [ ] Section 15 | Account Abstraction
- [ ] Section 16 | Smart Contract Security
- [ ] Section 17 | Smart Contract Auditing
- [ ] Section 18 | Smart Contract Testing
- [ ] Section 19 | DeFi
- [ ] Section 20 | Governance
- [ ] Section 21 | Cross-Chain
- [ ] Section 22 | ...

## Repository structure

The repository root is the Foundry project. Local Foundry runs in WSL Ubuntu with Anvil (not Ganache). Run forge commands at the repository root (for example `forge build` and `forge test`).

```text
src/              Foundry contracts
notes/            Core notes
test/             Foundry tests
script/           Foundry deploy scripts
Makefile          Short forge commands
frontend/         HTML Fund Me front end (Section 8, next)
archive/remix/    Remix contracts (archive)
incidents/        incident notes

```

## Learning principles

- Verify before trusting: a claim is only as good as the code, trace, or live state behind it.
- Distinguish what I verified myself from what I was told.
- Unknown or unverified is not the same as fine — check it.
- Record failures and their fixes, not just successes.
