namespace json_path;
import std;
import .internal.tree;
struct Match { start: i64, stop: i64 }
inline fn path_diagnostic(rc: i64) -> const u8[:] { if rc == 6 { return "invalid selector"; } return tree::message(rc); }
fn initial(c: u8) -> bool { return c == 95 || c >= 128 || (c >= 65 && c <= 90) || (c >= 97 && c <= 122); }
fn step(q: const u8[:], i: i64&, name: u8[>..]&, wild: bool&, index: bool&) -> bool {
    name.clear(); wild = false; index = false;
    let dot = q[i] == 46; if !dot && q[i] != 91 { return false; } i += 1; if i == q.len { return false; }
    if q[i] == 42 { wild = true; i += 1; }
    else if dot {
        if !initial(q[i]) { return false; }
        while i < q.len && (initial(q[i]) || ascii::is_digit(q[i])) { name.push(q[i]); i += 1; }
    } else if q[i] == 34 {
        if tree::string_token(q, i, name) != 0 { return false; }
    } else {
        index = true;
        while i < q.len && ascii::is_digit(q[i]) { name.push(q[i]); i += 1; }
        if name.len == 0 || (name.len > 1 && name[0] == 48) { return false; }
    }
    if !dot { if i >= q.len || q[i] != 93 { return false; } i += 1; }
    return true;
}
fn select_nodes(src: const u8[:], query: const u8[:], limit: i64, out: Match[>..]&, path: u8[>..]&, offset: i64&) -> i64 {
    var nodes: tree::Node[>..] = []; var keys = str("");
    let rc = tree::parse(src, limit, nodes, keys, path, offset); if rc != 0 { return rc; }
    offset = 0; if query.len == 0 || query[0] != 36 { return 6; }
    var ids: i64[>..] = []; ids.push(0); var more: i64[>..] = [];
    var i = 1; var name = str(""); var wild = false; var index = false;
    while i < query.len {
        offset = i; if !step(query, i, name, wild, index) { return 6; }
        more.clear();
        for id in ids {
            let parent = nodes[id];
            if !wild && index != (parent.kind == 91) { continue; }
            var j = id + 1;
            while j < parent.next {
                let n = nodes[j];
                if wild || keys[n.key..n.end_key] == name[..] { more.push(j); }
                j = n.next;
            }
        }
        ids.clear(); ids.append(more);
    }
    for id in ids { out.push(Match { start: nodes[id].start, stop: nodes[id].stop }); }
    offset = query.len; return 0;
}
