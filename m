Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056935;
	b=bYHUM6E/XxcgI4oO7n35AATD2KGQVR9NvKUOlTKNiJyqc/KyU77mNXFjfYirnt3Z865Y
	 wDSaVQJKA0mTRM0V/s8laIZUfVuRttOL7WrOmf45MfoykHU3fb2cMWw7cfdSB9ufiy88X
	 B60YV5wntV8hgDJqxpL9jzwYp0kx3OCKgBR3seK0A5ElVtJvO/lEeFNFyc/Mu/YgeaKl0
	 apBZ4NpPB23Sm3/CgGU9dr5s219u92mecbtlBqso3ZHKsfkpVVdw2t0urLLQmw3Z0ESB2
	 QAcaAJYBLkYzNRM3C4uSVjrhMTY9F+tIQEXsjT2FGTD3Ssb+sn0OT/XeT/Z7ukaaafA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056935;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=T9cHGP4zV2ateAS3Poh1HCpzIAsL55WcbHb9FhQv4NA=;
	b=Z59ZVmw4qGd4PfszROCDQaLJrfXuHNqgvr90ZA55Ib2casiObY4jEbDx4btmBvYYwYC5
	 yCLdeYqxyuFQ1pUMXDZ5x0j2VTizl+QRRee1WRk0W0JYVU1fTDA1dPxbKEv7HB3sizzUb
	 sPpCtwcWFpYdfiC4eWKi9+S6Vak95hTHGxVgQDLd9k+YZ5qrdea6fQr8Qbc2Nyx+07mR8
	 rSqyuaWtrc7fP4oBwZgFf26c2iymCibxtcKqyaZO5rkv4af+LIKfP3i6FNPiXnGfv38q1
	 Bq//zMqYyBaWL5jshp4NiovxaxCr3gu050MxhDd1PSMUNC1DlM4choidJOUUXHjhWUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=ctkPOKH6;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=tHpOb9N+;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2F6E606A31C
	for <linux-cifs@vger.kernel.org>; Mon, 30 Nov 2026 16:42:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2F6E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=ctkPOKH6;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=tHpOb9N+
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 044B47A02A7
	for <linux-cifs@vger.kernel.org>; Mon, 30 Nov 2026 11:42:13 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Mon, 30 Nov 2026 11:42:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm3; t=1796056933; x=1796143333; bh=T9cHGP4zV2ateAS3Poh1H
	CpzIAsL55WcbHb9FhQv4NA=; b=ctkPOKH6pTFLnuuVMxN3Q9TbfiCGiGN4XH4X7
	pmrBw2rgCw+r9RCg3yQqv/4rsPmnapNXGXZdm6sGGwdjxUHxMOgAZvMD8b68ouVn
	Y/5XPS3kxRXKcPP8YVvP3cBXPFEl2lwuh5mInU9DgIkEpdOJfTa3cJokn6TVq0he
	TxNz3vLEQnvTWz+DAjTwXjwQwLKWm0CRtoR5LQgJTBGj1zyt/vKWkEVUN9A/zKM9
	ORkg75IMUYZCNoqtzsTPzrL9ylr0OG1AqCHvloInjYJsDg/ALhdGu8ykDcd4EZs9
	E4sreEJk16w/4Lhewim9/gAL5ddP6zh7zHsdo3C9znZLO1teA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796056933; x=1796143333; bh=T9cHGP4zV2ateAS3Poh1HCpzIAsL55WcbHb
	9FhQv4NA=; b=tHpOb9N+BiwopnCJ/RrX3YDl2cXlPFPCOYeNfqqGSiLlLe5BkTt
	s5mk8HigMoHoJ8tOrhXlbdsSxnr8/nUqVoEFZuBTd2TMLNggy2/zfMf5t+jCJfJH
	nG4XblLy1Jo5W4fYc/Cic24XB6Kc6pbrPn4faPz4HNwd2uF9yn1gSgJ6matbOLCr
	KmZgXeXDRUlWhk+DpACjbTxsckSfWr/LnFFdqpEKxJuH2fzP6xQPacI4dyIRgycs
	F31eOfXzI1VF/gIE2XHq2NppRIK2Hn1cbWhep8pg5ohsu5eq2f87VX4u2ehA7VB9
	tfH2175FGint+q6DGis2jFWLCqtaZS3awqg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796056933; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:v9t/+paX92M2WcBxiFR9tucn0YWzy7h1M7lhrZRelbecW5K
	Fuj/Zyt/phrLK8kpnlD/pLDkgCL0v4buE+BcEqjgtaUoWIMBtUJrKflWwiZf+7po
	FzTtqFHcWxesUVYB20agLQkHQJLNE2Ti6o75nfZ/RWmhxxKu8NjCxya4N2ljKLuT
	oQxJCIreuRagneuCPyzjwyXfXGtoE7sLUCztHAAU1FOXZlZbg2P17+9ML2BiarT2
	8/rcnT/j2JKH/972zoNF7m0WyBTeyCzVYtBTlR4HKlGLD7kMgxwvQ/tkT0zo92Om
	+XY7xxzMiAhoCQNyz0MSnMK1/q9SqPZwOqjP/YQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:G+068OU+YeZm2dW5p7MAYGMADz6rx1AjZ2AnOu60b/Q=:Ew9sXi0I1MPBi3LDGAtc7/5WF5e6IY64CoSSfsM8Jdk=;
X-ME-Sender: <xms:ZKcNa39MKBHkXpo1l4x57rq8LiHNu0PYpbPTtL3TJz2R-6zefM-PvA>
    <xme:ZKcNa0YaprhnZS2oAIri-B_XQGxntC27U9Gg9i_X0q515wK1b1Md8LTqGvgiXwDuk
    v23VZEtNveokM4QHAjXPV9yi_6j8TkOuTC-XQvM_-nNx-JZgZ-Z5p9t>
X-ME-Received: <xmr:ZKcNazPokA6R3aIJ7ZZ5zGwfuarkhacI5ueejjNE2K3Au4Ixt3GeDXknn8dQN2Ta>
X-ME-Proxy-Cause: dmFkZTEALIrgoNKTY5MCYOWGGQPRtUXNH8Igb5ybK5pdMDTBVJgdWr/GKDSjK1vAO2BkZ4
    EGrZTCGNUMC0b3poPrKNgW5eEphUHLFdhzNBr0i/5I8KU5pjl9OhFm8qULw8dLjuHqwNuO
    PBRJCmQuQZW33q0nFtlHx7EWDl8d82rcDo8huAXNM7fIT7qCbmc96D1LOD28QfH1n3j7N1
    xZiDPMpzWlz5TrXzbbJCp3jeIupySPcmA+R2Iw2pEk+oqmabgtTF0FfVa/T4kunSlgD9dY
    TNBAzmnrgUpDfZ2H8QYh47grQ0oER1TeWMmq9cc71StJIKJsitT9O0/MlwJsC8e1HEgjMI
    uJCOASDdKFlkz8hsYs50lSraCv1Ks8p4lP6U31L9wGbZoUWDFyxSq6EBjq2/ZfhfLUL82r
    ezPUZhTSUposSk8srJnMpGWhQ2+6fs5/3XpfN28jNq41IIZiYslynYnjsUXMhCUJGZG/cE
    62FkrLtXev6MEJ7BkBIlfDEFEl5O7N2y5WpTLhqnldN24BMkiHQLIQ0EWCFipTKffzcN9s
    Xzpa6O4sQqCnBhVvebCZkwsWsqYgoY2Hw/bJFtGuOGPahK+dGGb4z+fJEqWGrVqSmHy6Nc
    gt6amuzbz5wIP175bTgbkwGeYq5vsTYeh+HxohJQFGX6r2QiNTeu4ZFmRuQA
X-ME-Proxy: <xmx:ZKcNa4APov8kQmUvczkAKYl9_G-u4TAffNzVHyyeyvWzELYnrrpebQ>
    <xmx:ZKcNayL1xy_DUb9AAXSeAYBaN-2uQ7wkuDfNjRknpem-0OIqeW3jkQ>
    <xmx:ZKcNa5PmIAQkJCQtUrEMAVbVq1PgbauT_zCTqqYpifQtq7RURtD-rQ>
    <xmx:ZKcNa478Ou711VbKdZrRo7mMKciaIUZ7eLwN38gCAQ5rdtgkI1YB_Q>
    <xmx:ZacNa-SHFfDX_--apTUz13-o98BBb1dtiV6XMfLIGuY2T-UxrNAp0Mf8>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 11:42:11 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: [PATCH] ksmbd: fail a rename that replaces a directory or a read-only file
Date: Mon, 30 Nov 2026 10:42:04 -0600
Message-ID: <20261130164204.2102440-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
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

A rename with ReplaceIfExists onto an existing read-only file
succeeds, and the read-only file is replaced. A rename of a directory
onto an existing empty directory also succeeds, and the directory is
replaced.

Fail a rename that would replace a directory or a file with the stored
read-only attribute with STATUS_ACCESS_DENIED, as MS-FSA does. A rename
of a file onto a directory, which failed with STATUS_INVALID_INFO_CLASS,
and a rename onto a non-empty directory, which failed with
STATUS_DIRECTORY_NOT_EMPTY, now also fail with STATUS_ACCESS_DENIED.

A POSIX rename keeps the POSIX behavior. On a share that does not store
DOS attributes, the read-only attribute is not checked.

Signed-off-by: Ian Bridges <icb@fastmail.org>
---
Tested on ksmbd-for-next 87ff512becd4, on x86_64 with KASAN. A script
sent each changed rename and the ones that are not meant to change,
POSIX renames among them, to the base and to the patched server. Each
changed rename got STATUS_ACCESS_DENIED and left both names as they
were. The others gave the same results as on the base. smbtorture gives
the same results as on the base, and KASAN reported nothing.

The check reads the stored attributes of the target with the caller's
credentials. If the caller cannot read the target file, that read fails
and the read-only attribute is not checked. The rename then replaces
the target, as on the base. ksmbd also reports such a file to that
caller without the read-only attribute.

This patch was developed with LLM assistance.

 fs/smb/server/vfs.c | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
index 35d449ee3dae..bcabb6515f0f 100644
--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -762,6 +762,19 @@ int ksmbd_vfs_check_rename_share(struct ksmbd_work *work,
 	return err;
 }
 
+/* Whether the DOS attributes stored for a file include read-only */
+static bool ksmbd_vfs_is_readonly(struct ksmbd_work *work,
+				  const struct mnt_idmap *idmap,
+				  struct dentry *dentry)
+{
+	struct xattr_dos_attrib da;
+
+	return test_share_config_flag(work->tcon->share_conf,
+				      KSMBD_SHARE_FLAG_STORE_DOS_ATTRS) &&
+	       ksmbd_vfs_get_dos_attrib_xattr(idmap, dentry, &da) > 0 &&
+	       da.attr & FILE_ATTRIBUTE_READONLY;
+}
+
 int ksmbd_vfs_rename(struct ksmbd_work *work, struct ksmbd_file *old_fp,
 			     char *newname, int flags)
 {
@@ -820,6 +833,20 @@ int ksmbd_vfs_rename(struct ksmbd_work *work, struct ksmbd_file *old_fp,
 		goto out3;
 	}
 
+	/*
+	 * An overwrite rename does not replace a directory or a read-only
+	 * file. A POSIX rename follows the POSIX rules instead.
+	 */
+	if (!old_fp->is_posix_ctxt &&
+	    !(flags & (RENAME_NOREPLACE | RENAME_EXCHANGE)) &&
+	    d_inode(rd.new_dentry) &&
+	    d_inode(rd.new_dentry) != d_inode(old_child) &&
+	    (d_is_dir(rd.new_dentry) ||
+	     ksmbd_vfs_is_readonly(work, rd.mnt_idmap, rd.new_dentry))) {
+		err = -EACCES;
+		goto out3;
+	}
+
 	err = ksmbd_vfs_check_rename_share(work, old_path);
 	if (err)
 		goto out3;

base-commit: 87ff512becd45a08c44fd47a9f03e607af9ef6bd
-- 
2.47.3

