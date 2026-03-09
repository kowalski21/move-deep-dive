module bus_nft::bus_vector;

public fun create_vector(): vector<u64> {
    let mut v = vector::empty<u64>();
    v.push_back(70);
    return v
}

public fun run(x: u64): u64 {
    match (x) {
        1 => 2,
        2 => 4,
        x => x,
    }
}
