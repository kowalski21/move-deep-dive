#[test_only, allow(unused_let_mut, unused_variable, unused_const, unused_use)]

module bus_nft::bus_vector_tests;

use bus_nft::bus_vector;
use std::debug;

#[error]
const EIsThree: vector<u8> = b"The value is three";

#[test]
fun test_bus_vector() {
    let n = 8;
    let mut v = bus_vector::create_vector();
    let mut sum = 0;
    let mut i = 1;
    loop {
        i = i + 1;
        // debug::print(&i);
        if (i >= n) break;
        sum = sum + i;
    };
    // debug::print(&b"Learning Move on SUI".to_string());
    // debug::print(&v);
    // assert!(v.length() == 1, 0);
    // v.push_back(85);
    // debug::print(&v);
    // v.reverse();
    // debug::print(&v);
    // assert!(v.length()== 2, 1);
    // assert!(vector::contains(&v, &88), EIsThree);
    // debug::print(&v);
    // let index = vector::borrow_mut(&mut v, 1);
    // *index = 98;
    // // vector::remove(&mut v, 1);
    // debug::print(&v);
}
