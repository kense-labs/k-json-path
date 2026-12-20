import std;
import json_path from "..";
fn main() {
    let src = "{\"中\":[{\"x\":null},{\"x\":2},{}]}"; var out: json_path::Match[>..] = []; var p = str(""); var off = 0;
    assert(json_path::select_nodes(src, "$.中[*].x", 3, out, p, off) == 0 && out.len == 2 && src[out[0].start..out[0].stop] == "null" && src[out[1].start..out[1].stop] == "2");
    for bad in ["", "@", "$..x", "$[01]", "$.missing[", "$[\"\\ud800\"]", "$[-1]"] { var tmp = str(""); assert(json_path::select_nodes(src, bad, 3, out, tmp, off) == 6 && out.len == 2); }
    assert(json_path::path_diagnostic(json_path::select_nodes(src, "$", 2, out, p, off)) == "depth limit" && p[..] == "/中/0" && out.len == 2);
    var again: json_path::Match[>..] = [];
    assert(json_path::select_nodes(src, "$[\"\\u4e2d\"][1].x", 3, again, p, off) == 0 && again.len == 1 && again[0].start == out[1].start);
    var s4: json_path::Match[>..] = []; assert(json_path::select_nodes("{\"x\":\"😀\"}", "$.x", 3, s4, p, off) == 0 && s4.len == 1);
    print("E2E OK");
}
