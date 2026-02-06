const hre = require("hardhat");

async function main() {

  const [deployer] = await hre.ethers.getSigners();
  console.log("Deployer:", deployer.address);

  const Voting = await hre.ethers.getContractFactory("EnhancedVoting");
  const voting = await Voting.deploy();
  await voting.waitForDeployment();

  const Timelock = await hre.ethers.getContractFactory("UpgradeTimelock");
  const timelock = await Timelock.deploy(60); // 60 sec delay
  await timelock.waitForDeployment();

  const initData = Voting.interface.encodeFunctionData(
    "initialize",
    [deployer.address]
  );

  const Proxy = await hre.ethers.getContractFactory("VotingProxy");
  const proxy = await Proxy.deploy(
    await voting.getAddress(),
    await timelock.getAddress(),
    initData
  );

  await proxy.waitForDeployment();

  console.log("Logic V1:", await voting.getAddress());
  console.log("Timelock:", await timelock.getAddress());
  console.log("Proxy:", await proxy.getAddress());
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
