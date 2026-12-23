Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012028;
	b=l+qscM91nQaOBEAQD+oSaTZMgTueA6xrRIQANmo+k+8XyV8jyhaZPFKfNJ8oSDuXU5sy
	 rFvfjhJFO4R76az2ceLsKyrPPWIsktiwyEBF6hqCUfhYBm1b87Jc3ZOvFwQzoz/sqLfTK
	 fIXwKR5r4vU6kQbmcYU8ZaRCKCPBwjNQ1i/nbKzYMICyqoUwkGZDQ9p0DLo5Dk0Slz0CC
	 CvRM1EcZI+d8cJHJnzHWTYb4Lv+zsyERHgU4V4Sc5ekUSM8wm3XGMj2lounjSb59SIJPN
	 IU9u6jvgdoYM6z4Lq98i4h/bw4VExTe07n5NWUUG4Fw+8As1vW2d4mt2kzrooFWZr2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=toFAYGttW2JEn/UsQOfZXgiff3ZgS6nsR43Z+05cWys=;
	b=PYfGfcyZqStwHCyRHQbzbqq0+6C9V85ngmGutAq5iYStsMZR2oeJb3r9dmFEhEBICFs3
	 ONL910VEhJG4bNadr+PhEYXR3tembnPGQc/bQCwmEDU5VrPICF6fbUTMIQhxfGGS45cuZ
	 P779330JgJk9yhmqG65SD2syoTs2CPN8Y7QKjiPu2ltxChOBDQ6IPVnns7AZXfyzgIPNi
	 moSUPSiNBeZulO6kicbZqj963Wf6Zh/MnVjVFR5lsqiAxsOjhB+55sEOTG84I3OIWcbiP
	 4GHU45s8WUgCGO5gEZY8RZVSkeikWTJMoHsIM1H6/9u/HK614jvI243ibQnmH4j72xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qZ3B9I7n;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F377606A333
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 07:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F377606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qZ3B9I7n
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so14147875e9.1
        for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 23:47:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012027; x=1798616827; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=toFAYGttW2JEn/UsQOfZXgiff3ZgS6nsR43Z+05cWys=;
        b=qZ3B9I7nvRoc9C1JvaGnLEixi8Wc+xzVV6iuwjbQC31u8fKZa8RR3dHcOxNBcqvcPd
         C7J6XYjjlDlt3dCBJURkVPDN/tyEgIq/d/Mosvb1NF61i+J/nT8fXD1aoLveZ1YxAUMK
         mR8Idl7IRjpdvNckR5FDAtohHoNpj3ru9KyDtis/MIESNkykY5Hv3UNjODksyWKGfQ8V
         r92e64xeVJNb+LN5TZVj9tNoBwJFNQlBKpBAxFVb/KnzqgtjO5SnpBw38OcA6zONPtDb
         Blz4PhcStGcFgXPUAms1wi5/VVzv6FdRxSf3yX280DJ2KkkdTzjYXG4wcHXOHMkcDZ+L
         b5iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012027; x=1798616827;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=toFAYGttW2JEn/UsQOfZXgiff3ZgS6nsR43Z+05cWys=;
        b=o5oOIJpQFccgemvNCsAEQmjlhi+VhXM590IDdcxvf+kWXu0yNEKMIS1NQhtfW31WZ7
         qRn/5/jNRk+VcxH6ytPrUWcOluA7xk8BJi57e991LjMNw0SCl0JwSQsnLsGDnpS/5SFE
         0DT4fkmLXvYLtVZiRcdnnQtBWH5AwJPnkt+wQvEVd5OHS94BnEhJlZKYsMRKjyGTWKe+
         U9Q8rAvRObUq1sBe5a+jjl9v6WtIo+GwZlbbWrR06a3ml3p9bicmjdSpxEMYOB/LPbs3
         bBo4BARYP4OapRspZUWIGTkOA9DAjdVCx3XViGryg6cYNIvh/fUaRDnrOe5wk0m6G0wN
         gpcg==
X-Forwarded-Encrypted: i=1; AL+hErFu1g0Ab+QzgPaVJD/deHE/NYoE80Vj/2sqpEZX5Cu0NEKuPJgox3iKC21DTWOQmWKMX+oFEyf+VWu8@vger.kernel.org
X-Gm-Message-State: AB4q+uHO65lE7Qz9PaaFZuJpRj+OI2/v7oZYAJ6Ou3wwU6uLZ14AZPJr
	DLKaNykZOT54QYJCGFya+J7q0KpRj7O7VKo92XMtZOGv8va3agSWIUnu
X-Gm-Gg: AZFdTZdN2Y32CmESt/p/Q0xqiBS7pJsXG25fKdX3zLjwV1Yxi80otfMsU0cER1TDieN
	wcFbP24RFjttRS5tn7izR3Rr5FjGDCXHkMA30eDW0SczgHUXl87rM5VIvfp3fpqVrobQyM50OmX
	2ciBO+2wU32JaY4fVc3aBRxQ8K5zdNUmfIIJJVSkZx1pIHx1UzGvwRZlICtdgK9ofEWeafzIhx7
	7vRN+zALgSSQcgxN4Lx20A8kIEhGxP9lajNt8wgVaVZUL8c/z4diPwvzDCbUyX80gbHcFkPObgs
	Si5Uf1TQnLtG1KFmBL9Sjk0Hv0XpFh7OMAIfs1DWfJnC8T4zLl26dOowA3u3dv7CEXkMvqGp4WK
	LT0s6Soh50RvrE4K5pycVhrYWSr6A2CGvxvqTYZIem5RbMZDQ81kD6ToO5v21DSKhXIRxknyzEd
	NgP3C73mH/OToU++vEleWA/wVRdO7I++KabrXCqvquTAytk2I+yOKW3IDmhid0/0In6RVn5bPxq
	1lPnHKTl0PUMOfbgTrquOtPFrlTXV7DxeygBE7CT+vFCtJB9LthW2iITV1fQQsvn/x38DTUY2K9
	YQnJTElXVjKuGhikQCwHpJ9qLzhtkSf0q/0OILiuZ8QPJ6DKBbMZRM3lAf+8xWbeQwKdGnFcquQ
	zBLgVJVRB7IG1OvHSGlw=
X-Received: by 2002:a05:600c:1989:b0:4bd:9efd:c3c0 with SMTP id 5b1f17b1804b1-4bdcf80cfe1mr86927995e9.0.1798012026646;
        Tue, 22 Dec 2026 23:47:06 -0800 (PST)
Received: from DESKTOP-PFSHGSH ([5.175.156.110])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm323071595e9.14.2026.12.22.23.47.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:47:06 -0800 (PST)
From: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Ian Bridges <icb@fastmail.org>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v3] ksmbd: check the stored DACL for delete-on-close opens
Date: Wed, 23 Dec 2026 10:46:57 +0300
Message-ID: <20261223074658.1563-1-fleyah33x@gmail.com>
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

Check the DACL for these opens too.

A delete-on-close open is now refused when the DACL refuses it, as an
open for DELETE without the option already is. This includes an open that
asks only for DELETE on a file whose DACL has no ACE for the caller, when
the parent directory's DACL does not grant FILE_DELETE_CHILD.

These opens now also reach the MxAc query, which fails the open when it
is refused. The query names no right, so it does not count DELETE from
the parent directory's DACL, and it leaves out ACEs for the caller's
groups. It would refuse an open that the DACL check has just allowed, as
it already does for an open for DELETE without the option. Report the
access that the open was granted instead, for all opens.

Found, and the fix and this changelog written, with an AI coding
assistant (Claude). Tested in QEMU over SMB3 with and without the patch.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Signed-off-by: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
---
Changes in v3 (after Sashiko's review of v2):
- Do not fail the open when only the MxAc query is refused. Reproduced:
  a delete-on-close open for DELETE with an MxAc context, where DELETE
  comes from the parent directory's DACL or from a group ACE, works
  without the patch, was refused with v2, and works now.

Changes in v2 (after Namjae's reply that v1 cannot be applied):
- Rebased directly on ksmbd-for-next 14be9d75aaad. v1 needed "ksmbd:
  check the DACL for the access an overwrite needs", which is not in the
  branch. The change is the same, without the part that removed code
  added by that patch.

v2: https://lore.kernel.org/all/20261223065728.1683-1-fleyah33x@gmail.com/
v1: https://lore.kernel.org/all/20261222124949.1663-1-fleyah33x@gmail.com/

This patch needs no other patch. It conflicts with v8 of my series that
starts with "ksmbd: count group ACEs in DACL order for MAXIMUM_ALLOWED",
which has the same MxAc change, and with v2 of the overwrite patch, which
changes the same lines. If you take this one first, I will rebase those.

Tested on ksmbd-for-next 4f1fc2af62f5 with smb2pdu.c and smbacl.c from
14be9d75aaad.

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
DELETE only, with an MxAc context:
  only the owner's ACE, parent directory Everyone
  full access: deletes, MxAc 0x00130089
                              -> deletes, MxAc 0x00010000
  same, without delete-on-close: denied -> opens, MxAc 0x00010000
  group ACE for DELETE: deletes, MxAc 0x00130089
                              -> deletes, MxAc 0x00010000
  same, without delete-on-close: denied -> opens, MxAc 0x00010000
The ksmbd KUnit tests pass. Durable reconnect does not reach this check;
that is from reading only. Not run: smbtorture.

I have a reproducer and can send it to the maintainers off-list.

 fs/smb/server/smb2pdu.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 7539955..8538957 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -5253,7 +5253,7 @@ resolve_path:
 		goto err_out;
 	}
 
-	if (file_present && !(req->CreateOptions & FILE_DELETE_ON_CLOSE_LE)) {
+	if (file_present) {
 		rc = smb_check_perm_dacl(conn, &path, &daccess,
 					 req->DesiredAccess,
 					 sess->user->uid,
@@ -5267,6 +5267,15 @@ resolve_path:
 						 0, sess->user->uid,
 						 ksmbd_user_authenticated(sess->user),
 						 false);
+			if (rc == -EACCES) {
+				/*
+				 * The parent or a group ACE may have granted
+				 * this open's rights, which the query does not
+				 * count. Report them, do not fail the open.
+				 */
+				maximal_access = daccess;
+				rc = 0;
+			}
 			if (rc)
 				goto err_out;
 
