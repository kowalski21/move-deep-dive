module deep_dive::key_ability;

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
