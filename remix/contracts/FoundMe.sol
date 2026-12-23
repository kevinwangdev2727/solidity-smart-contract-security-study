// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {PriceConverter} from "./PriceConverter.sol";

error NotOwner();

contract FundMe {

    using PriceConverter for uint256;

    uint256 public constant MINIMUM_USD = 5e18;

    address[] public funders;
    mapping (address funder => uint256 amountFunded) public addressToAmountFunded;

    address public immutable i_owner;

    constructor(){
        i_owner = msg.sender;
    }
    
    function fund() public payable {
        require(msg.value.getConversionRate() >= MINIMUM_USD, "didn't send enough eth");
        funders.push(msg.sender);
        addressToAmountFunded[msg.sender] += msg.value;
    }

    function withdraw() public onlyOwner {
        for(uint256 funderIndex = 0; funderIndex < funders.length; funderIndex++){
            address funder = funders[funderIndex];
            addressToAmountFunded[funder] = 0;
        }
        // reset the array
        funders = new address[](0);
        // withdraw the funds
        
        // (bool callSuccess, ) = payable(msg.sender).call{value: address(this).balance}("");
        // require(callSuccess, "Call failed");

        // NOTE (difference from the video): The video captures the result as
        // (bool callSuccess, ) and then checks it with:
        // require(callSuccess, "call failed");
        // On ZKsync Era Testnet (chain ID 312), the EVM interpreter trace
        // showed the ETH transfer executed, but callSuccess returned false,
        // so that require reverted withdraw() after the funds had been sent.
        // Workaround for this testnet learning deployment only: the require
        // check is intentionally omitted above: callSuccess is not checked.
        // WARNING: On Ethereum, Sepolia, or mainnet, restore the require
        // check. An unchecked low-level call failure is dangerous because
        // the contract would continue as if the payment had succeeded.
        (bool callSuccess, ) = payable(msg.sender).call{gas: 100000, value: address(this).balance}("");
    }

    modifier onlyOwner() {
        // require(msg.sender == i_owner, "Sender is not owner!");
        if(msg.sender != i_owner) { revert NotOwner();}
        _;
    }

    receive() external payable { 
        fund();
    }

    fallback() external payable { 
        fund();
    }
    
}