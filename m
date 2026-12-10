Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880609;
	b=xxIvUk1iqFNx34CTOTQEha1uUGE0aRKIU0iM7fNhRdW/n/9Y20t7ToHWlxNZIPVtJbu9
	 SUDLXDZLQjeV/BodPMlD6QiKaPN6b3QGb9AFmQvZHgwORp7G4whFQY7i5irq2t1hwtLU+
	 xq6X05tX9MA+4wp5eWw7WXHrSMcw3Lndu6+7xnWDl2qsAdfMoRWMPlese3U11HeBffnqR
	 yAlAUKaAVHbm1Fza3R+kHWvfOjONMqSZdnFqPt3S1ZqmGZUBM0zv+1ueHgfz2D1SpM2gp
	 64sjpcjxR/P4TJm+lSKJm6l2QKANDD4KPuwMLHDPgHHub1VhhErnLiFZ7jdQHiyhZog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880609;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=jcL9839WD5981sOz1XznvcLokJll+w4XYFTfqfZheko=;
	b=mzKOXUSLuX4Na8yZ80PuDoGGBXsgwCh2n5UxHOgaNo8CBglyxzF+uIcotAR80OrQ6HPk
	 zOLQEwr6nRi/XWa6HYPUjmNu0oje7C/PlHTbdRlMeXiVJHt4SLbz+Ol2TKy7qUuAmr9Ry
	 PFoLycD/BukfiBocF9VKOPZgGfzIli1eJUBR2hTClsNPS1LzgUG0DDcbAfZzpyJxflr7R
	 HX3qaTQ95ozc6Il3GCHUMH/TFq0j0ZezVBEXMV/8RR3IVLtMZr5m3wozcm9z3GyDLOx3V
	 DPakNCRVNbzw3b8q3LpSVzAkMmKchtT1xF6vuTiay3DPuSNAxPVUeCPIxtbeH7ulohA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dBFKXJtc;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B61E5606A327
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 05:30:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B61E5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dBFKXJtc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=jc
	L9839WD5981sOz1XznvcLokJll+w4XYFTfqfZheko=; b=dBFKXJtcz7uhky5woh
	isLwlmD/MxISocIRAgANP4R33/jp39IFXilJMrJzTYjTNsj6qKOVoix6aZYx9t5X
	BCF91p7UCCcVyazJvSSuvgZ1RbMSkkrtaz9s6WBzQJQiUcFTpmfwSUbK5i/qkTBn
	LBwes2w8JvkTfD0X7/TvNUcMk=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgDXSHC2OBprBaD7Kw--.17743S2;
	Thu, 10 Dec 2026 13:29:27 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org
Subject: [PATCH] ksmbd: honor DACL denials on explicit opens
Date: Thu, 10 Dec 2026 05:29:26 +0000
Message-Id: <20261210052926.439685-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:PygvCgDXSHC2OBprBaD7Kw--.17743S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uFW5KrW7uF4DAF15uF45Jrb_yoW8tFWrp3
	9YqryvkrWrAFnrta92gw12vas09rs2qw1UW3Z2kw4qy3s3Xw4rXFy0gF1DKF15JFW5Jayq
	gr1jy347Aa18JaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jwuc_UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8hecqmsaOLfG+gAA3R

smb_check_perm_dacl() adds READ_CONTROL, WRITE_DAC, DELETE and
FILE_READ_ATTRIBUTES after evaluating the DACL for a non-strict access check.
An explicit SMB2 CREATE can therefore receive one of these rights even when
its DACL denies it. smb2_open() stores the returned mask in fp->daccess, so an
authenticated client on a writable ACL_XATTR share can use the unintended
WRITE_DAC right to replace a file's DACL when the share's filesystem identity
can update its ACL xattr.

Derive DELETE and FILE_READ_ATTRIBUTES from the parent DACL. Grant the
implicit READ_CONTROL and WRITE_DAC rights only to the owner when no applicable
OWNER RIGHTS ACE replaces them. An inherit-only OWNER RIGHTS ACE does not
apply to the current object.

Fixes: e5f42cb75772 ("ksmbd: support access-based directory enumeration")
Fixes: 42ac1f1917ae ("ksmbd: grant a caller what its groups and OWNER RIGHTS ACEs allow")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: ksmbd-smbacl KUnit suite on Linux 07aa4b02beee, x86_64/QEMU; 5/5 pass with the fix.
A regression test is available to maintainers privately.

Additional report and patch: https://gist.github.com/shaos26/f03a2f8f9373a85516e0564e728cd43c

 fs/smb/server/smbacl.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 6b5f22d6280c1..f1ae23558be7d 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -1624,7 +1624,8 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 			obj_deny = true;
 
 		if (!compare_sids(&sid_owner_rights, &ace->sid)) {
-			owner_rights = true;
+			if (!(ace->flags & INHERIT_ONLY_ACE))
+				owner_rights = true;
 			if (!is_owner)
 				goto next_ace;
 		}
@@ -1842,8 +1843,11 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 	if (strict) {
 		access_bits &= granted;
 	} else {
-		access_bits |= FILE_READ_ATTRIBUTES | READ_CONTROL |
-			WRITE_DAC | DELETE;
+		access_bits |= smb_parent_derived_rights(conn, path, uid,
+							 authenticated,
+							 granted & ~access_bits);
+		if (is_owner && !owner_rights)
+			access_bits |= READ_CONTROL | WRITE_DAC;
 	}
 
 	if (granted & ~access_bits) {
-- 
2.47.3

