import std;
import json_path from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k = 0;
    for len in 6 {
        var src = str("{\"a\":["); for n in len { if n > 0 { src.push(44); } format(src, n); } src.append("]}");
        for pos in 7 { for limit in 4 {
            var q = str("$.a["); format(q, pos); q.push(93);
            var out: json_path::Match[>..] = []; var p = str(""); var off = 0;
            let rc = json_path::select_nodes(src, q, limit, out, p, off);
            let hit = pos < len && limit >= 2;
            let ok = if hit { out.len == 1 && out[0].start == 6 + 2 * pos && out[0].stop == 7 + 2 * pos } else { out.len == 0 && (limit >= 2 || (rc == 2 && (if limit == 0 { p.len == 0 } else { p[..] == "/a" }))) };
            law(k, limit >= 2, rc == 0, ok); k += 1;
        } }
    }
    let cnt, rc = json_path::count_matches("{\"a\":[1,2,3]}", "$.a[*]", 4);
    law(k, true, rc == 0 && cnt == 3, json_path::is_valid_query("$.a[*]") && json_path::exists("{\"a\":[1,2,3]}", "$.a[2]", 4));
}
