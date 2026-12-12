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
