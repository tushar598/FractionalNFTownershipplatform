module MyModule::SimpleDonation {
    use aptos_framework::signer;
    use aptos_framework::coin;
    use aptos_framework::aptos_coin::AptosCoin;

    /// Struct representing a donation pool
    struct DonationPool has store, key {
        total_donations: u64,
        owner: address,
    }

    /// Function to initialize a donation pool
    public fun initialize_pool(owner: &signer) {
        let owner_addr = signer::address_of(owner);
        let pool = DonationPool {
            total_donations: 0,
            owner: owner_addr,
        };
        move_to(owner, pool);
    }

    /// Function to donate tokens to the pool
    public fun donate(donor: &signer, pool_owner: address, amount: u64) acquires DonationPool {
        let pool = borrow_global_mut<DonationPool>(pool_owner);
        
        // Transfer tokens from donor to pool owner
        let donation = coin::withdraw<AptosCoin>(donor, amount);
        coin::deposit<AptosCoin>(pool_owner, donation);
        
        // Update total donations
        pool.total_donations = pool.total_donations + amount;
    }
}