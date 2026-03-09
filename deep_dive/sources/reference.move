module deep_dive::reference;

use std::debug;
use sui::display;

/// Error code for when the card is empty.
const ENoUses: u64 = 0;
/// Error code for when the card is not empty.
const EHasUses: u64 = 1;

/// Number of uses for a metro pass card.
const USES: u8 = 3;

/// A Ayalolo pass card
public struct Card { uses: u8 }
public struct Copyable has copy, drop {}

/// Purchase a metro pass card.
public fun purchase(
    /* pass a Coin */
): Card {
    Card { uses: USES }
}

public fun bus_conductor_check(card: &Card): bool { return card.uses > 0 }

public fun board_ayalolo(card: &mut Card) {
    assert!(card.uses > 0, ENoUses);
    card.uses = card.uses - 1;
}

public fun recycle_ayalolo_for_momo(card: Card): u64 {
    let Card { uses: _ } = card;
    return 20
}

#[test]
fun test_card() {
    // let mut card = purchase();
    // let is_valid = bus_conductor_check(&card);
    // debug::print(&is_valid);
    // board_ayalolo(&mut card);
    // let momo_collected = recycle_ayalolo_for_momo(card);
    // debug::print(&momo_collected);
    // debug::print(&card);
    let c = Copyable {};
    let b = c;
    // let Copyable {} = c;

    // let Card { uses: _ } = card;
}
