module deep_dive::store_ability;

use std::address;

public struct TicketResource has store {
    drinks: u8,
    food: u8,
}

public struct Ticket has key {
    id: UID,
    username: vector<u8>,
    is_expired: bool,
    ticket_resource: TicketResource,
}

public fun demo(owner_address: address,ctx: &mut TxContext){
    let ticket_resource = TicketResource {drinks: 8, food: 10};
    let ticket = Ticket {
        id: object::new(ctx),
        username: "SUI",
        is_expired: false, ticket_resource: ticket_resource

    };

    transfer::transfer(ticket, owner_address);
    

}


public fun demo_freeze(ctx: &mut TxContext){
    let ticket_resource = TicketResource {drinks: 8, food: 10};
    let ticket = Ticket {
        id: object::new(ctx),
        username: "SUI FREEZE",
        is_expired: false, ticket_resource: ticket_resource

    };

    transfer::freeze_object(ticket);



    

}
