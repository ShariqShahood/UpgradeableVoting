# 🗳 Upgradeable Enhanced Voting Smart Contract

## 📌 Overview

This project implements a **secure and upgradeable Enhanced Voting Smart Contract** using the **Proxy Pattern (delegatecall)**.

The system allows the voting logic to be upgraded without losing stored data.  
Security is strengthened using:

- ✅ Proxy Pattern (Delegatecall)
- ✅ Timelock-based upgrade delay
- ✅ Guardian cancellation mechanism
- ✅ OpenZeppelin Upgradeable Contracts
- ✅ Hardhat development environment

This project satisfies the requirement of constructing an upgradeable smart contract with secure upgrade control.

---

# 🏗 System Architecture

The project contains the following smart contracts:

---

## 1️⃣ EnhancedVoting.sol (Logic Contract - V1)

Upgradeable voting logic contract.

Features:
- Add proposals (only owner)
- Vote on proposals
- Track vote counts
- Prevent double voting
- Uses:
  - `Initializable`
  - `OwnableUpgradeable`

---

## 2️⃣ EnhancedVotingV2.sol (Logic Contract - V2)

Upgraded version of the voting contract.

Adds:
- `version()` function
- Additional logic (if required)

Used to demonstrate secure upgrade functionality.

---

## 3️⃣ VotingProxy.sol (Proxy Contract)

Implements upgradeable proxy using `delegatecall`.

Responsibilities:
- Stores implementation address
- Stores admin (Timelock) address
- Forwards calls to logic contract
- Allows upgrades via admin only

All state is stored in the proxy contract.

---

## 4️⃣ UpgradeTimelock.sol (Security Contract)

Adds security to upgrade process.

Features:
- Enforces upgrade delay
- Supports guardian accounts
- Allows:
  - Schedule upgrade
  - Cancel upgrade (guardian)
  - Execute upgrade after delay

This prevents instant malicious upgrades.

---

# 🔐 Security Design

The system improves security through:

- Proxy pattern for logic separation
- Delegatecall-based execution
- Timelock delay before upgrade execution
- Guardian cancellation mechanism
- Ownership control via OpenZeppelin

Upgrade flow:

1. Admin schedules upgrade
2. Wait for timelock delay
3. Guardians may cancel during delay
4. Admin executes upgrade after delay

---

# 📂 Project Structure

```
UpgradeableVoting/
│
├── contracts/
│   ├── EnhancedVoting.sol
│   ├── EnhancedVotingV2.sol
│   ├── VotingProxy.sol
│   └── UpgradeTimelock.sol
│
├── scripts/
│   └── deploy.js
│
├── hardhat.config.js
├── package.json
└── README.md
```

---

# ⚙️ Requirements

- Node.js (v18+ recommended)
- npm
- Windows / macOS / Linux

---

# 🚀 Installation Guide (Windows)

## Step 1 — Install Dependencies

Open terminal inside project folder:

```bash
npm install
```

If dependencies are missing, run:

```bash
npm install --save-dev hardhat
npm install --save-dev @nomicfoundation/hardhat-toolbox
npm install --save-dev @openzeppelin/contracts-upgradeable
npm install ethers
```

---

## Step 2 — Compile Contracts

```bash
npx hardhat compile
```

Expected output:

```
Compiled successfully
```

---

# 🧪 Running the Project Locally

## Step 3 — Start Local Blockchain

Open Terminal 1:

```bash
npx hardhat node
```

This starts a local blockchain at:

```
http://127.0.0.1:8545
```

---

## Step 4 — Deploy Contracts

Open Terminal 2 (inside project folder):

```bash
npx hardhat run scripts/deploy.js --network localhost
```

Deployment output will show:

- Deployer address
- Logic contract address
- Proxy contract address
- Timelock contract address

---

# 🧪 Interacting with the Proxy Contract

Open Hardhat console:

```bash
npx hardhat console --network localhost
```

Attach proxy using logic ABI:

```javascript
const Voting = await ethers.getContractFactory("EnhancedVoting");
const voting = Voting.attach("PROXY_ADDRESS");
```

Add proposal:

```javascript
await voting.addProposal("Proposal 1");
```

Vote:

```javascript
await voting.vote(0);
```

Check proposal count:

```javascript
await voting.proposalsCount();
```

---

# 🔄 Upgrade Demonstration

## 1️⃣ Deploy New Logic (V2)

```javascript
const V2 = await ethers.getContractFactory("EnhancedVotingV2");
const v2 = await V2.deploy();
await v2.waitForDeployment();
```

---

## 2️⃣ Schedule Upgrade

```javascript
await timelock.scheduleUpgrade(v2Address);
```

---

## 3️⃣ Fast Forward Time (Local Only)

```javascript
await network.provider.send("evm_increaseTime", [120]);
await network.provider.send("evm_mine");
```

---

## 4️⃣ Execute Upgrade

```javascript
await timelock.executeUpgrade(proxyAddress);
```

---

## 5️⃣ Verify Upgrade

```javascript
const VotingV2 = await ethers.getContractFactory("EnhancedVotingV2");
const votingV2 = VotingV2.attach(proxyAddress);

await votingV2.version();
```

Expected result:

```
"V2"
```

State remains preserved after upgrade.

---

# ✅ Project Requirements Fulfilled

✔ Upgradeable smart contract  
✔ Proxy pattern with delegatecall  
✔ Timelock-based secure upgrade  
✔ Guardian cancellation mechanism  
✔ OpenZeppelin Initializable used  
✔ OwnableUpgradeable used  
✔ Upgrade demonstrated successfully  

---

# 🛠 Technologies Used

- Solidity ^0.8.20
- Hardhat
- Ethers.js
- OpenZeppelin Upgradeable Contracts
- Node.js

---

# 📌 Important Notes

- Hardhat test accounts are public and for local testing only.
- Do NOT use local private keys on mainnet.
- This project is intended for academic demonstration purposes.

---

# 👨‍💻 Author

Shariq Shahood  
Upgradeable Voting Smart Contract Project  
