# Wrapped Ethereum (MWETH)

This project implements an ERC-20 token backed by ETH at a 1:1 ratio. It also uses a Chainlink price feed to retrieve the ETH/USD price.

### Features

- Deposit ETH and mint an equivalent amount of MWETH.
- Burn MWETH and withdraw the equivalent amount of ETH.
- Read the ETH/USD price using Chainlink.
- Check the contract's ETH reserves and token backing.
- Reentrancy protection.

### Deployment

Deploy the contract on Ethereum Sepolia using the Chainlink ETH/USD price feed and a maximum acceptable price age in seconds.

### Testing in Remix

1. Deploy WrappedETH.
2. Deposit 1 ETH.
3. Verify the MWETH balance using `balanceOf()`.
4. Withdraw `500000000000000000` units of MWETH (0.5 MWETH).
5. Verify the remaining token balance and contract reserve.
6. Check `isFullyBacked()`.

### Expected Results

| Action | MWETH Balance | ETH Reserve |
|---|---:|---:|
| Initial deployment | 0 | 0 |
| Deposit 1 ETH | 1 | 1 ETH |
| Withdraw 0.5 MWETH | 0.5 | 0.5 ETH |

### Conclusion

MWETH represents deposited ETH in ERC-20 form. The Chainlink price feed provides price information but does not affect the 1:1 wrapping and unwrapping ratio.
