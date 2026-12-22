// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

// Official Chainlink MockV3Aggregator, imported from the @chainlink/contracts package.
// Source: Chainlink docs guide "Local testing using a Mock contract"
// https://docs.chain.link/vrf/v2/direct-funding/examples/test-locally
// Package path: @chainlink/contracts/src/v0.8/shared/mocks/MockV3Aggregator.sol
// Why: Chainlink has no ETH/USD price feed on ZKsync Era Testnet (chain ID 312) yet,
// so I deploy this mock myself and put its address into PriceConverter.sol.
// Learning/testing only. Never use in production.
import "@chainlink/contracts/src/v0.8/shared/mocks/MockV3Aggregator.sol";
