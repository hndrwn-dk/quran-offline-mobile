import email.message
import io
import os
import tempfile
import unittest
import urllib.request
from unittest import mock

import https_fetch
import verify_ar_vs_tanzil
from https_fetch import _HttpsOnlyRedirectHandler, open_https, require_https


class RequireHttpsTest(unittest.TestCase):
    def test_accepts_https(self):
        url = "https://api.quran.com/api/v4/verses/by_chapter/1"
        self.assertEqual(require_https(url), url)

    def test_accepts_upper_case_scheme(self):
        self.assertEqual(require_https("HTTPS://tanzil.net/x"), "HTTPS://tanzil.net/x")

    def test_refuses_other_schemes(self):
        for url in ("http://x", "file:///etc/passwd", "ftp://x", "x", ""):
            with self.subTest(url=url):
                with self.assertRaises(ValueError):
                    require_https(url)


class RedirectTest(unittest.TestCase):
    def _redirect(self, newurl):
        req = urllib.request.Request("https://a.example/start")
        return _HttpsOnlyRedirectHandler().redirect_request(
            req, None, 301, "Moved", {}, newurl
        )

    def test_follows_https_redirect(self):
        new_req = self._redirect("https://b.example/next")
        self.assertEqual(new_req.full_url, "https://b.example/next")

    def test_refuses_downgrade_redirect(self):
        for newurl in ("http://b.example/next", "ftp://b.example/next"):
            with self.subTest(newurl=newurl):
                with self.assertRaises(ValueError):
                    self._redirect(newurl)


class OpenerRedirectTest(unittest.TestCase):
    """Drive urllib's own redirect path through the opener that open_https uses."""

    def _handler(self):
        handlers = [
            h for h in https_fetch._OPENER.handlers
            if isinstance(h, urllib.request.HTTPRedirectHandler)
        ]
        self.assertEqual(len(handlers), 1)
        self.assertIsInstance(handlers[0], _HttpsOnlyRedirectHandler)
        return handlers[0]

    def _redirect(self, code, location):
        req = urllib.request.Request("https://a.example/start")
        req.timeout = 1  # set by OpenerDirector.open in real use
        headers = email.message.Message()
        headers["Location"] = location
        handler = self._handler()
        parent = mock.MagicMock()
        parent.open.side_effect = lambda new_req, timeout=None: new_req
        # Swap the parent only for this call, so the shared opener stays intact.
        with mock.patch.object(handler, "parent", parent):
            return getattr(handler, f"http_error_{code}")(
                req, io.BytesIO(b""), code, "Moved", headers
            )

    def test_refuses_downgrade_for_every_redirect_code(self):
        for code in (301, 302, 303, 307, 308):
            with self.subTest(code=code):
                with self.assertRaises(ValueError):
                    self._redirect(code, "http://b.example/next")

    def test_closes_response_when_redirect_is_refused(self):
        fp = io.BytesIO(b"")
        req = urllib.request.Request("https://a.example/start")
        with self.assertRaises(ValueError):
            _HttpsOnlyRedirectHandler().redirect_request(
                req, fp, 302, "Moved", {}, "http://b.example/next"
            )
        self.assertTrue(fp.closed)

    def test_follows_relative_redirect_as_https(self):
        new_req = self._redirect(302, "/next")
        self.assertEqual(new_req.full_url, "https://a.example/next")


class OpenHttpsTest(unittest.TestCase):
    def test_refuses_non_https_request_without_opening(self):
        with mock.patch.object(https_fetch._OPENER, "open") as opened:
            with self.assertRaises(ValueError):
                open_https(urllib.request.Request("file:///etc/passwd"), timeout=1)
        opened.assert_not_called()

    def test_refuses_and_closes_non_https_final_url(self):
        resp = mock.MagicMock()
        resp.geturl.return_value = "http://b.example/next"
        with mock.patch.object(https_fetch._OPENER, "open", return_value=resp):
            with self.assertRaises(ValueError):
                open_https(urllib.request.Request("https://a.example/"), timeout=1)
        resp.close.assert_called_once()


class EnsureTanzilTest(unittest.TestCase):
    def _response(self, data):
        resp = mock.MagicMock()
        resp.__enter__.return_value.read.return_value = data
        return resp

    def test_writes_download(self):
        with tempfile.TemporaryDirectory() as tmp:
            path = os.path.join(tmp, "t", "quran.txt")
            with mock.patch.object(
                verify_ar_vs_tanzil, "open_https", return_value=self._response(b"1|1|x\n")
            ):
                verify_ar_vs_tanzil.ensure_tanzil(path)
            with open(path, "rb") as f:
                self.assertEqual(f.read(), b"1|1|x\n")
            self.assertEqual(os.listdir(os.path.dirname(path)), ["quran.txt"])

    def test_cleanup_error_does_not_hide_write_error(self):
        with tempfile.TemporaryDirectory() as tmp:
            path = os.path.join(tmp, "quran.txt")
            with mock.patch.object(
                verify_ar_vs_tanzil, "open_https", return_value=self._response(b"data")
            ), mock.patch.object(
                verify_ar_vs_tanzil.os, "replace", side_effect=OSError("disk full")
            ), mock.patch.object(
                verify_ar_vs_tanzil.os, "remove", side_effect=PermissionError("locked")
            ):
                with self.assertRaisesRegex(OSError, "disk full"):
                    verify_ar_vs_tanzil.ensure_tanzil(path)

    def test_failed_write_leaves_no_file(self):
        with tempfile.TemporaryDirectory() as tmp:
            path = os.path.join(tmp, "quran.txt")
            with mock.patch.object(
                verify_ar_vs_tanzil, "open_https", return_value=self._response(b"data")
            ), mock.patch.object(
                verify_ar_vs_tanzil.os, "replace", side_effect=OSError("disk full")
            ):
                with self.assertRaises(OSError):
                    verify_ar_vs_tanzil.ensure_tanzil(path)
            self.assertEqual(os.listdir(tmp), [])


if __name__ == "__main__":
    unittest.main()
