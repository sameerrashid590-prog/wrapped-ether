# Wrapped Ether

## Recovered assignment

The post-deployment walkthrough identifies the two-argument constructor, price freshness checks and reserve getters. The contract below joins its function blocks with the pragma from the lesson. A bytecode match has not been established.

[Open the recovered files](./original/)

## Earlier upload and practice files

The notes below accompanied the earlier upload. Files elsewhere in this repository include reconstructed practice examples.

## Earlier Sepolia exercise

The original assignment covered depositing ETH to mint wrapped tokens, burning them to withdraw ETH, and reading a Chainlink price feed. The session recorded a Sepolia deployment and matching balances. [Recorded contract address](https://sepolia.etherscan.io/address/0xc2501f1154b7347a9e7cce061058b691d8b01fee)

## Separate practice implementation

The later WrappedEther.sol example covers wrapping and unwrapping only. It has no price-feed integration. Its source has not been matched to the deployed bytecode.

Deposit 0.1 local ETH. balanceOf should rise by 1e17 units. Transfer half the tokens to a second account. From that account withdraw 5e16 units. Token holders redeem ETH directly at a 1:1 ratio.

## Origin

Reconstructed practice assignment prepared from the bootcamp topic list. This version has no recorded testnet deployment.

## Build

From this folder run `npm install` and `forge build` with Node.js and Foundry installed. Use a local chain for practice.
