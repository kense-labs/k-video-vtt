namespace video_vtt_core;

import std;

inline fn is_webvtt_header(hdr: const u8[:]) -> bool {
    return starts_with(hdr, "WEBVTT");
}
