"""Open https URLs only, including after redirects. Shared by the data tools."""

from __future__ import annotations

import urllib.parse
import urllib.request


def require_https(url: str) -> str:
    """Return url unchanged, or raise ValueError when its scheme is not https."""
    if urllib.parse.urlsplit(url).scheme != "https":
        raise ValueError(f"refusing non-https URL: {url!r}")
    return url


class _HttpsOnlyRedirectHandler(urllib.request.HTTPRedirectHandler):
    """Follow a redirect only when its target is https as well."""

    def redirect_request(self, req, fp, code, msg, headers, newurl):
        try:
            require_https(newurl)
        except ValueError:
            # urllib closes the old response only when it follows the redirect.
            if fp is not None:
                fp.close()
            raise
        return super().redirect_request(req, fp, code, msg, headers, newurl)


_OPENER = urllib.request.build_opener(_HttpsOnlyRedirectHandler)


def open_https(req: urllib.request.Request, timeout: float):
    """Open req like urlopen, but refuse non-https URLs and redirects."""
    require_https(req.full_url)
    # The scheme is checked above and on every redirect.
    resp = _OPENER.open(req, timeout=timeout)  # nosemgrep: python.lang.security.audit.dynamic-urllib-use-detected.dynamic-urllib-use-detected
    try:
        require_https(resp.geturl())
    except ValueError:
        resp.close()
        raise
    return resp
