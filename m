Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975496;
	b=XHd8QlhM9apog4cZ9LGrQUHWcoF0CAgVIoTJLT0Zy+dfyAiXT5rqkrPgztNJ1uEtV+gc
	 3VlprMzR/ng01ss2jGIiRQhMEj64KnW3YP8zLqPBi3T8vEXOUsv2qGYIKtIelBns6JuQQ
	 fvfyrWEOQYz3xrFUTAQXivzh50cA8di/TvX8+WaGgmCJy3Y3A6q1UImWXZ4QZ+Dj5Snke
	 +vyp5uq0BrCuGNC/rblfSAX0Vp4MphlyTcAuinWLvrcjz34WAJU40TEzNWrrU+4VF7yuy
	 wdksUVhWdK+osxtYHs3L/vweLi+XIZPIgkBzZrvuHReLHoeUwOTHj4AXXxzToL03zGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m+i/nepbCFl7RPe+t5aYShKPd8NjUykskNCI+x2K9bU=;
	b=m4eojzv6/0q71RmgrCbHPnDbTi5tBiIAhV7Z8d1NsnPD0DG4SFGAv3dsgO5sn/IcB99F
	 9D0HIkpHmdOmuFxnO3QEfCQ2lMRDR63nB7nIG/P6cntxiplmgh/cg9tpgoLN4kgYDdJ9/
	 eFBlcHGT1Y/1X0eUzqPqzzgHMusSBpwViPudN9B/93VnFkCcoGNh0DAQ6TexUBe4Dnenw
	 ulK3lP5ppliaZfnmNF/uikFoJPydc+kB/fIsIugK5SKbNKovOsLuNTKS0hJDvsyxDUyLP
	 TP2FeVWZCXRcx4DxlOx99mMv+fQHU3ZS7R9OikKkGqIwBgnh1pEPPxQVTnVxm7PWzxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KCMEGDMY;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B68606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 07:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57B68606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KCMEGDMY
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so348108f8f.0
        for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 23:51:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796975495; x=1797580295; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m+i/nepbCFl7RPe+t5aYShKPd8NjUykskNCI+x2K9bU=;
        b=KCMEGDMYaWHU1S9DaFDIJGRRLbAd5pEuJz3SO5RfY/ccZODNuMpcQda9xzQJ1f0lW0
         Qn3NwMVRZ1l9r+Yg/7zm8vywrf0cVa4UGxCh2PBkUOYth4eFZsjE9DyJzWt+msORAqH/
         kSr+kK2DlrODP3NkUaldcGY/9Oeag2VoIRhJJ1mmtPKEiGg+9H6aFL8+NNtBrB9XDYgc
         qcwf7zo23BuW4knNqMHegRtZQ+D2H+MNaxCTnr35be90B8HcTqurkhOMtHAyM5aCotiM
         o+b2Os4NqPw+IwGJ1niCWX25pno6oWHqGUZyk1IokoWjxtG1JLVyvg3LFf27ge7Nz1Sl
         U1UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975495; x=1797580295;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m+i/nepbCFl7RPe+t5aYShKPd8NjUykskNCI+x2K9bU=;
        b=nVucaUkU/s6KY47vFLbZFCeWGtUkDThgaXeV7y6qJN+mcaJ2VH1ykqIj2247U6x0Xa
         ydMqsslwnqxB99+09GoJSZLhgltWeVPtwHKkSSyNoU3yu82aR6szLKcU4zmmfaubeS58
         DAKG9ezj+B8r3DqyaDjmalaHexsKXi1FCjyDug1Qr5nSqpvwPVcbR9Xh2ZUnozuIAGGQ
         tQqeaCupoOXXFhviQnikr1Xhf/EVwszIZrpMk6OuhDbztmCQ9r4SmF/BMlGLav4j4NNp
         zv5n3/Yyh24GowrDcILNFb0c/xCDEOTPQguwGqUQVTurhGw0Yqm1o4xXnWtaoVskFEoz
         G6WA==
X-Forwarded-Encrypted: i=1; AL+hErE28xcnFSqbiYYVDA/qoTG09VJ5IoO0WAoJtqzXqT1jyFfzt/X5NTYN6Xa3uPoCINj+ICoSThU9vHTF@vger.kernel.org
X-Gm-Message-State: APuU4Z8997bxm8Ef/ZJGPJihTy/JukCmD3Hm5a3ubtVGZmTPoPNLxuf3
	V2DS5M23NnMUSzhTxz/CWGhUK/XgZ/NkjrBs3HDXsDRynLXnEFf/k0Of
X-Gm-Gg: AZFdTZfXFz/uCnLImyxPwl5QpWe0gJ06ouo+9qHiqhY6o3or51N8uWvOlxnCQ0vK+Cj
	C9C188PI3OcSe7oZUNk04RGnex5okZGUNYDlxTtpot6ELxdQWhQmeTwddlRt5M3tcoaObQgkvip
	dnNMAY5epRl9B5XHOzehErIukFI6U9BS265gGdxeTNoxw/R31wB5zdfwtsgw4ZN3SJeEgeba2eh
	WVulGAXnu8eEzA839vKG5xHgGlCU+TO/nqPJX7BxIs7amQ+zwQe8DkIeMzwbPeis0YZ9tVZvKww
	pn0ArT75+a3X3hVY+Ultz8H0lzJQSQqFycIi6fHED7ZUcukJU5a0M5A21z5Rh2svoqs0DVNmSK9
	fJ0exrKnlILZrb+wUsFJoIy8O9dg3ZdTj63MPfP64iynUZTpmEeQ6MfQVwgkBxPp6VWDCTaC4tv
	zVX7nKVSTPqrBP18rg+L7dXZzcp8WTkNpgxHOZmALsRlw5kU/gAzhqs2ycXC812Cbq0vPAHR/ca
	37vYw13M7d3AfthaW6BpKMPgxmzLASYcLYySmUJfdOyY5DcYqv50kOEdZOWMI3LwFJgXlpiXJ+W
	a2Y03JsuqBqg/4uM3alNFZD4turZ5W+e1+1zghMAt93Kukq9A4vQ/Q==
X-Received: by 2002:a05:600c:8107:b0:4af:c210:5b3f with SMTP id 5b1f17b1804b1-4bc27a30b36mr29251485e9.24.1796975494426;
        Thu, 10 Dec 2026 23:51:34 -0800 (PST)
Received: from DESKTOP-PFSHGSH ([223.25.121.43])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a774ab3sm29758095e9.4.2026.12.10.23.51.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:51:33 -0800 (PST)
From: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hasan Flayyih Abdullah <fleyah33x@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Ian Bridges <icb@fastmail.org>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v2 1/2] ksmbd: count group ACEs in DACL order for MAXIMUM_ALLOWED
Date: Fri, 11 Dec 2026 10:51:20 +0300
Message-ID: <20261211075125.151-1-fleyah33x@gmail.com>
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

For an open that asks for MAXIMUM_ALLOWED, smb_check_perm_dacl() skips
allow and deny ACEs for the caller's Unix groups. A caller whose access
comes only from a group ACE is refused, and a deny ACE for its group
does not limit what the other ACEs grant: with a DACL that denies
FILE_READ_DATA to the guest's group and then grants Everyone read, the
guest is refused an explicit read but reads the file with
MAXIMUM_ALLOWED.

Count group ACEs in DACL order for MAXIMUM_ALLOWED too.

Commit 42ac1f1917ae ("ksmbd: grant a caller what its groups and OWNER
RIGHTS ACEs allow") left them out because smb2_open() turns the result
into the open's access and checks it with inode_permission(). A group
ACE that grants write or DELETE on a file the caller cannot write, or in
a directory it cannot write, would then fail an open that succeeds
today. In smb2_open(), drop the read, write and DELETE rights of a
MAXIMUM_ALLOWED result that ksmbd_vfs_query_maximal_access() does not
give, unless they were requested explicitly. This also lets such an
open succeed when those rights come from a user or Everyone ACE.

Fixes: 42ac1f1917ae ("ksmbd: grant a caller what its groups and OWNER RIGHTS ACEs allow")
Signed-off-by: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
---
Changes in v2:
- New patch. Namjae pointed out that with v1 a guest whose read access
  comes from a Unix group ACE is refused when the DACL also has an
  Authenticated Users ACE, because the group ACE is skipped for
  MAXIMUM_ALLOWED, and that the MxAc query fails the CREATE the same
  way. This patch counts group ACEs first, so 2/2 does not take that
  access away.

v1: https://lore.kernel.org/all/20261210184233.287-1-fleyah33x@gmail.com/

Found and written with an AI assistant (Claude, model claude-opus-5-5);
I reviewed and tested it.

Tested on ksmbd-for-next 4f1fc2af62f5 with KASAN in QEMU, ksmbd-tools
3.5.6, a guest mapped to nobody:nogroup, and a group ACE for
S-1-22-2-65534. Guest MAXIMUM_ALLOWED, before -> after this series:
  file with group read + Authenticated Users read:   read -> read
  same file, FILE_READ_DATA + MxAc context:         opens -> opens
  file with only a group GENERIC_ALL ACE (mode 774): denied -> read
  deny group FILE_READ_DATA, then Everyone read:     read -> refused
With v1 alone the first two are refused. No KASAN reports. Not run:
smbtorture, anonymous sessions, the smbacl KUnit tests.

 fs/smb/server/smb2pdu.c | 20 ++++++++++++++++++++
 fs/smb/server/smbacl.c  | 18 ++++++------------
 2 files changed, 26 insertions(+), 12 deletions(-)
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 876b15a..516d193 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -5261,6 +5261,26 @@ resolve_path:
 		if (rc)
 			goto err_out;
 
+		/*
+		 * The DACL can give MAXIMUM_ALLOWED read, write or delete
+		 * rights that the VFS does not, for example through a group
+		 * ACE. Drop the ones not requested explicitly, so that the
+		 * inode_permission() checks below do not fail the open on them.
+		 */
+		if (req->DesiredAccess & FILE_MAXIMAL_ACCESS_LE &&
+		    !(daccess & FILE_MAXIMAL_ACCESS_LE) &&
+		    !S_ISDIR(d_inode(path.dentry)->i_mode)) {
+			__le32 vfs_access, asked;
+
+			asked = smb_map_generic_desired_access(req->DesiredAccess);
+			ksmbd_vfs_query_maximal_access(idmap, path.dentry,
+						       &vfs_access);
+			daccess &= vfs_access | asked |
+				   ~(FILE_READ_DESIRED_ACCESS_LE |
+				     FILE_WRITE_DESIRE_ACCESS_LE |
+				     FILE_DELETE_LE);
+		}
+
 		if (maximal_access_ctxt) {
 			maximal_access = FILE_MAXIMAL_ACCESS_LE;
 			rc = smb_check_perm_dacl(conn, &path, &maximal_access,
diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 25a7e3c..53e9923 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -1132,8 +1132,8 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 	bool maximal = *pdaccess & FILE_MAXIMAL_ACCESS_LE;
 	/*
 	 * MAXIMUM_ALLOWED requests that are not strict match every session
-	 * against Authenticated Users and do not count ACEs for the
-	 * caller's groups. Strict ones match SIDs as explicit requests do.
+	 * against Authenticated Users. Strict ones match SIDs as explicit
+	 * requests do.
 	 */
 	bool open_max = maximal && !strict;
 	bool authusers = authenticated || open_max;
@@ -1185,8 +1185,7 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 
 	/*
 	 * Evaluate the DACL in order (MS-DTYP 2.5.3.2). access_bits collects
-	 * the result for the ACEs that apply to the caller, without its groups
-	 * for a MAXIMUM_ALLOWED request that is not strict. grp_granted
+	 * the result for the ACEs that apply to the caller. grp_granted
 	 * collects what ACEs for the caller's groups, or OWNER RIGHTS for the
 	 * owner, grant. It is used when the SID lookup and POSIX ACL fallback
 	 * below do not decide.
@@ -1232,13 +1231,10 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 		switch (ace->type) {
 		case ACCESS_ALLOWED_ACE_TYPE:
 			grp_ace |= counted;
-			if (counted)
+			if (counted) {
 				grp_allowed |= bits;
-			/* An open's MAXIMUM_ALLOWED takes no group grants */
-			if (open_max && member)
-				break;
-			if (counted)
 				grp_granted |= bits;
+			}
 			access_bits |= bits;
 			break;
 		case ACCESS_DENIED_ACE_TYPE:
@@ -1246,9 +1242,7 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 			grp_ace |= counted;
 			if (counted)
 				grp_denied |= ~grp_allowed & bits;
-			/* nor group denials */
-			if (!(open_max && member))
-				denied |= ~access_bits & bits;
+			denied |= ~access_bits & bits;
 			break;
 		}
 	}
