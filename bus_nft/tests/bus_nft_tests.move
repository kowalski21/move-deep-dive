#[test_only, allow(unused_use, unused_let_mut)]
module bus_nft::bust_nft_tests;

use bus_nft::bus_vector::{Self, run};
use bus_nft::bust_nft;
use std::unit_test::assert_eq;

// #[test]
// fun test_hello_world() {
//     assert_eq!(bust_nft::hello_world(), b"Kowalski21".to_string());
// }

#[test]
fun test_calculate_tax() {
    assert!(bust_nft::calculate_tax(200) == 10, 1);
}
#[test]
fun check_run_test() {
    let mut result = 2;
    assert!(run(result) == 4, 0)
}
