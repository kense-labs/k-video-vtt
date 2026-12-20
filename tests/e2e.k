import std;
import video_vtt from "..";

fn main() {
    var c = video_vtt::VttCueSpec { start_ms: 500, end_ms: 2500, line_pct: 90 };
    let r = video_vtt::parse_web_cues("WEBVTT\n", c);
    assert(r.ok && r.duration_ms == 2000 && r.line_pct == 90);

    var bad = video_vtt::VttCueSpec { start_ms: 500, end_ms: 2500, line_pct: 120 };
    let e = video_vtt::parse_web_cues("WEBVTT", bad);
    assert(!e.ok && e.rc == 3);
    assert(video_vtt::vtt_diagnostic(e.rc) == "line_position_out_of_range");
    print("E2E OK");
}
