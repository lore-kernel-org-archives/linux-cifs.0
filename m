Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880609;
	b=NFWkNBcC78Y1+Ye1wQX0nJryFOOurNfAWL2r4SIKNqza6Vd/KQnOrF4pgteYKVuDj4fd
	 mgNhN2WD805PhlrWFQF/8JVJs0aImn3wp0Rd5mhncSPK3X5C8p8qPqmMTzJzxBfVaF4uP
	 38A2edRI9OIhgBOG9Pmd6G2k2QC7x9vlNFVPRPy1xafGEJnZjkW0aBCv6FEEv6h6ViBqy
	 TyIDTL2a8pKMIl9kPEpXIyEwinj9nH3g7jclT6OTPlFGht4GnqgBZSeE+fEW49CS9veFQ
	 CSlD19q4/GC+gpW8pHxlqJ96sls6KuK6NHWG3wwqxB3SSqvrEQMZ+NsYp0Ua0XMdsdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880609;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=cb5RaRBK8+zAisoYZtNR6d4PVvPNTb6zqflbcm4xsLs=;
	b=HpeYPWyV2aGH/L44nAnguEloEgOX0GwZEnnk3oKHBc8HXMbV/ekxjCXG6Ou0kjNNAxFQ
	 6SozhsswAfIpkH44hXFDjm7MTEcuSovr/PglSyd1acI8Dg8es83065rVscMUoZxfRWKbt
	 snw0xUBIi4KpFBjoTpzCSrTiam9aXhDddgSZkNivnUovUv7Ozbn8BW4AN6fd0zjWrWJWN
	 bdd6xMECvh0dkkkLut6eYGFYEj61u7k4vdOCqQC9/tq6pXdyRRIhAdtcuVgfstrKP7g9r
	 3OZpqQfU6/aW4gwmk8CnlTaqGJ6qVmfQF4TLznWHBlgap8QhE5oUUFMBnu21bPcnSZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=g60PF7Mm;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E348606A31D
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 05:30:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E348606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=g60PF7Mm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=cb
	5RaRBK8+zAisoYZtNR6d4PVvPNTb6zqflbcm4xsLs=; b=g60PF7MmS2kYOcWWD7
	K0ORwWMv/oSZ2EZlLPlKM0MwnY5+vhO2Ki8PPhr1vPH7TtJyHbIM9Ldf1Ml8N0FG
	jO1KVdkyeit5+FpmLcqd6Ni0CNRHkCmY5Vs3IITHduOlaqMYoIqyvANeX+BI5wwG
	TOycCCe9sY84wjSSsJfTXDoTg=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3fyu9OBprxWPsNg--.47330S2;
	Thu, 10 Dec 2026 13:29:34 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org
Subject: [PATCH] ksmbd: check rights for requested security fields
Date: Thu, 10 Dec 2026 05:29:33 +0000
Message-Id: <20261210052933.439708-1-shawnq1@163.com>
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
X-CM-TRANSID:_____wD3fyu9OBprxWPsNg--.47330S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCF1UWrW3trWfCF18tw4UCFg_yoWrKw1xpF
	4qgry7Cr4Yvr13A348JaykZa45Kw1kW3W3Kr93KwnxA3Zavw4UuF4rtr909r17GasY9ayx
	KF45uryI9as5Ga7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jwVyxUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8R6erGsaOL7HiwAA3m

smb2_set_info_sec() accepts a handle when either WRITE_DAC or
WRITE_OWNER is present, regardless of which security fields the request sets.
A non-owner handle with only WRITE_OWNER can therefore send an otherwise
valid DACL-only security descriptor with DACL_SECURITY_INFORMATION and replace
the DACL. MS-SMB2 requires WRITE_DAC for that request. set_info_sec() also
consumes owner, group and DACL fields present in the supplied descriptor, so
check those fields against the handle rights too. On a writable ACL_XATTR
share, a permitted DACL update is stored when the share's filesystem identity
can update its ACL xattr.

Check the handle right for each requested security-information field and each
corresponding field consumed from the descriptor. DACL fields require
WRITE_DAC; owner and group fields require WRITE_OWNER. Requests or descriptors
that contain fields from both groups require both rights.

Fixes: 44df157a1183a7f746caa970c169255da5ac61f8 ("ksmbd: add a WRITE_DAC/WRITE_OWNER check to SMB2 SET_INFO SECURITY")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: ksmbd-smbacl KUnit suite on Linux 07aa4b02beee, x86_64/QEMU; 4/4 pass with the fix.
A regression test is available to maintainers privately.

Additional report and patch: https://gist.github.com/shaos26/6504fb2c3e673b19118b31bae2d83091

 fs/smb/server/smb2pdu.c |  7 +++++--
 fs/smb/server/smbacl.c  | 37 +++++++++++++++++++++++++++++++++++++
 fs/smb/server/smbacl.h  |  2 ++
 3 files changed, 44 insertions(+), 2 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index a5601d170d232..ee5ce83cf16de 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -9257,11 +9257,14 @@ static int smb2_set_info_sec(struct ksmbd_file *fp, int addition_info,
 			     char *buffer, int buf_len)
 {
 	struct smb_ntsd *pntsd = (struct smb_ntsd *)buffer;
+	int rc;
 
 	fp->saccess |= FILE_SHARE_DELETE_LE;
 
-	if (!(fp->daccess & (FILE_WRITE_DAC_LE | FILE_WRITE_OWNER_LE)))
-		return -EACCES;
+	rc = smb_check_set_sec_access(fp->daccess, addition_info, pntsd,
+				      buf_len);
+	if (rc)
+		return rc;
 
 	return set_info_sec(fp->conn, fp->tcon, &fp->filp->f_path, pntsd,
 			buf_len, false, true,
diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 6b5f22d6280c1..f1af205fe7d99 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -1860,6 +1860,43 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 }
 EXPORT_SYMBOL_IF_KUNIT(smb_check_perm_dacl);
 
+int smb_check_set_sec_access(__le32 daccess, int addition_info,
+			     const struct smb_ntsd *pntsd, int ntsd_len)
+{
+	const int dacl_info = DACL_SECINFO | PROTECTED_DACL_SECINFO |
+		UNPROTECTED_DACL_SECINFO;
+	const int owner_info = OWNER_SECINFO | GROUP_SECINFO;
+	bool need_write_dac, need_write_owner;
+	unsigned int dacl_offset, owner_offset, group_offset;
+	int sd_type;
+
+	if (!pntsd || ntsd_len < (int)sizeof(*pntsd))
+		return -EINVAL;
+
+	need_write_dac = addition_info & dacl_info;
+	need_write_owner = addition_info & owner_info;
+	sd_type = le16_to_cpu(pntsd->type);
+	dacl_offset = le32_to_cpu(pntsd->dacloffset);
+	owner_offset = le32_to_cpu(pntsd->osidoffset);
+	group_offset = le32_to_cpu(pntsd->gsidoffset);
+
+	/* The descriptor parser may consume fields irrespective of these flags. */
+	need_write_dac |= dacl_offset || (sd_type & DACL_PRESENT);
+	need_write_owner |= owner_offset || group_offset;
+
+	if (!need_write_dac && !need_write_owner)
+		return -EACCES;
+
+	if (need_write_dac && !(daccess & FILE_WRITE_DAC_LE))
+		return -EACCES;
+
+	if (need_write_owner && !(daccess & FILE_WRITE_OWNER_LE))
+		return -EACCES;
+
+	return 0;
+}
+EXPORT_SYMBOL_IF_KUNIT(smb_check_set_sec_access);
+
 /*
  * Return the rights in @want that @path gets from its parent directory:
  * DELETE if the parent's DACL grants FILE_DELETE_CHILD, and
diff --git a/fs/smb/server/smbacl.h b/fs/smb/server/smbacl.h
index bbd35948a3790..643c272beba8f 100644
--- a/fs/smb/server/smbacl.h
+++ b/fs/smb/server/smbacl.h
@@ -98,6 +98,8 @@ int smb_inherit_dacl(struct ksmbd_conn *conn, const struct path *path,
 int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 			__le32 *pdaccess, __le32 raw_daccess, int uid,
 			bool authenticated, bool strict);
+int smb_check_set_sec_access(__le32 daccess, int addition_info,
+			     const struct smb_ntsd *pntsd, int ntsd_len);
 int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 		 const struct path *path, struct smb_ntsd *pntsd, int ntsd_len,
 		 bool type_check, bool get_write, bool posix_open,
-- 
2.47.3

