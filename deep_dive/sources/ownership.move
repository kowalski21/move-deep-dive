module deep_dive::ownership;

use std::debug;
use std::string::String;
use sui::display;

public struct BusNFT has copy, drop {
    ticket_code: u64,
}

public fun owner(): BusNFT {
    let test_ticket_code = BusNFT { ticket_code: 90 };

    return test_ticket_code
}

public fun check_ticket(ticket: BusNFT): bool {
    return false
}

#[test]
fun test_owner() {
    let test_owner_ticket = owner();
    let is_valid = check_ticket(test_owner_ticket);
    let codex = test_owner_ticket.ticket_code;
    debug::print(&codex);
}
