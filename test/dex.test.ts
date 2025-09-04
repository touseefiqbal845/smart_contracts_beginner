import { expect } from "chai";
import { ethers } from "hardhat";

describe("Mini DEX", function () {
  it("Add liquidity and swap", async function () {
    const [alice] = await ethers.getSigners();

    const MyToken = await ethers.getContractFactory("MyToken");
    const mtk = await MyToken.deploy(1_000_000);
    await mtk.deployed();

    const USDC = await ethers.getContractFactory("MockUSDC");
    const usdc = await USDC.deploy(1_000_000);
    await usdc.deployed();

    const Pair = await ethers.getContractFactory("SimplePair");
    const pair = await Pair.deploy(mtk.address, usdc.address);
    await pair.deployed();

    // Add liquidity
    await mtk.approve(pair.address, 1000);
    await usdc.approve(pair.address, 1000);
    await pair.addLiquidity(1000, 1000);

    // Swap
    await mtk.approve(pair.address, 100);
    const out = await pair.swap(mtk.address, 100);

    expect(out).to.be.a("bigint"); // example assertion
  });
});
