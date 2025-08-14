module MyModule::StudentWallet {

    use aptos_framework::signer;
    use aptos_framework::coin;
    use aptos_framework::aptos_coin::AptosCoin;

    /// Struct representing a student's wallet.
    struct Wallet has key, store {
        balance: u64,
    }

    /// Create a wallet for the student with zero initial balance.
    public fun create_wallet(student: &signer) {
        let wallet = Wallet { balance: 0 };
        move_to(student, wallet);
    }

    /// Deposit AptosCoins into the student's wallet.
    public fun deposit(student: &signer, amount: u64) acquires Wallet {
        let wallet = borrow_global_mut<Wallet>(signer::address_of(student));

        // Withdraw coins from student's Aptos account
        let coins = coin::withdraw<AptosCoin>(student, amount);

        // Increase wallet balance
        wallet.balance = wallet.balance + amount;

        // Just for simulation: deposit back to the same Aptos account
        coin::deposit<AptosCoin>(signer::address_of(student), coins);
    }
}
