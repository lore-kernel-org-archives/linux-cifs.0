Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658227;
	b=i0PTdlhsbctG9wy57KHQmRljVFiLS7geJXfHB8TnM/LWMaNoBlbGNaNVC31GL298fxn8
	 /Jbq1IugBoGcmdUhrHFHhgyt4+QjoYSHA5Ya1se9bf2h5ae7hbjBUFM7qBuwvF2bf70n6
	 xpA7C+iHbDJowbgv7kaZnjc869ZR23d4t4/Kmu9Qtx7sn7SO9WdxklHx6DdQLzy/rzv7J
	 0v7OWU8ZIQribseWHxUAAbKIVV3AJPaKadmjXfmKHe/a4g1CBHEr3ue7avmIot5nV8RiN
	 Lfqe+jBvJAI23HDCrcg6uE5gx1pyBPAg/TO2qpimvRRvSVb3HLmk1Fzgm6HdWMwvAnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658227;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=uFPgDlLQBKFhInNO5ok/xcNOaarT98IstU3rXKi7c7M=;
	b=0WVxAk8dKJlyOPOB/ADursWWDDR/ejQtgx8ZXpHJwVROyAEBfgZi2bcXMVKLdwXECbr2
	 ExdhQsgTN1KUqD48vWba9LOtZvZ4YA6YjSHbnoS+aD7w0PW3JICMvOT7CAFvVaBpMNYJ/
	 DJl2zj6eJ0POdgZFW78PA4t0YMTKdshbbE3jqF+k3lphhzSqKHrjLTk/6m5Wbu10RaF6o
	 zBT2lZeh2TaVK5+GRTukJ5tibWwQN+7isAZt/eobrKGoFAHZ+j7WarD61DaHrn8zfWWpA
	 XYIIQIs0upbG20Y/tlJ2DBRXx1kX9h1hMH7Dy+PWQSdXneUYGWmo/Q8OR958SJ0+vyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gjG1Dq5K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FAF1606A32D;
	Sat, 19 Dec 2026 05:30:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gjG1Dq5K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41E751F000DB;
	Sat, 19 Dec 2026 05:30:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797658227;
	bh=uFPgDlLQBKFhInNO5ok/xcNOaarT98IstU3rXKi7c7M=;
	h=Date:From:To:Cc:Subject;
	b=gjG1Dq5KvJLGUOgOO1gwTYLK6qUnzLd0jlzml5r6VZAmA7yBt8CoEkD9pnjYdGB7S
	 8y4WBUzs14uXgGs+rxqwQ+jBjiXF0k8YPHQ8c4LRAv8nmQ9Dq71z5w5pkMHvKmsbud
	 JrSL2KFl5FfMMrcZbd2P+yIyiks0MLouKaUASSZJ2RHXfJWZzTL+0HQFovD/LPyhmj
	 R1vG4YK2ABktkq8XQg32aBOHkO1fwfotPXfePH8G4sccnFPATMK+WPA9RrQLpAw914
	 c9X21bYr/HkCcf7mudnNaqYfJkc+BUh8w9OHuH5lMoMJV2SkyrRIyLUtuH4TLB1/FR
	 HO8bl3IlOG96g==
Date: Fri, 18 Dec 2026 21:30:27 -0800
From: Kees Cook <kees@kernel.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: linux-hardening@vger.kernel.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-cifs@vger.kernel.org, linux-kernel@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: [PATCH v2] ksmbd: Avoid a false FORTIFY_SOURCE panic with Clang 23
Message-ID: <202612182128.E5969EB378@keescook>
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
Signed-off-by: Kees Cook <kees@kernel.org>
---
v2: I lost my SoB. :P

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

-- 
Kees Cook
