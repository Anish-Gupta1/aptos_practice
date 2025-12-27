module MyAddr::Signer {
    use std::signer;
    use std::debug::print;

    const E_NOT_OWNER : u64 = 0;
    const OWNER : address = @MyAddr;

    fun check_if_signer(account: signer){
        // two ways to get the addr from signer:
        //1) address_of

        assert!(signer::address_of(&account) == OWNER, E_NOT_OWNER);
        
        //2)borrow_address  .. note doenst need referencing

        let owner_addr = signer::borrow_address(&account);
        print(owner_addr);
    }

    #[test(account = @0x123)]
    #[expected_failure]
    fun test_non_signer(account : signer){
        check_if_signer(account);
    }



}