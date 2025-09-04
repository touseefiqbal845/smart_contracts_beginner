import { ethers } from "hardhat";

async function main() {
  const [deployer] = await ethers.getSigners();
  console.log("Deploying CrossChainBridge with account:", deployer.address);

  // Replace with your deployed ERC20 token address
  const originalTokenAddress = "YOUR_SOURCE_TOKEN_ADDRESS";

  const Bridge = await ethers.getContractFactory("CrossChainBridge");
  const bridge = await Bridge.deploy(originalTokenAddress, "WrappedToken", "wTKN");
  await bridge.deployed();

  console.log("CrossChainBridge deployed to:", bridge.address);
  console.log("WrappedToken deployed to:", await bridge.wrappedToken());
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
