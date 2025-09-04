import { HardhatUserConfig } from "hardhat/config";
import "dotenv/config";

const config: HardhatUserConfig = {
  solidity: {
    profiles: {
      default: { version: "0.8.28" },
    },
  },
  networks: {
    hardhat: {
      type: "edr-simulated", // <- mandatory in Hardhat 3
      chainId: 31337,
    },
    sepolia: {
      type: "http",          // <- mandatory in Hardhat 3
      url: process.env.SEPOLIA_RPC_URL || "",
      accounts: process.env.SEPOLIA_PRIVATE_KEY
        ? [process.env.SEPOLIA_PRIVATE_KEY]
        : [],
    },
  },
};

export default config;
