namespace collections_roaring;
import std;
import .internal.collections_roaring_core;

struct RoaringChunk {
    dense: bool   = false,
    card:  i64    = 0,
    arr:   i64[8] = [0; 8],
    bits:  u64    = 0,
}

inline fn roaring_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "bit index out of 0..63";
}

inline fn to_mask(c: RoaringChunk&) -> u64 {
    return if c.dense { c.bits } else { collections_roaring_core::mask_from_array(c.arr, c.card) };
}

inline fn ctz64(x_in: u64) -> i64 {
    if x_in == 0 { return 64; }
    var x = x_in;
    var n: i64 = 0;
    if (x & 0x00000000FFFFFFFF) == 0 { n += 32; x >>= 32; }
    if (x & 0x000000000000FFFF) == 0 { n += 16; x >>= 16; }
    if (x & 0x00000000000000FF) == 0 { n += 8; x >>= 8; }
    if (x & 0x000000000000000F) == 0 { n += 4; x >>= 4; }
    if (x & 0x0000000000000003) == 0 { n += 2; x >>= 2; }
    if (x & 0x0000000000000001) == 0 { n += 1; }
    return n;
}

inline fn load_from_mask(m: u64, out: RoaringChunk&) {
    let cnt = collections_roaring_core::popcount64(m);
    out.card = cnt;
    if cnt <= 8 {
        out.dense = false;
        out.bits = 0;
        var idx: i64 = 0;
        var v = m;
        while v != 0 {
            out.arr[idx & 7] = ctz64(v);
            idx += 1;
            v &= v - 1;
        }
    } else {
        out.dense = true;
        out.bits = m;
    }
}

inline fn set_bit(c: RoaringChunk&, bit: i64) -> i64 {
    if bit < 0 || bit >= 64 { return 1; }
    let m = to_mask(c) | ((1 as u64) << (bit as u64));
    load_from_mask(m, c);
    return 0;
}

inline fn intersect_bits(a: RoaringChunk&, b: RoaringChunk&, out: RoaringChunk&) -> i64 {
    let ma = to_mask(a);
    let mb = to_mask(b);
    let inter = ma & mb;
    load_from_mask(inter, out);
    return 0;
}

inline fn clear_bit(c: RoaringChunk&, bit: i64) -> i64 {
    if bit < 0 || bit >= 64 { return 1; }
    let m = to_mask(c) & ~((1 as u64) << (bit as u64));
    load_from_mask(m, c);
    return 0;
}

inline fn contains_bit(c: RoaringChunk&, bit: i64) -> bool {
    if bit < 0 || bit >= 64 { return false; }
    return ((to_mask(c) >> (bit as u64)) & 1) != 0;
}

inline fn union_bits(a: RoaringChunk&, b: RoaringChunk&, out: RoaringChunk&) -> i64 {
    load_from_mask(to_mask(a) | to_mask(b), out);
    return 0;
}

inline fn diff_bits(a: RoaringChunk&, b: RoaringChunk&, out: RoaringChunk&) -> i64 {
    load_from_mask(to_mask(a) & ~to_mask(b), out);
    return 0;
}

inline fn xor_bits(a: RoaringChunk&, b: RoaringChunk&, out: RoaringChunk&) -> i64 {
    load_from_mask(to_mask(a) ^ to_mask(b), out);
    return 0;
}

inline fn clear(c: RoaringChunk&) {
    c.dense = false;
    c.card = 0;
    c.bits = 0;
}
