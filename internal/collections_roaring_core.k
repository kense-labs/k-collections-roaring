namespace collections_roaring_core;
import std;

fn popcount64(x: u64) -> i64 {
    var v = x;
    var c: i64 = 0;
    while v != 0 {
        c += (v & 1) as i64;
        v >>= 1;
    }
    return c;
}

fn mask_from_array(arr: i64[8], cnt: i64) -> u64 {
    var m: u64 = 0;
    for i in cnt {
        m |= (1 as u64) << (arr[i] as u64);
    }
    return m;
}
