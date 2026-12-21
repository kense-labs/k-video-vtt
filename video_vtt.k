namespace video_vtt;

import std;
import .internal.video_vtt_core;

struct VttCueSpec {
    start_ms: i64 = 500,
    end_ms:   i64 = 2500,
    line_pct: i64 = 90,
}

struct VttCue {
    ok:          bool = false,
    rc:          i64  = 0,
    duration_ms: i64  = 0,
    line_pct:    i64  = 0,
}

inline fn vtt_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "missing_webvtt_header"; }
    if rc == 2 { return "invalid_cue_time_range"; }
    if rc == 3 { return "line_position_out_of_range"; }
    return "unknown_error";
}

inline fn parse_web_cues(header: const u8[:], req: VttCueSpec&) -> VttCue {
    if !video_vtt_core::is_webvtt_header(header) {
        return VttCue { ok: false, rc: 1, .. };
    }
    if req.start_ms < 0 || req.end_ms <= req.start_ms {
        return VttCue { ok: false, rc: 2, .. };
    }
    if req.line_pct < 0 || req.line_pct > 100 {
        return VttCue { ok: false, rc: 3, .. };
    }
    return VttCue { ok: true, rc: 0, duration_ms: req.end_ms - req.start_ms, line_pct: req.line_pct };
}
