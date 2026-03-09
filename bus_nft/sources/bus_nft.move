module bus_nft::bust_nft;

use std::debug;
use std::string::String;

const TAX_PERCENTAGE: u64 = 5;

public fun hello_world(): String {
    return b"Kowalski".to_string()
}

public fun calculate_tax(amount: u64): u64 {
    let tax_amount = (amount * TAX_PERCENTAGE) / 100;
    debug::print(&tax_amount);
    return tax_amount
}
