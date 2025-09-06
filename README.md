**NFTmint** 🎟️  – Simple ERC721 Project

## 📌 Overview

**NFTmint** is a basic **ERC721 NFT smart contract** built with **Solidity** and **OpenZeppelin**.
It allows the contract owner to mint NFTs and assign them to any address.

This project is created as part of my **ETHGlobal hackathon preparation** to showcase **smart contract development, testing, and deployment skills**.

---

## ⚡ Features

* ERC721-compliant NFT
* Only contract owner can mint
* Automatic token ID incrementation
* Fully tested with **Foundry** (unit tests + fuzz tests)

---

## 🛠️ Tech Stack

* **Solidity ^0.8.20**
* **OpenZeppelin Contracts**
* **Foundry (Forge + Cast)** for testing

---

## 📂 Project Structure

```
├── src
│   └── NFTmint.sol        # ERC721 contract
├── test
│   └── NFTmint.t.sol      # Unit + fuzz tests
├── foundry.toml       # Foundry config
└── README.md          # Project docs
```

---

## ✅ Tests

Run the test suite:

```bash
forge test
```

Sample tests included:

* Mint increases balance
* Only owner can mint
* Fuzz test for minting to random addresses

---

## 🚀 Deployment (Testnet)

1. Compile contract:

   ```bash
   forge build
   ```
2. Deploy to testnet (example: Sepolia):

   ```bash
   forge create src/NFTmint.sol:MyNFT --rpc-url $SEPOLIA_RPC --private-key $PRIVATE_KEY
   ```

---

## 📌 Future Improvements

* Add metadata (tokenURI) support
* Frontend integration (mint via web UI)
* Royalties for creators (EIP-2981)

//-----------------##---------------------//


# NFTmintTicket
