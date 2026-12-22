Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945416;
	b=Zu6IAV1XlopQF4ioAXd+GI98tgqM9KAJZn92fmjqkHwfeDrQA9YmOE1TuR6sTeqYZ15a
	 Vn6Oi4PrJTl883N5gFnpxLvOigfKZ8D+9giKCla9JF3NlmA9dJVykLdDTt6PChi4gxtH6
	 +8BK41jZ7dLW7+SZgU4jr/0QNMAqJOBfYafTtlQ3DHC96bU4tqpfc5NXGExhYSpMP2Nmx
	 M20gV/myGNH7CKL6J82U8qN37y4kuvshBAP0U0EzJHiOJF9xt/l3zUVzJbYqxrXnh13eB
	 imK7qzjfla8wzzp0xS2pf3eLb8plQdYolv/NgdGxzrCJbCfPwLnM0HpSKn3qBtX1riA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kjYqB7NjvQxY3UHd0h6N4YvWSX9136oS/dKXqSNDqzk=;
	b=LfRfKFBFfpNvBMUGhzTz3R5YUNtj47NrG5niUtCbIIFkyxa064OMhlzB4hZWUr0Q4kTS
	 tiBv99Q5xxRqVWP9rM1BCdFov1EAheRFax47Lx1wjA7gLIVQsuuWA3+Dyt8MNx/JL4/UP
	 CP4xhMkGEuRWRn+/1m3/oKFrjozHT78LUWRghvQ5FLctKKaYEfSsgD5UvMPNKn9vL+F8T
	 t4kO1vQTk9jauiQolNsZnuw0jKvJIhgIF8hJJFzrgsEe9ETOtPYqTam+jOcqQGbxrwpdV
	 e4JLdIR/i8I8UgdmXyJBP9qgR0OnwjNogGNVQ10Kx+GwITJNUGvtxaszWyfSS5Nmq4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XrMpTIwn;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35913606A334
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 13:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35913606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XrMpTIwn
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so6046015e9.0
        for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 05:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797945414; x=1798550214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kjYqB7NjvQxY3UHd0h6N4YvWSX9136oS/dKXqSNDqzk=;
        b=XrMpTIwn7EmyZXBvObgq7mtFTEeMRZigBHXLUiygAYp+5TDA04+PrjsC/cm5wRsPQZ
         qCgor0bKj2mFBBeRHWnhR8kK6GM3g+otPaXnhVvienAPMIY4vsQDIRGtc5j32vN5d0Cm
         hPCqVwdHnlJWK89eLmxoe+A5xFtRd47p+6XoOwJ+tmhe/P6mnSqv4pY/1fhpugLfpDTB
         AKS1t6HD5aB3cr8PaGNDQXleUy5BT9CPTtk92KIjxjpwvtI/5n0pGFdM3Ad6tdFr1fx8
         1MJznYj29PkrbH2+Uvtxe7vYOp0oKiPqZpJAn9e3ptD1XrC0etO3a4GQoCpTuOua/Kz9
         nRFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797945414; x=1798550214;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kjYqB7NjvQxY3UHd0h6N4YvWSX9136oS/dKXqSNDqzk=;
        b=u0Jw2aWetV3Eh2Y7G7/oqyq1q0mpcb8OGn68dDpYNryCjSij3DnIvIgBuoyTKcPckg
         /rQSwpM/K6J0SDY5lxPNZysVjDEY61mcHYCsMXplOl65cQ+rmQVtyUz9QajpO0jvRsqD
         puuhJ7Ef0EBHCzwnQUG1Q4WjptotfxjkDxF5BZ1u9bo8wQHX0lZ1jMlQrw6oJRmkcjN5
         fkePDlkvjV9asbrdaCQjKV+WSzMmpUGtYtJYcuDgZzTLZqN4+x9KpMox/ZZZ2xMgNlGW
         1N4Y0LkoNuvOvhaf98gMxJLAHloEZGgWhE6W6sm/YjynbyJ8nhMuVed6Xf6HPwpBAvvS
         MSkw==
X-Forwarded-Encrypted: i=1; AL+hErFphigtlGuCr5kS/p0kacq9PGgDR1UlIeGZzsaWH85+EdEQrPuPpNSvD6JenqMoEkqKQrnFjwFshRXN@vger.kernel.org
X-Gm-Message-State: AB4q+uEE63tU1Fv5zI5dRvYf5Tau0Guky7aH7J6XDoO/Q8+Vj3gUyQ39
	cK6QOpWQLB2TnxzVl1YjikXrg+66SLmNHm3kdY6JtmT4OmtMWpi9xtxJsWUBLg==
X-Gm-Gg: AZFdTZeLmBCXlGkrpDy8z1+hTkX/Qaq5+5qrObN4jSSm5fVBkmjEHEhVROrsVwrCSbP
	OkSAIPIwscFLeKVmOjqRy3ASOz9TslqXasht+Zc3HCk7bJV7YyTNVqQFilYdNlhsttkBi9vLilV
	s0c5N7h5UuhcoJxp3VNRqMWM68OTeaLPEWkUpGfxQ3MQ3mZfzQ8MmGgkZU+fNHbnGqL+nkzoakx
	H6ecWQ1L1bW6yMZmy2uQfkczsqEc1DadUrL3drlaPlJqDZNmPPBIMWVJU3dPAxnZymzRWmhBlu4
	tp7d+dEgpQRo7RJwJCeN38qiJzrrfhsojbwi+nAoRshGAI5XiPIFkrVIV0tVjOqX8i2X8Tr7dKY
	ORQ6hzcijIw01wcAoKOLNgfRxEgmGqsa2gKt2fCFfai6dp5Lm7QzfcQ2hRDAdOHCoEzbAQiLAGW
	mVv6UQSKHOzDR/FwlzjjsLurkGh5UhJ1enO4NbZz4fl2PBYTSJpW8r2u6I89Tm80ZhQnnLkOmHT
	p/bTRdIuF5sveIugeQrUqZ6Qo8t1IPWzVFOk3RAnfYFsBAp0Un50PE99AV5bbhPI/thW3XiBjTH
	/8SjMw2K2RJJAOLilY2vXlCBKNBaHrMjwdVpBt7pJkdf6L0byYMmBkX1sHm5waJhQK4HiO1wH1N
	eorIuU8Vhzx7Pk/1Vqltr
X-Received: by 2002:a05:600c:e41a:b0:4bc:33bf:4a0 with SMTP id 5b1f17b1804b1-4bdcf85be78mr34294415e9.2.1797945414365;
        Tue, 22 Dec 2026 05:16:54 -0800 (PST)
Received: from DESKTOP-PFSHGSH ([5.175.156.110])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm300510705e9.0.2026.12.22.05.16.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:16:53 -0800 (PST)
From: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Ian Bridges <icb@fastmail.org>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v7 2/2] ksmbd: do not match Authenticated Users for guests asking for MAXIMUM_ALLOWED
Date: Tue, 22 Dec 2026 16:16:45 +0300
Message-ID: <20261222131647.1441-2-fleyah33x@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261222131647.1441-1-fleyah33x@gmail.com>
References: <20261222131647.1441-1-fleyah33x@gmail.com>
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

smb_check_perm_dacl() matches the Authenticated Users SID for every
session when an open asks for MAXIMUM_ALLOWED:

	bool authusers = authenticated || open_max;

Commit 20bed0d6ff62 ("ksmbd: evaluate the DACL in order for explicit
access requests") stopped guest and anonymous sessions from matching
Authenticated Users, because guests could read files granted only to
Authenticated Users. That holds for explicit requests and strict
MAXIMUM_ALLOWED requests only. A guest that puts MAXIMUM_ALLOWED in
DesiredAccess still gets the rights of an Authenticated Users ACE.

With a share that has "guest ok = yes" and "map to guest = bad user",
and a file whose DACL is owner full access plus S-1-5-11
FILE_GENERIC_READ, set by the owner over SMB:

  guest, DesiredAccess FILE_READ_DATA -> STATUS_ACCESS_DENIED
  guest, DesiredAccess MAXIMUM_ALLOWED -> open succeeds, READ returns
                                          the file content
  guest, MAXIMUM_ALLOWED on a file with
  only the owner ACE -> STATUS_ACCESS_DENIED

Match Authenticated Users only for authenticated sessions, whatever the
request, and use authenticated directly. The previous patch keeps a
guest whose access comes from a group ACE able to open such a file with
MAXIMUM_ALLOWED.

Found, and the fix written, with an AI coding assistant (Claude); I
reviewed and tested it.

Fixes: cc2f133e80eb ("ksmbd: fix maximum allowed access checks")
Reviewed-by: Ian Bridges <icb@fastmail.org>
Signed-off-by: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
---
Changes in v7:
- None to this patch; rebased on the new 1/2.

Changes in v6:
- None to this patch; rebased on the new 1/2.

Changes in v5:
- None to this patch. Sashiko's comment on it is about the POSIX ACL
  fallback, which 1/2 changes; see there. 1/2 also keeps this patch
  from failing a guest's open on the MxAc query.

Changes in v4:
- None to this patch; rebased on the new 1/2.

Changes in v3:
- Reword the comment so it does not claim more than the code does.
- Rebased on the new 1/2.

Changes in v2:
- Use authenticated directly and drop authusers (Ian).
- Depends on 1/2, which keeps group ACEs working for MAXIMUM_ALLOWED.
- Rebased on ksmbd-for-next.
- Kept Ian's Reviewed-by, since this change is the one he suggested;
  dropped his Tested-by because the series changed.

v6: https://lore.kernel.org/all/20261222120441.229-1-fleyah33x@gmail.com/
v5: https://lore.kernel.org/all/20261222111538.730-1-fleyah33x@gmail.com/
v4: https://lore.kernel.org/all/20261211161535.1372-1-fleyah33x@gmail.com/
v3: https://lore.kernel.org/all/20261211120745.1171-1-fleyah33x@gmail.com/
v2: https://lore.kernel.org/all/20261211075125.151-1-fleyah33x@gmail.com/
v1: https://lore.kernel.org/all/20261210184233.287-1-fleyah33x@gmail.com/

The AI assistant was Claude (models claude-opus-5-5, and
claude-opus-5-6 for the last tests). A reproducer was offered to the
maintainer separately.

Based on ksmbd-for-next 14be9d75aaad. smbacl.c has not changed there
since 4f1fc2af62f5, and the smb2pdu.c changes in between are outside
smb2_open(). The tests below were run with the patched smbacl.c and
smb2pdu.c of 14be9d75aaad inside 4f1fc2af62f5. I did not build the rest
of 14be9d75aaad.

Tested together with 1/2, with fs/smb from ksmbd-for-next 4f1fc2af62f5
on mainline 07aa4b02beee, with KASAN in QEMU: a guest's MAXIMUM_ALLOWED
open of a file granted only to Authenticated Users is refused (it read
the file before), the guest's explicit read stays refused, and the
owner and another authenticated user still read the file both ways.
No KASAN reports.
The ksmbd KUnit tests (ksmbd-smbacl, ksmbd_secdesc) pass on UML with
the series on 4f1fc2af62f5.
Not run: smbtorture, anonymous sessions.

 fs/smb/server/smbacl.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 2746cf0..21dee52 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -1131,12 +1131,11 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 	bool is_owner, owner_rights = false;
 	bool maximal = *pdaccess & FILE_MAXIMAL_ACCESS_LE;
 	/*
-	 * MAXIMUM_ALLOWED requests that are not strict match every session
-	 * against Authenticated Users. Strict ones match SIDs as explicit
-	 * requests do.
+	 * Strict MAXIMUM_ALLOWED requests match SIDs exactly, as explicit
+	 * requests do. Authenticated Users matches only authenticated
+	 * sessions, also for MAXIMUM_ALLOWED.
 	 */
 	bool open_max = maximal && !strict;
-	bool authusers = authenticated || open_max;
 	vfsuid_t vfsuid;
 
 	ksmbd_debug(SMB, "check permission using windows acl\n");
@@ -1220,7 +1219,7 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 		    (compare_sids(&sid, ace->sid) &&
 		     compare_sids(&sid_unix_NFS_mode, ace->sid) &&
 		     compare_sids(&sid_everyone, ace->sid) &&
-		     (!authusers ||
+		     (!authenticated ||
 		      compare_sids(&sid_authusers, ace->sid)) &&
 		     compare_sids(&sid_owner_rights, ace->sid) &&
 		     !member))
@@ -1229,7 +1228,7 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 		if (!open_max && !member &&
 		    !smb_sid_equal(&sid, ace->sid) &&
 		    !smb_sid_equal(&sid_everyone, ace->sid) &&
-		    !(authusers && smb_sid_equal(&sid_authusers, ace->sid)) &&
+		    !(authenticated && smb_sid_equal(&sid_authusers, ace->sid)) &&
 		    !smb_sid_is_owner_rights(ace->sid))
 			continue;
 
@@ -1307,7 +1306,7 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 		    !(ace->flags & INHERIT_ONLY_ACE))
 			or_ace = true;
 		if (!compare_sids(&sid_everyone, ace->sid) ||
-		    (authusers &&
+		    (authenticated &&
 		     !compare_sids(&sid_authusers, ace->sid)))
 			others_ace = ace;
 		if (!compare_sids(&sid_authusers, ace->sid))
