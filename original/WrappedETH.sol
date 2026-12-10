// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "@openzeppelin/contracts@5.1.0/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts@5.1.0/utils/ReentrancyGuard.sol";
import "@openzeppelin/contracts@5.1.0/utils/math/Math.sol";
import "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";

contract WrappedETH is ERC20, ReentrancyGuard {

    AggregatorV3Interface public immutable priceFeed;

    uint256 public immutable maxPriceAge;

    event Deposit(address indexed user, uint256 amount);

    event Withdrawal(address indexed user, uint256 amount);

    constructor(
        address feedAddress,
        uint256 priceMaxAge
    ) ERC20("My Wrapped Ethereum", "MWETH") {

        require(feedAddress.code.length > 0, "Invalid feed");
        require(priceMaxAge > 0, "Invalid max age");

        priceFeed = AggregatorV3Interface(feedAddress);
        maxPriceAge = priceMaxAge;
    }

    function deposit() public payable nonReentrant {
        require(msg.value > 0, "Deposit ETH first");

        _mint(msg.sender, msg.value);

        emit Deposit(msg.sender, msg.value);
    }

    receive() external payable {
        deposit();
    }

    function withdraw(uint256 amount) public nonReentrant {
        require(amount > 0, "Invalid amount");

        require(
            balanceOf(msg.sender) >= amount,
            "Insufficient MWETH"
        );

        _burn(msg.sender, amount);

        (bool success, ) = payable(msg.sender).call{
            value: amount
        }("");

        require(success, "ETH transfer failed");

        emit Withdrawal(msg.sender, amount);
    }

    function getETHPrice() public view returns (uint256) {
        (
            ,
            int256 answer,
            ,
            uint256 updatedAt,

        ) = priceFeed.latestRoundData();

        require(answer > 0, "Invalid price");

        require(
            updatedAt > 0 &&
            updatedAt <= block.timestamp,
            "Invalid timestamp"
        );

        require(
            block.timestamp - updatedAt <= maxPriceAge,
            "Stale price"
        );

        return uint256(answer);
    }

    function getWETHPrice() public view returns (uint256) {
        return getETHPrice();
    }

    function getPriceDecimals() public view returns (uint8) {
        return priceFeed.decimals();
    }

    function getUSDValue(uint256 amount)
        public view returns (uint256)
    {
        return Math.mulDiv(
            amount,
            getETHPrice(),
            1e18
        );
    }

    function getUserUSDValue(address user)
        public view returns (uint256)
    {
        return getUSDValue(balanceOf(user));
    }

    function getReserve() public view returns (uint256) {
        return address(this).balance;
    }

    function isFullyBacked() public view returns (bool) {
        return address(this).balance >= totalSupply();
    }
}
