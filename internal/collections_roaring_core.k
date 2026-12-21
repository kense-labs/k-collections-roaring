namespace collections_roaring_core;
import std;

inline fn popcount64(x_in: u64) -> i64 {
    var x = x_in;
    x = x - ((x >> 1) & 0x5555555555555555);
    x = (x & 0x3333333333333333) + ((x >> 2) & 0x3333333333333333);
    x = (x + (x >> 4)) & 0x0f0f0f0f0f0f0f0f;
    return ((x * 0x0101010101010101) >> 56) as i64;
}

inline fn mask_from_array(arr: const i64[8]&, cnt: i64) -> u64 {
    var m: u64 = 0;
    for i in cnt {
        m |= (1 as u64) << (arr[(i) & 7] as u64);
    }
    return m;
}
