Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943799;
	b=Ct54whPxTpxbgDzuvy9FbJ79ypi4lCSLtni772CkCrCL0cy4/3RDdbCSwNob/TLar/92
	 UbQY3QKnOEPPGPc1xaSbBeyyOD19Pf5cBvXztBWDH7WTh7CLQujOpSo5T7YY7N/rfVF6D
	 a+ZlBpk8M5KicbymXngEqfDUwg/4lTXPd1EOCd2B/El28cR/lP4fVTd1iadUCKQSRa+et
	 6lrvwlCV0m+0cAOCzV8MRCPoYZJ3SmWXPy+bFnVyzRMWyHxnOqYz3U/rOhlDsSONFXAWQ
	 l+pnXNqDUoywB3vl7vmZ9j2GTTr8z0LMyKtCfs8rHkHs2UqpzL5VCWd1nd//SlU566w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O1a+MjRMM5MKwbgPq9zrVrts+mWvscb17WEzFRxeG0M=;
	b=y4X6J0GEmusUl7FR4S1G8ABmgUZE2gmYPQod6ZiQWViw646/1VpT/KV1PQFq5JDQqGEr
	 sNSIR3B0WjSn8eQBkjUCFoQAXpjOBfuc204/2KK0ni9XarftFy04GXbEVPPCO7JPh/d0n
	 o2BLWLqYCQpuXKPIQdSLq/qQem0Qkvtk3oHiEwTC47XE7doRxFeh1GEBH+0lqn/kr8mdM
	 fvkeORmvzxhULVuG0QdQlVvM+3FDQ3gO+/q0i9TLncoL+RmXMSYJL62yYY8JMTUxB0r6n
	 48ZLnR4wmRxKiJMdEFzlcSXB9paenco8prEPZl4eeZBvyZGA+fz54K46OAKerdtS5Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yWNMVA6v;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A3A606A31A
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 12:49:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9A3A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yWNMVA6v
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so5652215e9.2
        for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 04:49:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797943797; x=1798548597; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O1a+MjRMM5MKwbgPq9zrVrts+mWvscb17WEzFRxeG0M=;
        b=yWNMVA6vL8HmVbwcJ65rxjcX8X4z5FbcX+enSzEjpQuy41CXPHypCy0FqV4kV+Y1JT
         UKUwAkhTuEEHxSFKBbz42Al9NJ+4Z6Y0P4ntO3eM69EaX8YJamDLCRLEVtqY4obLd52w
         C2RVrMSwYryxq2CVkOo/MrYVkQXjaVgaOhpsGuPkgHFH9O5zOy9DVW1HVULovqhpRCbF
         ziXMF2hnd7JAHN9hD4xf3fNVl6+CoMnoaS1XtFNmg0isldKxIzTLmrhy5CHU5fykzHwt
         w9AhWy0ggmHMcPyNpZPNYV1VVCnquTBJLL9HOheY6EA0UMiDCoHVDMer84JERE7TLu90
         ie6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797943797; x=1798548597;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O1a+MjRMM5MKwbgPq9zrVrts+mWvscb17WEzFRxeG0M=;
        b=wtv8v2ttyGyypw7oHVmxTgS8wUJGENUoz5x96xP6QhyjVrjV7qdLkQRGYoO24Nu40m
         lHEzAFsb4koI4NfW9YBnD4DTb1I7q1rUU4bWhaYalmzyeaP96tm9YmeINQeu6rsEJ5yG
         rh6pa1qA4zDItyk+qqLXqJsB3aP61V0AtJMIiNWQw1zl4ZOSLt9gxYOLWhwTrjGfUG4w
         gV4abyHWWN2gw0nSxtdwBIzuBoLMMMM2BFHIcYLR+a3WPrFPnolihKij21tTSun4tkri
         t4X218eO4kTZqmbpUq7MaisrSMIW0sqFNJP8d0Itb58YSDD12hrBD/8sQ/bnwyw4yWMg
         M/8w==
X-Forwarded-Encrypted: i=1; AL+hErFBC3qEvabo7cMkFqZ8pvCVS+QH7ZQ8EmSFBKXv3dxCeKlviN6gEFx7r5c2MMkNHq8wlheZmm9PNFqg@vger.kernel.org
X-Gm-Message-State: AB4q+uG0VKAc69bF+JizwCSosv3gOz3yTe8o9zhnEfK9+ncdD80aAHqA
	y2foEgZXPPlaCMejeyVCQ7PAkkcqBOPtvYLgenGHoEcEh3e/+l0+ao/m
X-Gm-Gg: AZFdTZectmxZNY9xF6U9Yz9QHNRBy2tXefSOWf909ZWTgEzC89ayP4+ecSoTX7DGQO9
	3BgbhQWaj2rqfipw0XEkaiUvxSv2hJcippsMNNvF+K1AtI43cw6TSlrDMYOENuf4YbBUVCbCHZC
	CvaIHeZoN4q767KYlcKs+0bcS64DXOkt2BV0prlN6tX8cRo0v5lUj0jRx1jEty1AITxy0BYtAkm
	FySyUCi32CaiZjhWXJ9RQe+BK58RZr5ehLFBCe1W0J5yHUvhi07WFf/wqxzxeesAFlR2ZMCKG7L
	45LVHn/XGS1Rq+gp0D7lKlvHeJH9tj9UnfMK26LpTpeeA/fHMci7dMo7raNrSeRGPSQyWaKLnLD
	i8MIBcwdX3p5ulS86Mpfti9g12IKvPUQ31H8jl4icJDSalInkpoVMK3qrr765f+6YlfU7Z9TAaM
	7VanPk1fhHi1fXUV/y7mVTH5w+AuLe5xODbuqRObqabgYUus5pMZryiq5mNd0mjSKiPRHD3zlbl
	qLNAy2/vdKB5MwLGqOWPZHl5mUjmG0tlAhNyhkxYkPmZWVF5cmRZ/CnDzUsua/vVbsUFnLKBp3a
	G6Glsf1DibKC/727hZMkvWpvNTso6GuX6ozUFLfr3tycFG0sEZO/xdnbJ7ANoTDL7cg4gDzODw=
	=
X-Received: by 2002:a05:600c:c83:b0:4bc:38f2:701d with SMTP id 5b1f17b1804b1-4bdcf8a0cddmr36377275e9.12.1797943796782;
        Tue, 22 Dec 2026 04:49:56 -0800 (PST)
Received: from DESKTOP-PFSHGSH ([5.175.156.110])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm267723115e9.14.2026.12.22.04.49.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:49:56 -0800 (PST)
From: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hasan Flayyih Abdullah <fleyah33x@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Ian Bridges <icb@fastmail.org>,
	linux-cifs@vger.kernel.org
Subject: [PATCH] ksmbd: check the stored DACL for delete-on-close opens
Date: Tue, 22 Dec 2026 15:49:47 +0300
Message-ID: <20261222124949.1663-1-fleyah33x@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

smb2_open() skips smb_check_perm_dacl() when an existing file is opened
with FILE_DELETE_ON_CLOSE. The handle then gets every right in
DesiredAccess, checked only against the file mode and POSIX ACL and, for
the deletion, the parent directory. They can allow access where the
stored DACL does not.

For example, a DACL set over SMB that has an ACE only for the owner
leaves the mode bits for others as they were. Another user is refused an
open for FILE_READ_DATA, but the same open with DELETE and
FILE_DELETE_ON_CLOSE succeeds, in a directory that the user can write,
and reads the file. In the same way, a user whom the DACL allows only to
read can write the file if the mode allows it. The file need not be lost:
a second such handle can cancel the deletion with
FileDispositionInformation after the first one is closed.

Check the DACL for these opens too. An overwrite with
FILE_DELETE_ON_CLOSE then no longer needs a check of its own.

A delete-on-close open is now refused when the DACL refuses it, as an
open for DELETE without the option already is. This includes an open that
asks only for DELETE on a file whose DACL has no ACE for the caller, when
the parent directory's DACL does not grant FILE_DELETE_CHILD.

Found, and the fix and this changelog written, with an AI coding
assistant (Claude). Tested in QEMU over SMB3 with and without the patch.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Signed-off-by: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
---
This applies on top of "[PATCH v2] ksmbd: check the DACL for the access
an overwrite needs" and removes the separate delete-on-close check that
it adds:
https://lore.kernel.org/all/20261222122317.2692-1-fleyah33x@gmail.com/

Tested on ksmbd-for-next 4f1fc2af62f5 with smb2pdu.c and smbacl.c from
14be9d75aaad plus that patch, alone and on top of v6 of my series that
starts with "ksmbd: count group ACEs in DACL order for MAXIMUM_ALLOWED".
Unpatched mainline 07aa4b02beee has the problem too.

As another user and as a guest, on a 0777 share, FILE_OPEN with DELETE
and FILE_DELETE_ON_CLOSE, without -> with this patch:
  only the owner's ACE, read: reads -> denied
  only the owner's ACE, DELETE only: deletes -> denied
  Everyone read, write (mode allows it): writes -> denied
  only the owner's ACE, directory: deletes -> denied
  only the owner's ACE, named stream, read: reads -> denied
  Everyone FILE_READ_ATTRIBUTES, READ_CONTROL and
  SYNCHRONIZE, DELETE only: deletes -> deletes
  Everyone full access, file, directory, stream: opens -> opens
  no stored DACL, read: reads -> reads
The ksmbd KUnit tests pass. Durable reconnect does not reach this check;
that is from reading only. Not run: smbtorture.

I have a reproducer and can send it to the maintainers off-list.


 fs/smb/server/smb2pdu.c | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 4d6eb97..f394def 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -5262,17 +5262,7 @@ resolve_path:
 	if (!stream_name && file_present && overwrite)
 		needed = FILE_WRITE_DATA_LE;
 
-	/* The check below is skipped for delete-on-close */
-	if (needed && req->CreateOptions & FILE_DELETE_ON_CLOSE_LE) {
-		rc = smb_check_perm_dacl(conn, &path, &needed, needed,
-					 sess->user->uid,
-					 ksmbd_user_authenticated(sess->user),
-					 false);
-		if (rc)
-			goto err_out;
-	}
-
-	if (file_present && !(req->CreateOptions & FILE_DELETE_ON_CLOSE_LE)) {
+	if (file_present) {
 		rc = smb_check_open_dacl(conn, &path, &daccess,
 					 req->DesiredAccess, needed,
 					 sess->user->uid,
