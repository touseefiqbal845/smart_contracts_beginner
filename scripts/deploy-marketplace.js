import { ethers } from "hardhat";

async function main() {
  const [deployer] = await ethers.getSigners();
  console.log("Deploying NFT Marketplace with account:", deployer.address);

  // Get the contract factory
  const Marketplace = await ethers.getContractFactory("NFTMarketplace");

  // Deploy the contract
  const marketplace = await Marketplace.deploy();
  await marketplace.deployed();

  console.log("NFT Marketplace deployed to:", marketplace.address);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
