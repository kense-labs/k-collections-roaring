import std;
import collections_roaring from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    let masks_a: u64[4] = [0, 0x00FF, 0x0FFF, 0xF0F0];
    let masks_b: u64[4] = [0, 0x0F0F, 0x03FF, 0x000F];
    for ai in 4 {
        for bi in 4 {
            var a = collections_roaring::RoaringChunk { .. };
            var b = collections_roaring::RoaringChunk { .. };
            collections_roaring::load_from_mask(masks_a[ai], a);
            collections_roaring::load_from_mask(masks_b[bi], b);
            var out = collections_roaring::RoaringChunk { .. };
            let rc = collections_roaring::intersect_bits(a, b, out);
            let exp_m = masks_a[ai] & masks_b[bi];
            let got_m = collections_roaring::to_mask(out);
            let non_empty_exp = exp_m != 0;
            let non_empty_got = out.card > 0;
            let ok = rc == 0 && got_m == exp_m && (out.dense == (out.card > 8));
            law(k, non_empty_exp, non_empty_got, ok);
            k += 1;
        }
    }
}
