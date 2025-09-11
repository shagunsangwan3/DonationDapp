# DonationDapp 💰

A simple decentralized donation application built with **Solidity**.  
This smart contract allows users to donate Ether and enables the contract owner to withdraw the collected funds.

---

## 📌 Features
- Accepts Ether donations from anyone.
- Tracks **total donations** and **individual donor contributions**.
- Owner-only withdrawal of contract balance.
- Emits events for both donations and withdrawals.
- Publicly viewable contract balance.

---

## 🛠️ Smart Contract Overview

### Functions
- **donate()**  
  Allows anyone to donate Ether (amount > 0). Updates donor records and total donations.

- **withdraw()** *(owner only)*  
  Transfers the full contract balance to the owner.

- **checkBalance()**  
  Returns the current balance of the contract.

### Events
- `Donate(address donor, uint256 amount)` – logged when a user donates.  
- `Withdrawn(uint256 amount)` – logged when the owner withdraws funds.  

---

## 🚀 Getting Started

### Prerequisites
- [Remix IDE](https://remix.ethereum.org/) or [Hardhat](https://hardhat.org/)  
- MetaMask wallet (for deployment & interaction)  
- Test ETH (if using testnet)

### Steps
1. Open the contract in **Remix IDE**.
2. Compile with Solidity version `^0.8.0`.
3. Deploy using your wallet.
4. Interact with the functions:
   - Call `donate()` and send Ether.
   - Check `checkBalance()`.
   - As the owner, call `withdraw()` to collect donations.

---

## 📂 File Structure
Donationdapp/
│── DonationApp.sol # Solidity smart contract
│── README.md # Project documentation


---

## 🔒 Security Considerations
- Only the contract owner can withdraw donations.
- No re-entrancy issues since `transfer()` is used.
- Ensure deployment is on a trusted Ethereum network.

---

## 📜 License
This project is licensed under the **MIT License**.
