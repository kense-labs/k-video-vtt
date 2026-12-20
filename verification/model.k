import std;
import video_vtt from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let lps: i64[3] = [0, 90, 120];
    for hi in 0..2 {
        for li in 0..3 {
            let hdr = if hi == 1 { "WEBVTT" } else { "SRT" };
            let lp = lps[li];
            var c = video_vtt::VttCueSpec { start_ms: 500, end_ms: 2500, line_pct: lp };
            let res = video_vtt::parse_web_cues(hdr, c);
            let exp = (hi == 1) && (lp <= 100);
            let post = if exp {
                res.rc == 0 && res.duration_ms == 2000 && res.line_pct == lp
            } else {
                res.rc > 0 && res.duration_ms == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
