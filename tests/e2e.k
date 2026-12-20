import std;
import cloud_vsock from "..";

fn main() {
    let ok = cloud_vsock::dial_guest(3, 5000, 0, 4);
    assert(ok.ok && ok.cid == 3 && ok.port == 5000);

    let host_cid = cloud_vsock::dial_guest(2, 5000, 0, 4);
    assert(!host_cid.ok && host_cid.rc == 1);
    assert(cloud_vsock::vsock_diagnostic(host_cid.rc) == "reserved_or_invalid_guest_cid");
    assert(cloud_vsock::vsock_diagnostic(2) == "invalid_vsock_port");
    assert(cloud_vsock::vsock_diagnostic(3) == "vsock_channel_limit_reached");
    assert(cloud_vsock::vsock_diagnostic(99) == "unknown_error");
    let e2 = cloud_vsock::dial_guest(3, 0, 0, 4);
    assert(!e2.ok && e2.rc == 2);
    let e3 = cloud_vsock::dial_guest(3, 5000, 4, 4);
    assert(!e3.ok && e3.rc == 3);
    print("E2E OK");
}
