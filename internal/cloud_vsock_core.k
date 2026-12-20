namespace cloud_vsock_core;

import std;

fn valid_vsock_port(p: i64) -> bool {
    return p > 0 && p <= 65535;
}
