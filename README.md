
# 📚 Stacks Wallet Simulator for Students

## 📝 Description

This Move smart contract is designed as a **simple Aptos-based wallet simulation for students**.
It allows each student to:

* **Create a personal wallet**.
* **Deposit AptosCoins** into their simulated wallet balance.

The contract is purely educational — it does **not** store or transfer actual funds permanently, making it safe for learning and experimentation.

---

## 🎯 Vision

The vision of this project is to **introduce students to blockchain wallets and smart contracts** in a secure, simulation-based environment.
By interacting with this contract, students can:

* Understand wallet creation.
* Learn how deposits are recorded.
* Explore Move programming basics on the Aptos blockchain.

---

## 🚀 Future Scope

Planned enhancements include:

1. **Withdraw function** – Allow students to withdraw simulated funds.
2. **Peer-to-peer transfers** – Enable sending simulated coins between student wallets.
3. **Transaction history** – Store and view deposit/transfer logs.
4. **Gamified learning** – Reward students with tokens for completing blockchain learning challenges.
5. **Web-based UI** – A front-end dashboard for interacting with the contract.

---

## 📜 Contract Details

* **Blockchain:** Aptos
* **Language:** Move
* **Module Name:** `MyModule::StudentWallet`
* **Deployment Address:** ` 0xd3b6e1da6dfaea607c54c509bfa828a204d1598005db06fe538ef9423cb56c93` 
<img width="1920" height="1080" alt="Screenshot (17)" src="https://github.com/user-attachments/assets/85958391-f76a-4133-aae3-990489eae22c" />

---

## 🛠 Functions

1. **`create_wallet(student: &signer)`**
   Creates a new wallet for the student with an initial balance of `0`.

2. **`deposit(student: &signer, amount: u64)`**
   Simulates depositing AptosCoins into the student’s wallet by increasing the wallet’s balance and returning coins to the same account (for safe simulation).

