import std;
import cloud_gcp from "..";

fn main() {
    let sa = "ci@proj.iam.gserviceaccount.com";
    let r1 = cloud_gcp::get_access_token(sa, "cloud-platform", 1000, 1500, 3600);
    assert(r1.ok && !r1.refreshed && r1.expires_at == 1500);

    let r2 = cloud_gcp::get_access_token(sa, "cloud-platform", 1450, 1500, 3600); // within 60s skew -> refresh
    assert(r2.ok && r2.refreshed && r2.expires_at == 5050);

    let bad = cloud_gcp::get_access_token("user@gmail.com", "s", 100, 200, 600);
    assert(!bad.ok && bad.rc == 1);
    assert(cloud_gcp::gcp_diagnostic(bad.rc) == "invalid_service_account_email");
    assert(cloud_gcp::gcp_diagnostic(2) == "invalid_scope_or_lifetime");
    assert(cloud_gcp::gcp_diagnostic(99) == "unknown_error");
    let e2 = cloud_gcp::get_access_token(sa, "", 1000, 1500, 3600);
    assert(!e2.ok && e2.rc == 2);
    print("E2E OK");
}
