// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract MiniLending {
    struct User {
        uint supply;
        uint borrow;
    }

    IERC20 public token; // token used for lending
    uint public totalSupply;
    uint public totalBorrow;

    uint public interestRate = 5; // 5% annual simple
    uint public collateralFactor = 75; // 75%
    mapping(address => User) public users;

    constructor(address _token) {
        token = IERC20(_token);
    }

    // Supply tokens to protocol
    function supply(uint amount) external {
        require(amount > 0, "Amount > 0");
        token.transferFrom(msg.sender, address(this), amount);
        users[msg.sender].supply += amount;
        totalSupply += amount;
    }

    // Borrow against collateral
    function borrow(uint amount) external {
        User storage user = users[msg.sender];
        uint maxBorrow = (user.supply * collateralFactor) / 100;
        require(user.borrow + amount <= maxBorrow, "Exceeds borrow limit");

        user.borrow += amount;
        totalBorrow += amount;
        token.transfer(msg.sender, amount);
    }

    // Repay borrowed tokens
    function repay(uint amount) external {
        User storage user = users[msg.sender];
        require(amount <= user.borrow, "Repay too much");
        token.transferFrom(msg.sender, address(this), amount);
        user.borrow -= amount;
        totalBorrow -= amount;
    }

    // Liquidate unhealthy positions
    function liquidate(address userAddr) external {
        User storage user = users[userAddr];
        uint healthFactor = (user.supply * collateralFactor) / 100;
        require(user.borrow > healthFactor, "Position healthy");

        token.transferFrom(msg.sender, address(this), user.borrow);
        user.supply = 0;
        user.borrow = 0;
        // Liquidator could receive a reward portion here
    }
}
