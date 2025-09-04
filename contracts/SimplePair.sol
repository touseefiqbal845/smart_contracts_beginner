// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract SimplePair is ERC20 {
    IERC20 public token0;
    IERC20 public token1;
    uint112 private reserve0;
    uint112 private reserve1;

    constructor(address _token0, address _token1) ERC20("LP Token", "LPT") {
        token0 = IERC20(_token0);
        token1 = IERC20(_token1);
    }

    function addLiquidity(uint amount0, uint amount1) external returns (uint liquidity) {
        token0.transferFrom(msg.sender, address(this), amount0);
        token1.transferFrom(msg.sender, address(this), amount1);

        reserve0 += uint112(amount0);
        reserve1 += uint112(amount1);

        liquidity = sqrt(amount0 * amount1);
        _mint(msg.sender, liquidity);
    }

    function swap(address inputToken, uint amountIn) external returns (uint amountOut) {
        require(amountIn > 0, "Invalid input");

        if (inputToken == address(token0)) {
            token0.transferFrom(msg.sender, address(this), amountIn);
            uint newReserve0 = reserve0 + uint112(amountIn);
            uint k = uint(reserve0) * uint(reserve1);
            uint newReserve1 = k / newReserve0;
            amountOut = reserve1 - uint112(newReserve1);

            reserve0 = uint112(newReserve0);
            reserve1 = uint112(newReserve1);

            token1.transfer(msg.sender, amountOut);
        } else {
            token1.transferFrom(msg.sender, address(this), amountIn);
            uint newReserve1 = reserve1 + uint112(amountIn);
            uint k = uint(reserve0) * uint(reserve1);
            uint newReserve0 = k / newReserve1;
            amountOut = reserve0 - uint112(newReserve0);

            reserve0 = uint112(newReserve0);
            reserve1 = uint112(newReserve1);

            token0.transfer(msg.sender, amountOut);
        }
    }

    function sqrt(uint y) internal pure returns (uint z) {
        if (y > 3) {
            z = y;
            uint x = y / 2 + 1;
            while (x < z) {
                z = x;
                x = (y / x + x) / 2;
            }
        } else if (y != 0) z = 1;
    }
}
