// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./SimplePair.sol";

contract SimpleRouter {
    function swapExactTokens(address pair, address inputToken, uint amountIn) external returns (uint) {
        return SimplePair(pair).swap(inputToken, amountIn);
    }

    function addLiquidity(address pair, uint amount0, uint amount1) external returns (uint) {
        return SimplePair(pair).addLiquidity(amount0, amount1);
    }
}
