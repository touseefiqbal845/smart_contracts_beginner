import { ethers } from "hardhat";

async function main() {
  const [deployer] = await ethers.getSigners();
  console.log("Deploying contracts with account:", deployer.address);

  const USDC = await ethers.getContractFactory("MockUSDC");
  const usdc = await USDC.deploy(1_000_000);
  await usdc.deployed();
  console.log("MockUSDC deployed to:", usdc.address);

  const Pair = await ethers.getContractFactory("SimplePair");
  const pair = await Pair.deploy("YOUR_MTK_ADDRESS_HERE", usdc.address);
  await pair.deployed();
  console.log("SimplePair deployed to:", pair.address);

  const Router = await ethers.getContractFactory("SimpleRouter");
  const router = await Router.deploy();
  await router.deployed();
  console.log("Router deployed to:", router.address);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
