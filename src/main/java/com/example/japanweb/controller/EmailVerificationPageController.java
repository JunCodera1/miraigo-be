package com.example.japanweb.controller;

import org.springframework.http.CacheControl;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * The page the verification email links to. It lets a learner confirm the address from any browser, such as the
 * phone's mail app, without the web front end. The page asks for a tap before it calls the confirm API, so mail
 * scanners that open links in advance cannot use up the one-time token.
 */
@RestController
public class EmailVerificationPageController {

    private static final String PAGE = """
            <!doctype html>
            <html lang="vi">
            <head>
              <meta charset="UTF-8" />
              <meta name="viewport" content="width=device-width, initial-scale=1.0" />
              <meta name="robots" content="noindex" />
              <meta name="referrer" content="no-referrer" />
              <title>MiraiGo | Xác nhận email</title>
              <style>
                body{margin:0;min-height:100vh;display:flex;align-items:center;justify-content:center;background:#FDF3E7;
                  font-family:system-ui,-apple-system,Segoe UI,Roboto,sans-serif;color:#4A3329}
                main{width:min(92vw,420px);background:#fff;border-radius:28px;padding:32px 26px;text-align:center;
                  box-shadow:0 12px 32px rgba(123,82,56,.14)}
                h1{font-size:24px;margin:0 0 10px}
                p{margin:0 0 22px;line-height:1.6;color:#7A6258}
                button{width:100%;border:0;border-radius:999px;padding:15px;font-size:16px;font-weight:800;color:#fff;
                  background:#7B5238;cursor:pointer}
                button[disabled]{opacity:.6}
                .ok{color:#3F6B2E;font-weight:700}.bad{color:#A82A24;font-weight:700}
              </style>
            </head>
            <body>
              <main>
                <h1 id="title">Xác nhận email</h1>
                <p id="text">Chạm vào nút bên dưới để kích hoạt tài khoản MiraiGo của bạn.</p>
                <button id="go" type="button">Xác nhận email</button>
              </main>
              <script>
                var token = new URLSearchParams(location.search).get('token');
                var title = document.getElementById('title');
                var text = document.getElementById('text');
                var button = document.getElementById('go');
                if (!token) {
                  title.textContent = 'Liên kết không hợp lệ';
                  text.textContent = 'Liên kết thiếu mã xác nhận. Hãy mở lại email hoặc yêu cầu gửi lại.';
                  text.className = 'bad';
                  button.hidden = true;
                }
                button.addEventListener('click', function () {
                  button.disabled = true;
                  fetch('/api/v1/auth/verification/confirm', {
                    method: 'POST',
                    headers: {'Content-Type': 'application/json'},
                    body: JSON.stringify({token: token})
                  }).then(function (response) {
                    return response.json().catch(function () { return {}; }).then(function (body) {
                      if (response.ok) {
                        title.textContent = 'Đã xác nhận email';
                        text.textContent = 'Tài khoản đã được kích hoạt. Hãy quay lại ứng dụng MiraiGo và đăng nhập.';
                        text.className = 'ok';
                        button.hidden = true;
                      } else {
                        title.textContent = 'Chưa xác nhận được';
                        text.textContent = (body && body.message) || 'Liên kết đã hết hạn hoặc đã được dùng. Hãy yêu cầu gửi lại email.';
                        text.className = 'bad';
                        button.disabled = false;
                      }
                    });
                  }).catch(function () {
                    text.textContent = 'Không kết nối được máy chủ. Hãy thử lại.';
                    text.className = 'bad';
                    button.disabled = false;
                  });
                });
              </script>
            </body>
            </html>
            """;

    @GetMapping(value = "/verify-email", produces = MediaType.TEXT_HTML_VALUE)
    public ResponseEntity<String> page() {
        return ResponseEntity.ok().cacheControl(CacheControl.noStore()).body(PAGE);
    }
}
