Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797656507;
	b=rU7AewC01X0gqk5QKpAOp2Vuwnp5yn6dX5rFcuTeRDOH3G2V1GlKKqg32HIBPz9In5oW
	 Lgr+wB93YT9sGxhHgJv6B+YgnA55Dc2A8I7V5RR3KCJCmgATxgOCpRbRa3B/eHmYuGoTS
	 T6Is84sRQrJT+qTC9Juj6v/8iPKQ1zbBBxPCRxT0ujM+NrXOeobZjn1tYJeot8V7W2Xzs
	 aCYdewxvOl4BgqHPcmoGFcupn8mMPjBjnFp05aKT/kDJUF3nvky+coRBzuUs+WDI9CYD4
	 5QMi+9vAvEKX8Udo8CMT4w6kcaTH24DN7FGCB6TtGkiM/ey3GychwcML5VccrcM4YMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797656507;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=7zMpeYfgxiTjwqWtzLjNbcRUEESz4+j7LADX8cCTwT4=;
	b=MRDfHhnuUT5iyM9UBfdK7y/YrL7BUhLDu8bGPHmlo+LIDuWmTTTPfwcTn0JpzM9dK0kv
	 4QPtWO+afvOvXQgC0SYNIsyE4q6LejAkqhANxSbuIHphpWO5XRUuJuOApWOpTqz8jIYOU
	 X0IkjZzN9r2WVd6NRGQDFqCE7YBumJ40dM2JD7SFpbAxcLuld8hcAQM2S/EyoY2qy5vTK
	 mYpgmHnHN+RWgRvH/l0g+PEJ+fHY/gnEYl3cshxawlFMiMFjvtz5I/zUv5eYbha4fAcC5
	 JyC0doV5kdVqJBKFBeHZpe7A9wKN8tHwLZW8EvgQRaMvWX92wHKx0w+PiWGWpkg5UTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mpItlE20;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B57F606A32F;
	Sat, 19 Dec 2026 05:01:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mpItlE20
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA0401F000D9;
	Sat, 19 Dec 2026 05:01:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797656507;
	bh=7zMpeYfgxiTjwqWtzLjNbcRUEESz4+j7LADX8cCTwT4=;
	h=Date:From:To:Cc:Subject;
	b=mpItlE20j/h8pfqE47aqEJHEUpa6+Vr2U3u7W8Vd9JNR6QhKrt8lKCAMmTfL1zIIX
	 Kh7BYoPqsmHawJpK/dgmk32kTZe+bAL/M92XhJ4Wsnyg2igXee6fB6CGK8TeuzqDLM
	 ofRNz89H6Y6KhyFfkzgVGHsrrimYyfsqQ7BztNqNvSQzyj2nimA1X1FZe3/kuh5VMf
	 miKldDpuqu7JJNnKOfAMAZ4m0TPZqc878WX4cyco2KJvljlh9Nv4N3f4fe+sUwGzBY
	 OyrolCgpRnZ7VSbJdT9HVH4T0gflnRvE49tAyWcmt2NgX9M3Ea//EazGF974JbfLWE
	 IJACTGGzZ4KqQ==
Date: Fri, 18 Dec 2026 21:01:46 -0800
From: Kees Cook <kees@kernel.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: linux-hardening@vger.kernel.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-cifs@vger.kernel.org, linux-kernel@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: [PATCH] ksmbd: Avoid a false FORTIFY_SOURCE panic with Clang 23
Message-ID: <20261219032539.306554-1-kees@kernel.org>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

struct sd_parsed has several members of type struct sd_in, whose pointer
has __counted_by_ptr(len). For such a pointer in a struct variable,
Clang 23 takes the counter from the first member of that type. So in
ksmbd_sd_decode(), it checks the read from parsed.sacl.p against
parsed.owner.len, and three of the ksmbd_secdesc KUnit tests die with
CONFIG_FORTIFY_SOURCE:

  memcpy: detected buffer overflow: 48 byte read of buffer size 28

The code is correct, and Clang 22 doesn't have this bug. Access the
member through a pointer, for which Clang 23 uses the right counter.

Tested on x86_64 with Clang 23.1.7: all of ksmbd's KUnit tests now pass.

Found and fixed with an LLM's help, while testing a fix for Clang.

Fixes: 217d4249c651 ("ksmbd: add a security descriptor decoder and encoder")
---
 fs/smb/server/secdesc.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/smb/server/secdesc.c b/fs/smb/server/secdesc.c
index d4a292adf074a..621b6db8c4821 100644
--- a/fs/smb/server/secdesc.c
+++ b/fs/smb/server/secdesc.c
@@ -522,9 +522,11 @@ int ksmbd_sd_decode(const u8 *buf, size_t len, struct ksmbd_sd **out)
 	}
 	kept += wire.len;
 	if (parsed.sacl.len) {
-		struct sd_in copy = { .len = parsed.sacl.len, .p = kept };
+		/* Clang 23 would bound parsed.sacl.p by parsed.owner.len. */
+		const struct sd_in *sacl = &parsed.sacl;
+		struct sd_in copy = { .len = sacl->len, .p = kept };
 
-		memcpy(kept, parsed.sacl.p, parsed.sacl.len);
+		memcpy(kept, sacl->p, sacl->len);
 		if (sd_check_acl(&copy)) {
 			sd->sacl = KSMBD_ACL_ABSENT;
 			sd->part_dropped = true;

base-commit: 63882ae693398cf44d7f347929777aca846ef9dc
