import std;
import collections_roaring from "..";

fn main() {
    var a = collections_roaring::RoaringChunk { .. };
    var b = collections_roaring::RoaringChunk { .. };
    // 01: promote a to dense (>8 bits), keep b sparse (array), intersect -> sparse
    for i in 12 { assert(collections_roaring::set_bit(a, i) == 0); }
    assert(a.dense && a.card == 12);
    assert(collections_roaring::set_bit(b, 2) == 0);
    assert(collections_roaring::set_bit(b, 5) == 0);
    assert(collections_roaring::set_bit(b, 30) == 0 && !b.dense);
    var res = collections_roaring::RoaringChunk { .. };
    assert(collections_roaring::intersect_bits(a, b, res) == 0);
    assert(!res.dense && res.card == 2 && res.arr[0] == 2 && res.arr[1] == 5);

    // 02: out-of-range bit diagnostic
    let rc_oob = collections_roaring::set_bit(a, 64);
    assert(rc_oob == 1 && collections_roaring::roaring_diagnostic(rc_oob) == "bit index out of 0..63");

    // 03: disjoint intersection yields empty array container
    var c = collections_roaring::RoaringChunk { .. };
    assert(collections_roaring::set_bit(c, 50) == 0);
    assert(collections_roaring::intersect_bits(a, c, res) == 0 && res.card == 0 && !res.dense);
    // 04: clear_bit, contains_bit, union_bits, diff_bits, xor_bits, clear
    assert(collections_roaring::contains_bit(a, 5) && !collections_roaring::contains_bit(a, 50));
    assert(collections_roaring::clear_bit(a, 5) == 0 && !collections_roaring::contains_bit(a, 5) && a.card == 11);
    assert(collections_roaring::union_bits(b, c, res) == 0 && res.card == 4 && collections_roaring::contains_bit(res, 50));
    assert(collections_roaring::diff_bits(res, c, res) == 0 && res.card == 3 && !collections_roaring::contains_bit(res, 50));
    assert(collections_roaring::xor_bits(b, b, res) == 0 && res.card == 0);
    collections_roaring::clear(a);
    assert(a.card == 0 && !a.dense);
    print("E2E OK");
}
