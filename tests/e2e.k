import std;
import cloud_vsock from "..";

fn main() {
    let ok = cloud_vsock::dial_guest(3, 5000, 0, 4);
    assert(ok.ok && ok.cid == 3 && ok.port == 5000);

    let host_cid = cloud_vsock::dial_guest(2, 5000, 0, 4);
    assert(!host_cid.ok && host_cid.rc == 1);
    assert(cloud_vsock::vsock_diagnostic(host_cid.rc) == "reserved_or_invalid_guest_cid");
    print("E2E OK");
}
