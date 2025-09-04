import { ethers } from "hardhat";

async function main() {
  const [deployer] = await ethers.getSigners();
  console.log("Deploying MiniDAO with account:", deployer.address);

  // Replace with your deployed ERC20 governance token address
  const governanceTokenAddress = "YOUR_GOVERNANCE_TOKEN_ADDRESS";

  const DAO = await ethers.getContractFactory("MiniDAO");
  const dao = await DAO.deploy(governanceTokenAddress);
  await dao.deployed();

  console.log("MiniDAO deployed to:", dao.address);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
