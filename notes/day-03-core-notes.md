# Day 3 — Storage Factory

Section 3 of the Cyfrin course, completed 2026-12-20.

- A contract can deploy other contracts: `new SimpleStorage()` inside a function creates a new contract instance on-chain; the factory keeps the list of created contract addresses.
- Inheritance: AddFiveStorage `is SimpleStorage` reuses the parent code; `override` replaces a function, and the parent function must be marked `virtual`. Overriding changes behavior without rewriting the whole contract.
- Interacting with a deployed contract from another contract needs its address and ABI (interface): cast the address to the contract type, then call functions like a local object.
- Each deployed child contract has its own storage, separate from the factory and from siblings. Same code, separate state — same lesson as Day 2.
- Reading habit extended: who can call this, what state changes, and now — what new contracts can this create, and who controls them? A public factory function lets anyone spawn contracts; harmless here, but the same pattern matters when created contracts hold assets.
- msg.sender inside a child contract call is the factory contract, not the original user. Permission checks based on msg.sender see the calling contract.
