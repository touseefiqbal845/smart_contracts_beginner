import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";

const MyTokenModule = buildModule("MyTokenModule", (m) => {
  const initialSupply = m.getParameter("initialSupply", 1000n); // 1000 tokens

  const myToken = m.contract("MyToken", [initialSupply]);

  return { myToken };
});

export default MyTokenModule;
