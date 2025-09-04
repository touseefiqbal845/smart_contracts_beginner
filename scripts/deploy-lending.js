import { ethers } from "hardhat";

async function main() {
  const [deployer] = await ethers.getSigners();
  console.log("Deploying contracts with account:", deployer.address);

  const USDC = await ethers.getContractFactory("MockUSDC");
  const usdc = await USDC.deploy(1_000_000);
  await usdc.deployed();
  console.log("MockUSDC deployed to:", usdc.address);

  const Lending = await ethers.getContractFactory("MiniLending");
  const lending = await Lending.deploy(usdc.address);
  await lending.deployed();
  console.log("MiniLending deployed to:", lending.address);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
