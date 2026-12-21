namespace cloud_gcp_core;

import std;

inline fn valid_sa_email(email: const u8[:]) -> bool {
    return ends_with(email, ".gserviceaccount.com") && email.len > 21;
}
