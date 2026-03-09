module deep_dive::hello;

public fun double_amount(amount: u64): u64 { let new_amount: u64 = amount * 2; return new_amount }
