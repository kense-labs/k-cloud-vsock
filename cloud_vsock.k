namespace cloud_vsock;

import std;
import .internal.cloud_vsock_core;

struct VsockEndpoint {
    ok:   bool = false,
    rc:   i64  = 0,
    cid:  i64  = 0,
    port: i64  = 0,
}

inline fn vsock_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "reserved_or_invalid_guest_cid"; }
    if rc == 2 { return "invalid_vsock_port"; }
    if rc == 3 { return "vsock_channel_limit_reached"; }
    return "unknown_error";
}

inline fn dial_guest(cid: i64, port: i64, active_conns: i64, max_conns: i64) -> VsockEndpoint {
    if cid < 3 {
        return VsockEndpoint { ok: false, rc: 1, .. };
    }
    if !cloud_vsock_core::valid_vsock_port(port) || max_conns <= 0 || active_conns < 0 {
        return VsockEndpoint { ok: false, rc: 2, .. };
    }
    if active_conns >= max_conns {
        return VsockEndpoint { ok: false, rc: 3, .. };
    }
    return VsockEndpoint { ok: true, rc: 0, cid: cid, port: port };
}
