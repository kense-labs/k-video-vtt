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
    assert(video_vtt::vtt_diagnostic(0) == "ok");
    assert(video_vtt::vtt_diagnostic(1) == "missing_webvtt_header");
    assert(video_vtt::vtt_diagnostic(2) == "invalid_cue_time_range");
    assert(video_vtt::vtt_diagnostic(3) == "line_position_out_of_range");
    assert(video_vtt::vtt_diagnostic(99) == "unknown_error");
    var cov_s_1 = video_vtt::VttCueSpec { start_ms: -1, end_ms: 2500, line_pct: 90 };
    let cov_r_1 = video_vtt::parse_web_cues("WEBVTT\n", cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 2);
    let cov_e1 = video_vtt::parse_web_cues("NOTVTT", c);
    assert(!cov_e1.ok && cov_e1.rc == 1);
    print("E2E OK");
}
