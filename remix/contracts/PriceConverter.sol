// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";

library PriceConverter{
    function getPrice() internal view returns (uint256){
        // NOTE (difference from the video): The video used the hardcoded
        // ETH/USD feed address 0xfEefF7c3fB57d18C5C6Cdd71e45D2D0b4F9377bF,
        // which was the Chainlink ETH/USD feed on ZKsync Sepolia (chain ID 300).
        // Chain ID 300 has shut down, and that address has no code on ZKsync
        // Era Testnet (chain ID 312), so fund() and getVersion() reverted.
        // It is replaced below with my MockV3Aggregator deployed on
        // chain ID 312. Keep this mock address for this testnet deployment.
        // Note: A missing leading hex digit points to a different, empty
        // address, so copy all 40 hex digits of this address exactly.
        AggregatorV3Interface priceFeed = AggregatorV3Interface(0x6018a510802667100f8b2d0E97b65615a8109A40);
        (, int256 price,,,) = priceFeed.latestRoundData();
        return uint256(price * 1e10);
    }

    function getConversionRate(uint256 ethAmount) internal view returns (uint256){
        uint256 ethPrice = getPrice();
        uint256 ethAmountInUsd = (ethPrice * ethAmount) / 1e18;
        return ethAmountInUsd;
    }

    function getVersion() internal view returns (uint256){
        return AggregatorV3Interface(0x6018a510802667100f8b2d0E97b65615a8109A40).version();
    }
}