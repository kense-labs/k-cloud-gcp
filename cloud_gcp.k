namespace cloud_gcp;

import std;
import .internal.cloud_gcp_core;

struct TokenDecision {
    ok:         bool = false,
    rc:         i64  = 0,
    refreshed:  bool = false,
    expires_at: i64  = 0,
}

fn gcp_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_service_account_email"; }
    if rc == 2 { return "invalid_scope_or_lifetime"; }
    return "unknown_error";
}

fn get_access_token(sa_email: const u8[:], scope: const u8[:], now_ts: i64, cached_exp: i64, ttl: i64) -> TokenDecision {
    if !cloud_gcp_core::valid_sa_email(sa_email) {
        return TokenDecision { ok: false, rc: 1, .. };
    }
    if scope.len == 0 || now_ts < 0 || ttl <= 0 || ttl > 3600 {
        return TokenDecision { ok: false, rc: 2, .. };
    }
    let skew: i64 = 60;
    let needs_refresh = now_ts + skew >= cached_exp;
    if needs_refresh {
        return TokenDecision { ok: true, rc: 0, refreshed: true, expires_at: now_ts + ttl };
    }
    return TokenDecision { ok: true, rc: 0, refreshed: false, expires_at: cached_exp };
}
