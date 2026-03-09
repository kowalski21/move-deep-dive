module deep_dive::hello_address;

use std::string::{Self, String};
use sui::address::{Self, to_u256 as gh_function, to_string as gh_string};

public fun main() {
    let slush_wallet_address: address = @0x1;
    let converted_wallet_address: u256 = gh_function(slush_wallet_address);
    let address_string: String = gh_string(slush_wallet_address);
}
