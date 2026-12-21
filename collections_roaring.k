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

inline fn load_from_mask(m: u64, out: RoaringChunk&) {
    out = RoaringChunk { .. };
    let cnt = collections_roaring_core::popcount64(m);
    out.card = cnt;
    if cnt <= 8 {
        out.dense = false;
        var idx: i64 = 0;
        for b in 64 {
            if ((m >> (b as u64)) & 1) != 0 {
                out.arr[(idx) & 7] = b;
                idx += 1;
            }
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
