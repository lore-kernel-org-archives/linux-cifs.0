Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942210;
	b=hm50kgStk+z9c5xnYTWgUn8Y5NNJpYlbCxhZaljpo3CpixcCIMuCUVB/P7Xj7sznToZS
	 IoRHr59p0RKW03aibyW5esAMqqLOZ4GEvX1BNNCqcFLkiMDdjfmcy+ic/b+ZJ9XAMaqbe
	 FDTeOOjCsMlUATTr7B6s6joIedUcT0c2icEezoRCgVMmQGL1kc+xklTCzeBRU6hHoSJxa
	 Bw/ufGfVKN1X8CQ3/P4iI8AzS6XmoFfYtBOsGplDSrTdzP7tJOa/mehAnNY6djG8h5xLa
	 wxtMzaVzE7ftERYViM/Te7I3/4z71HIbOJbeCBFRgwUXJahXfTiWL6eFPSuB+4q+8cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QZu/9ituXGFsqcMHTdtCAd4EfWzIuViApwa4SV1OAfA=;
	b=TZatoOnqZXcB5JEUwef/MuEBfiFx9mPCSeMQTbiChbsMhahQ3ncKkDgxN5DPhgVn+zML
	 fE/6bso11+F2vbnJBvrOM3t0ZHIbQMI43/wbt4lQXYxqIi2ni+r+3DH77h/Aa8dGR+4y1
	 aPkFdxI35euQ29MBxghfhY+ns4X646cYFYzQGpgqb6O/7sAwU7011csSFtoSzeW3ZpCfY
	 CEqkcNqiACXV3ja1g+D0B8sM8xsRdf0gV424292HTH1b1ABj2r7ACf6pc1j0gKgX2Q1I1
	 4oIhpR9h06GCZy8daXj8X1ilac/nI8hKTIbbvDN7cxyxXfxhV4pzbk+N37nMQzoUAbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ue+yghtY;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C744606A334
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 12:23:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C744606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ue+yghtY
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so5222825e9.1
        for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 04:23:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942208; x=1798547008; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QZu/9ituXGFsqcMHTdtCAd4EfWzIuViApwa4SV1OAfA=;
        b=ue+yghtY14EPsX7eiR9T1kLS5yg691JzxMW67jlAQa1hBo58ZslAHh3FtjfWWUHdQw
         qGCsNxE011AwN/riUfjWr6D37TqqlEDaYxcVhi+/5e+VTdT3FCXNTYqqDjKJDu0GhoSb
         uj8Twho2imqIiF0mdJ2WZDVxV8KJ1zJB8VCDdCzfwgNNlGT/WC5rDAdCDZZ6BRQcCzi1
         59UACWZwTeWT2DQV5C4qOHNg6go7gea6bVEX4UXIVwNbWlT90hYokxyPWy/ey2kmBn49
         /umYkPqRJELARQ9zWzZq7MFKgLWX/ieH8HWOkLnfqRy9BB1Q/ATKaqz+NODYPAsoN8Nm
         N4iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942208; x=1798547008;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QZu/9ituXGFsqcMHTdtCAd4EfWzIuViApwa4SV1OAfA=;
        b=Ik9jk1LV+hPLaiAGp3K+YUeiQXzGoMnl1n9/HjWM7caZbhHCfUMjy/jiE8Ew1lspjI
         3YUjF16W03dicItHsaTUaWAAaa+z4SWuiYMM69CbLgFLD0ow/82bOBZPA1uVteja6BcV
         //KBECW6RPctmFMPJYeESAsllhJvw2shXOBdJ+lNJG1XqNy2OMTy9uE6yAnSCXG1nNOS
         7+1z8AafBkb69p+KCItPCtg3RWCDTEOxpIGcfd8Ey4D3SAfGoFJS01QGpbPh5C7wZcl2
         vLnIwu3YBpwL7up90fCab+Q7rIMWg0AdOmFSO2CgfEm4wbglczalWxFSS6D3v2EsRLt4
         5QWw==
X-Forwarded-Encrypted: i=1; AL+hErFAHGD0bgkDowrCKK6fyoUuchEfkx/sJsr4Xk6htg/zO/y8EXs0Dw0kZ9z2XKtrfVbsXXHD/PySFU8A@vger.kernel.org
X-Gm-Message-State: AB4q+uHVRJ125i3TwHTUlsZS21ZWxcIku57dXyZHTNJ2WdGIsEgN2hGS
	akbL0V7HCZdWcMA7cLS/VA6kZLYYura7PmunHPgdJtj/MEv/7NYEmAxp
X-Gm-Gg: AZFdTZcEQguqFR88TtMmRrsEbaY6MaLhYQdK3hu+A3pnx63zV929MDJiV+ym8RknPXv
	TBgAZB98sVaBQXGBBel+c+fyNlreW7M/zjuNZw/zqfZ3vuChI3N67zdVIGjAzpJH4dxPy5Tq1/D
	jwnojdri38fKSgnlkme1sEEs07PuamF3MszDG8dzBXq1LC7xKS7rsZuekVWy4FsDSR3bSOggjhE
	8r5VhWcJnbWcDU/O9wN9dllr7uIH4GOQ8yubScmCUG8yDxRi1hzWVEW+leKcuhrWthOHM5yIOy1
	ht/0ikPqVeEJwBL/Tg/e3aj8I0saDW+80OP7P+86jNK9P9LHaZYsjU0Rai608kK3hUOLQ5W+Al5
	ZpFPrNg60GKOU75upO9QONX7s/FRKZlFsRR1q3mItUeEgqqy5hsVL5fKMX1az8ye7QVFGEdCahO
	j3WYZuzNOVGhlmDYhzhtEExT7nTY1MAXh3j6P7sHDjaB+zjilROGegxr5/Dvcy47r7e5KlWM0Ti
	CX2dpm6vy3mVWYkGMZu19K42heeqsbd8sRJTV65/lruiEbaKoy8iBfoqNebkdzyxquL/eVmMobU
	OCAm9xW4hUVx6ML62rg4PLbSer8SXmR43CV2pHXzWu9E3n2KGgM6WMvxPgdrj63MO+3V4ftlwYI
	=
X-Received: by 2002:a05:600c:3e0b:b0:4bd:ca55:7194 with SMTP id 5b1f17b1804b1-4bdcf8e81ecmr34997015e9.33.1797942207808;
        Tue, 22 Dec 2026 04:23:27 -0800 (PST)
Received: from DESKTOP-PFSHGSH ([5.175.156.110])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46fbcbdsm140676435e9.4.2026.12.22.04.23.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:23:27 -0800 (PST)
From: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hasan Flayyih Abdullah <fleyah33x@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Ian Bridges <icb@fastmail.org>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v2] ksmbd: check the DACL for the access an overwrite needs
Date: Tue, 22 Dec 2026 15:23:15 +0300
Message-ID: <20261222122317.2692-1-fleyah33x@gmail.com>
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

smb2_open() checks the stored DACL only for the access the client asks
for. FILE_OVERWRITE, FILE_OVERWRITE_IF and FILE_SUPERSEDE also empty the
file, but the disposition is not part of that check. The caller's right
to write is then checked only by vfs_truncate(), which uses the file mode
and POSIX ACL. They can allow writing where the DACL does not.

For example, the DACL can deny a Unix group FILE_WRITE_DATA and then
allow Everyone full access. A member of that group is refused an open
for FILE_WRITE_DATA, but an open for FILE_READ_DATA with FILE_OVERWRITE
succeeds and empties the file.

MS-FSA 2.1.5.1.2 requires FILE_WRITE_DATA for an overwrite, in addition
to the requested access. Check both against the same copy of the DACL, so
that a change of the DACL during the open cannot satisfy one check with
the old DACL and the other with the new one. Do not add the right to the
returned handle.

MS-FSA requires DELETE for a supersede instead. Checking that would not
help: for an open, smb_check_perm_dacl() adds DELETE for any caller that
an ACE for its own SID, Everyone or Authenticated Users matches. ksmbd
implements a supersede by truncating the file, and the sharing checks
already count it as a write, so require FILE_WRITE_DATA for it too.

Found, and the fix and this changelog written, with an AI coding
assistant (Claude). Tested in QEMU over SMB3 with and without the patch.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Signed-off-by: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
---
Changes in v2 (after Sashiko's review of v1):
- Load the stored DACL once and check FILE_WRITE_DATA and the requested
  access against that copy, in the new smb_check_open_dacl(). v1 loaded
  it twice, so another client could change it between the two checks.
  Reproduced with a 300 ms test delay after each load: a DACL that denies
  read was replaced with one that denies write during the open. v1
  emptied the file, although neither DACL allows that open. v2 refuses
  it. Each check still reads the file's owner and, where no ACE names the
  caller, Everyone or Authenticated Users, the POSIX ACL.
- This also removes the second load. In the same test build, an overwrite
  without a maximal access context loads the DACL once, and loaded it
  twice with v1.
- FILE_WRITE_DATA is not just added to the requested access, because
  without my series below, group ACEs do not count for a
  MAXIMUM_ALLOWED request.
- An open with FILE_DELETE_ON_CLOSE skips the existing check, so
  FILE_WRITE_DATA is checked alone there, as in v1.

v1: https://lore.kernel.org/all/20261222114810.817-1-fleyah33x@gmail.com/

Tested on ksmbd-for-next 4f1fc2af62f5 with smb2pdu.c and smbacl.c from
14be9d75aaad, alone and on top of v6 of my series that starts with
"ksmbd: count group ACEs in DACL order for MAXIMUM_ALLOWED". It applies
with or without that series. Unpatched mainline 07aa4b02beee has the
problem too.

An overwrite or supersede that asks only for attributes is now also
refused without FILE_WRITE_DATA, although ksmbd did not truncate the file
for it. I have a reproducer and can send it to the maintainers
off-list.

 fs/smb/server/smb2pdu.c | 25 +++++++++++++++---
 fs/smb/server/smbacl.c  | 58 +++++++++++++++++++++++++++++++----------
 fs/smb/server/smbacl.h  |  3 +++
 3 files changed, 69 insertions(+), 17 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 7539955..4d6eb97 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -4728,7 +4728,7 @@ int smb2_open(struct ksmbd_work *work)
 	int share_ret, need_truncate = 0;
 	u64 time, alloc_size = 0;
 	umode_t posix_mode = 0;
-	__le32 daccess, maximal_access = 0, file_attrs = 0;
+	__le32 daccess, maximal_access = 0, file_attrs = 0, needed = 0;
 	u32 dos_attr;
 	int iov_len = 0;
 
@@ -5253,9 +5253,28 @@ resolve_path:
 		goto err_out;
 	}
 
+	/*
+	 * An overwrite needs FILE_WRITE_DATA even if the client did not ask
+	 * for it (MS-FSA 2.1.5.1.2). So does a supersede here, which ksmbd
+	 * implements by truncating, although MS-FSA requires DELETE for it.
+	 * The handle does not get the extra right.
+	 */
+	if (!stream_name && file_present && overwrite)
+		needed = FILE_WRITE_DATA_LE;
+
+	/* The check below is skipped for delete-on-close */
+	if (needed && req->CreateOptions & FILE_DELETE_ON_CLOSE_LE) {
+		rc = smb_check_perm_dacl(conn, &path, &needed, needed,
+					 sess->user->uid,
+					 ksmbd_user_authenticated(sess->user),
+					 false);
+		if (rc)
+			goto err_out;
+	}
+
 	if (file_present && !(req->CreateOptions & FILE_DELETE_ON_CLOSE_LE)) {
-		rc = smb_check_perm_dacl(conn, &path, &daccess,
-					 req->DesiredAccess,
+		rc = smb_check_open_dacl(conn, &path, &daccess,
+					 req->DesiredAccess, needed,
 					 sess->user->uid,
 					 ksmbd_user_authenticated(sess->user), false);
 		if (rc)
diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 25a7e3c..28a619d 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -1108,14 +1108,14 @@ static unsigned int smb_parent_derived_rights(struct ksmbd_conn *conn,
 					      bool authenticated,
 					      unsigned int want);
 
-int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
-			__le32 *pdaccess, __le32 raw_daccess, int uid,
-			bool authenticated, bool strict)
+static int smb_check_perm_sd(struct ksmbd_conn *conn, const struct path *path,
+			     const struct ksmbd_sd *sd, __le32 *pdaccess,
+			     __le32 raw_daccess, int uid, bool authenticated,
+			     bool strict)
 {
 	const struct mnt_idmap *idmap = mnt_idmap(path->mnt);
-	struct ksmbd_sd *sd = NULL;
 	struct posix_acl *posix_acls;
-	int rc;
+	int rc = 0;
 	struct smb_sid sid;
 	int requested = le32_to_cpu(*pdaccess & ~FILE_MAXIMAL_ACCESS_LE);
 	int granted = requested;
@@ -1140,15 +1140,6 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 	vfsuid_t vfsuid;
 
 	ksmbd_debug(SMB, "check permission using windows acl\n");
-	rc = ksmbd_vfs_get_sd_xattr(conn, idmap, path->dentry, &sd);
-	if (rc) {
-		if (smb_no_stored_sd(rc))
-			rc = 0;
-		else if (rc != -ENOMEM)
-			rc = -EACCES;
-		goto err_out;
-	}
-
 	if (sd->dacl != KSMBD_ACL_PRESENT)
 		goto err_out;
 
@@ -1415,9 +1406,48 @@ check_access_bits:
 
 	*pdaccess = cpu_to_le32(granted);
 err_out:
+	return rc;
+}
+
+/*
+ * Check @needed, if it is not zero, and *@pdaccess against one copy of the
+ * stored DACL. @needed is not added to *@pdaccess.
+ */
+int smb_check_open_dacl(struct ksmbd_conn *conn, const struct path *path,
+			__le32 *pdaccess, __le32 raw_daccess, __le32 needed,
+			int uid, bool authenticated, bool strict)
+{
+	struct ksmbd_sd *sd = NULL;
+	int rc;
+
+	rc = ksmbd_vfs_get_sd_xattr(conn, mnt_idmap(path->mnt), path->dentry,
+				    &sd);
+	if (rc) {
+		if (smb_no_stored_sd(rc))
+			rc = 0;
+		else if (rc != -ENOMEM)
+			rc = -EACCES;
+		goto out;
+	}
+
+	if (needed)
+		rc = smb_check_perm_sd(conn, path, sd, &needed, needed, uid,
+				       authenticated, strict);
+	if (!rc)
+		rc = smb_check_perm_sd(conn, path, sd, pdaccess, raw_daccess,
+				       uid, authenticated, strict);
+out:
 	kvfree(sd);
 	return rc;
 }
+
+int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
+			__le32 *pdaccess, __le32 raw_daccess, int uid,
+			bool authenticated, bool strict)
+{
+	return smb_check_open_dacl(conn, path, pdaccess, raw_daccess, 0, uid,
+				   authenticated, strict);
+}
 EXPORT_SYMBOL_IF_KUNIT(smb_check_perm_dacl);
 
 /*
diff --git a/fs/smb/server/smbacl.h b/fs/smb/server/smbacl.h
index b14bbae..b530360 100644
--- a/fs/smb/server/smbacl.h
+++ b/fs/smb/server/smbacl.h
@@ -102,6 +102,9 @@ static inline bool smb_no_stored_sd(int rc)
 	return rc == -ENODATA || rc == -EOPNOTSUPP || rc == -EINVAL;
 }
 
+int smb_check_open_dacl(struct ksmbd_conn *conn, const struct path *path,
+			__le32 *pdaccess, __le32 raw_daccess, __le32 needed,
+			int uid, bool authenticated, bool strict);
 int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 			__le32 *pdaccess, __le32 raw_daccess, int uid,
 			bool authenticated, bool strict);
