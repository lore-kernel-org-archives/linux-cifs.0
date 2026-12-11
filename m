Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990878;
	b=cqtUBP4op6RDf6p47VEXWX8ZE+ymEN1lK+zYp2zW3lbk7JW7uXSgWXL1Tpu4YsRoxD5A
	 +aYDjUKpj3plSKI1QF8E0IiDz2M51iX2mFgjKqsph8cLHjVW7UcwgnMm6jaYzfzlUfUid
	 91dnoxIBfps8qoks3XIFRcSJbt8kF8hpHwXZ55mFCUCR5A4TUC2ugz4otIbSiDkkVfND7
	 M5PtiX+xRSMNcDqr1Mmn4ffTC74kWPQJ4hvaxAOI+d/4W8XiVPSukWVTeqr8b6MlKMtY3
	 lJ1UAhvyEB5oRfbbdgCWCc3kQe/NesjH0ELQmkTeamMPJuA8e/uLRzEnN+NP1kwlSEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VO6agb0Xemo2fOELxEsuZGCyLohDhSuWxs2rUrjiIZk=;
	b=xYv0Dt2TKavhBMdjZCpQmlhXDFgRIcc2OyRvcWqnuCzFmhdjCqnLY5KRZeaR/Gp+HqRM
	 xkm4LbnjdHTNe7vzTqaKOjJPMAoRNPaZ+xWnk+ekr6Hz+ZmM3elKwkOXohrF4cmzIu7fH
	 aZcBViPa+Rj++djUomcrOfQjXph/sdniChu1I2wL8ld/fZY5VFIFzlPAZfE/gupOcimTo
	 cG+utxr1/ua3sP+YOE5fMBGmSX+1/EbMZgqz1Gk+7WsVR3UTYXELy0iGBVH7PIMLvbtsS
	 Z+1w6W81EjCCOhfx3VMAmmEhrqLpWKdRR76cT5Ea8JB89/O6sm2nvSgoNb5UFzI0D0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MzNWFaNm;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 021D3606A325
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 12:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 021D3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MzNWFaNm
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so7209995e9.2
        for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 04:07:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796990876; x=1797595676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VO6agb0Xemo2fOELxEsuZGCyLohDhSuWxs2rUrjiIZk=;
        b=MzNWFaNm0C4+A/BbQpPG5IXXhVBa+f+g7VK9R26pscYkPlgAk97YV+eHgZcHtkH0iW
         dwFh2lXpNsfNdtgI8+4RX6N0aO1MGOQ0QeJT27yFvitHu2PUFJ/4YBbtxx2h88rrU22R
         LxTkDf56GcoGQYR6dL9ZTgjEciimdfSSFYrCSJfKrvfe6B/pgO3+Bw51ZHQeCK5iOW7m
         6tQU0M/+BKJtSLpVk6XBnZe9O8tvkoZLasquw4HR3jYG3+DhKUvWWZE50xzwX8ylbjvS
         6upJTGiC8AU+gJ+vH+9tNLC5uarZt4gYck1DEKl0A+/g7bNZgcCSF/8ydh6vaRe3AeGV
         85MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990876; x=1797595676;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VO6agb0Xemo2fOELxEsuZGCyLohDhSuWxs2rUrjiIZk=;
        b=t2doBl0c9Vlbu3NnpnQAx6kQRhy+H2b0Y7+9HvLqW+pbT9DK3a279C+eNQo1f/M7GI
         +B8CStFbk8V0/GpFQ/JwcXFV3IHe7voTt9IQcT28H55pTIAbRoMumGlwjC9Eu3mguh4s
         6d0WxZ5gzJqna8OC8DFVLiyhnA0WzTRIKNuct/p8hvoCbt1NGh0Y70S2ocRPN0DtOrI8
         DUihWS/jEs5QVu56tdwqZ4ELO9mMVjdNRx3RxH2rvVIUVCIxXdACEbyCuD2oWA6LB26G
         5ssk0TUwrLMg5txg98b3Lm5lVN5bjPoZs8r+QTwtg0SAL03pIuolOa6b7iSNNm0cRpoR
         nrAQ==
X-Forwarded-Encrypted: i=1; AL+hErG4EATAoA4U7ryWH1H7oVHC58vK3UNMaS7e8W8nFBEIzm/UmeRZZQWtd4NdOVJVx3sjsQU6ogHXZiST@vger.kernel.org
X-Gm-Message-State: APuU4Z+6psa0pnGzu5QICEyi/jIyWU6U+vA6BekviZAvRHQd33BW4eXG
	vneepq7of80IAUbEsqvr1aUmHAjikb2gGc6X6XKpdE1IzeC7Bg6c7M7IeB2UgAXz
X-Gm-Gg: AZFdTZep4HShJe4GBeUAS1YBmQNkCUZ0FQu5IpblO17o8dNoh30HPniIXzmqg2poivx
	CrpB44a2QruZHCVKInRxUJzfj3SnrQ2HlL/+6oQl2h0l89SHJpSCBBunW9pYhuQ88Owes8Dl60X
	h22DTZX6fIhA3pGGPBsVyJw3Zd5DNWASqedYPbi1LblfPPFLWnw4umQgP/HcK3a/+GMN3xUS9+a
	OXISL5f4HBOibetm2FNqgUa4eaJJcI8ImR1ADKFYa9bcrIuj829i0QAHXZZCTrUL23SY74xkOjg
	+H1V/sK4n2BsoYR7Hih+NFXMee7tREy/SbdfwmoVtDuPFy972zxlCGstbcoOdEDlN5iVeg2x1su
	rTbSTTu/vhtvPXYNNEmnabAkhqgZqsnfZUVrfWfPk9Saswm9/wPbwU/Aj9Tbi5NFHTUuXRtNaTK
	QM3O5djLyZ0CHu0J+0wPDLqQIE/sT+pZ/YhEwHpCQRHVPMP2rOR8aqcMrRhQIWFJRlEiyTmfOJO
	6RxeC/OX9s0hY777yhtSyt3IC21x+FHQCN2u3Kj4Cgm1KTiaaSV4zNXjzpKMMxaZQbx+r2gzZpb
	LbHX8nuqf/TawRQ2Yg/1XmTQU3oPmAQSjBy2otLoggBfhXPggZmf
X-Received: by 2002:a05:600c:1e22:b0:4a2:1612:6367 with SMTP id 5b1f17b1804b1-4bc27a054abmr43731045e9.15.1796990875995;
        Fri, 11 Dec 2026 04:07:55 -0800 (PST)
Received: from DESKTOP-PFSHGSH ([89.46.207.25])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290bd2esm5578366f8f.47.2026.12.11.04.07.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:07:55 -0800 (PST)
From: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hasan Flayyih Abdullah <fleyah33x@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Ian Bridges <icb@fastmail.org>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v3 1/2] ksmbd: count group ACEs in DACL order for MAXIMUM_ALLOWED
Date: Fri, 11 Dec 2026 15:07:43 +0300
Message-ID: <20261211120745.1171-1-fleyah33x@gmail.com>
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
Content-Transfer-Encoding: quoted-printable

For an open that asks for MAXIMUM_ALLOWED, smb_check_perm_dacl() skips=0D
allow and deny ACEs for the caller's Unix groups. A caller whose access=0D
comes only from a group ACE is refused, and a deny ACE for its group=0D
does not limit what the other ACEs grant: with a DACL that denies=0D
FILE_READ_DATA to the guest's group and then grants Everyone read, the=0D
guest is refused an explicit read but reads the file with=0D
MAXIMUM_ALLOWED.=0D
=0D
Count group ACEs in DACL order for MAXIMUM_ALLOWED too.=0D
=0D
Commit 42ac1f1917ae ("ksmbd: grant a caller what its groups and OWNER=0D
RIGHTS ACEs allow") left them out because smb2_open() turns the result=0D
into the open's access and checks it with inode_permission(). A group=0D
ACE that grants write or DELETE on an object the caller cannot write, or=0D
in a directory it cannot write, would then fail an open that succeeds=0D
today. In smb2_open(), drop the read, write, execute and DELETE rights=0D
of a MAXIMUM_ALLOWED result that ksmbd_vfs_query_maximal_access() does=0D
not give, so that the inode_permission() checks that follow do not fail=0D
the open on them. This is skipped when the request itself asks for one=0D
of these rights that the VFS refuses, which keeps the old result. When=0D
no read right, or on a file no write right, is left and the VFS refuses=0D
read, keep only FILE_READ_ATTRIBUTES and READ_CONTROL besides what was=0D
requested explicitly. Refuse the open if the result has no right.=0D
=0D
This applies to the whole result, not only to rights from group ACEs:=0D
where the DACL grants more than the VFS allows, a MAXIMUM_ALLOWED open=0D
that was refused may now succeed with the rights that both allow.=0D
=0D
smb2_handle_app_instance_id() also counts group ACEs now. It still=0D
requires read access through the VFS.=0D
=0D
The POSIX ACL fallback already lets group ACEs decide first for a strict=0D
MAXIMUM_ALLOWED request. Do the same for every MAXIMUM_ALLOWED request,=0D
now that their group ACEs are counted.=0D
=0D
Found, and the fix written, with an AI coding assistant (Claude); I=0D
reviewed and tested it.=0D
=0D
Fixes: 42ac1f1917ae ("ksmbd: grant a caller what its groups and OWNER RIGHT=
S ACEs allow")=0D
Signed-off-by: Hasan Flayyih Abdullah <fleyah33x@gmail.com>=0D
---
Changes in v3 (after Sashiko's review of v2):=0D
- Limit the rights in smb2_open() for directories too. With v2, a guest=0D
  whose group ACE grants DELETE on a readable directory in a parent it=0D
  cannot write was refused the open. Reproduced, and fixed.=0D
- Refuse the open if no right is left. With v2, a guest whose only=0D
  right was a group FILE_READ_DATA on a file it cannot read got a=0D
  handle with no rights. Reproduced, and fixed.=0D
- Limit FILE_EXECUTE as well, so a MAXIMUM_ALLOWED result keeps it only=0D
  when the VFS allows it, as ksmbd_vfs_query_maximal_access() does.=0D
- Drop "strict" from the POSIX ACL fallback guard. From reading only:=0D
  over SMB the stored SD is dropped when the POSIX ACL or mode changes=0D
  afterwards, so I could not reach this fallback with a group ACE.=0D
- When no read or write right is left and the VFS refuses read, keep=0D
  only FILE_READ_ATTRIBUTES and READ_CONTROL (and what was requested=0D
  explicitly), so that SYNCHRONIZE or WRITE_DAC from a group ACE does=0D
  not make the open check MAY_READ (Sashiko's third case). Reproduced=0D
  with Everyone READ_CONTROL + group GENERIC_READ on a mode 770 file,=0D
  and fixed. For a directory only read counts, since the open drops=0D
  write access there; that part is from reading only, as ksmbd gave=0D
  the group read access too in the directory I built.=0D
=0D
Changes in v2:=0D
- New patch. Namjae pointed out that with v1 a guest whose read access=0D
  comes from a Unix group ACE is refused when the DACL also has an=0D
  Authenticated Users ACE, and that the MxAc query fails the CREATE the=0D
  same way.=0D
=0D
v2: https://lore.kernel.org/all/20261211075125.151-1-fleyah33x@gmail.com/=0D
v1: https://lore.kernel.org/all/20261210184233.287-1-fleyah33x@gmail.com/=0D
=0D
The AI assistant was Claude (model claude-opus-5-5).=0D
=0D
Tested with fs/smb from ksmbd-for-next 4f1fc2af62f5 on mainline=0D
07aa4b02beee, with KASAN in QEMU, ksmbd-tools=0D
3.5.6, a guest mapped to nobody:nogroup, a group ACE for=0D
S-1-22-2-65534, and /share 0755 owned by another user. Guest opens,=0D
MAXIMUM_ALLOWED unless noted, without -> with this series:=0D
  group read + Authenticated Users read:         read   -> read=0D
  same file, explicit read + MxAc context:      opens  -> opens=0D
  only a group GENERIC_ALL ACE, mode 774:        denied -> read=0D
  deny group FILE_READ_DATA, then Everyone read: read   -> opens, READ=0D
                                                           refused=0D
  group FILE_READ_DATA only, mode 770:           denied -> denied=0D
  Everyone FILE_EXECUTE only, mode 771:          denied -> denied=0D
  Everyone READ_CONTROL + group read, mode 770:  opens  -> opens=0D
  directory, Everyone read + group GENERIC_ALL:  opens  -> opens=0D
With v1 alone the first two are refused. With v2 the directory is=0D
refused, the group FILE_READ_DATA file opens with no rights, and the=0D
READ_CONTROL file is refused. No KASAN reports.=0D
Not run: smbtorture, anonymous sessions, the smbacl KUnit tests.=0D
=0D
 fs/smb/server/smb2pdu.c | 41 ++++++++++++++++++++++++++++++++
 fs/smb/server/smbacl.c  | 22 +++++++----------
 2 files changed, 49 insertions(+), 14 deletions(-)
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 876b15a..1bc1e8b 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -5261,6 +5261,47 @@ resolve_path:
 		if (rc)
 			goto err_out;
=20
+		/*
+		 * The DACL can give MAXIMUM_ALLOWED read, write, execute or
+		 * DELETE rights that the VFS does not, for example through a
+		 * group ACE. Unless one of them was requested explicitly, drop
+		 * those the VFS does not allow, so that the inode_permission()
+		 * checks below do not fail the open on them. Refuse the open
+		 * if the result has no right.
+		 */
+		if (req->DesiredAccess & FILE_MAXIMAL_ACCESS_LE &&
+		    !(daccess & FILE_MAXIMAL_ACCESS_LE)) {
+			__le32 checked =3D FILE_READ_DESIRED_ACCESS_LE |
+					 FILE_WRITE_DESIRE_ACCESS_LE |
+					 FILE_EXECUTE_LE | FILE_DELETE_LE;
+			__le32 asked, data, vfs_access;
+
+			asked =3D smb_map_generic_desired_access(req->DesiredAccess);
+			ksmbd_vfs_query_maximal_access(idmap, path.dentry,
+						       &vfs_access);
+			if (!(asked & checked & ~vfs_access)) {
+				daccess &=3D vfs_access | ~checked;
+				/*
+				 * Without a read right, or a write right on a file,
+				 * any right besides FILE_READ_ATTRIBUTES and
+				 * READ_CONTROL makes the open check MAY_READ. If the
+				 * VFS refuses it, keep only those two and the rights
+				 * requested explicitly.
+				 */
+				data =3D FILE_READ_DESIRED_ACCESS_LE;
+				if (!S_ISDIR(d_inode(path.dentry)->i_mode))
+					data |=3D FILE_WRITE_DESIRE_ACCESS_LE;
+				if (!(daccess & data) &&
+				    !(vfs_access & FILE_READ_DATA_LE))
+					daccess &=3D FILE_READ_ATTRIBUTES_LE |
+						   FILE_READ_CONTROL_LE | asked;
+				if (!daccess) {
+					rc =3D -EACCES;
+					goto err_out;
+				}
+			}
+		}
+
 		if (maximal_access_ctxt) {
 			maximal_access =3D FILE_MAXIMAL_ACCESS_LE;
 			rc =3D smb_check_perm_dacl(conn, &path, &maximal_access,
diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 25a7e3c..d821815 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -1132,8 +1132,8 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, cons=
t struct path *path,
 	bool maximal =3D *pdaccess & FILE_MAXIMAL_ACCESS_LE;
 	/*
 	 * MAXIMUM_ALLOWED requests that are not strict match every session
-	 * against Authenticated Users and do not count ACEs for the
-	 * caller's groups. Strict ones match SIDs as explicit requests do.
+	 * against Authenticated Users. Strict ones match SIDs as explicit
+	 * requests do.
 	 */
 	bool open_max =3D maximal && !strict;
 	bool authusers =3D authenticated || open_max;
@@ -1185,8 +1185,7 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, cons=
t struct path *path,
=20
 	/*
 	 * Evaluate the DACL in order (MS-DTYP 2.5.3.2). access_bits collects
-	 * the result for the ACEs that apply to the caller, without its groups
-	 * for a MAXIMUM_ALLOWED request that is not strict. grp_granted
+	 * the result for the ACEs that apply to the caller. grp_granted
 	 * collects what ACEs for the caller's groups, or OWNER RIGHTS for the
 	 * owner, grant. It is used when the SID lookup and POSIX ACL fallback
 	 * below do not decide.
@@ -1232,13 +1231,10 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, co=
nst struct path *path,
 		switch (ace->type) {
 		case ACCESS_ALLOWED_ACE_TYPE:
 			grp_ace |=3D counted;
-			if (counted)
+			if (counted) {
 				grp_allowed |=3D bits;
-			/* An open's MAXIMUM_ALLOWED takes no group grants */
-			if (open_max && member)
-				break;
-			if (counted)
 				grp_granted |=3D bits;
+			}
 			access_bits |=3D bits;
 			break;
 		case ACCESS_DENIED_ACE_TYPE:
@@ -1246,9 +1242,7 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, cons=
t struct path *path,
 			grp_ace |=3D counted;
 			if (counted)
 				grp_denied |=3D ~grp_allowed & bits;
-			/* nor group denials */
-			if (!(open_max && member))
-				denied |=3D ~access_bits & bits;
+			denied |=3D ~access_bits & bits;
 			break;
 		}
 	}
@@ -1303,13 +1297,13 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, co=
nst struct path *path,
 		posix_acls =3D get_inode_acl(d_inode(path->dentry), ACL_TYPE_ACCESS);
 		/*
 		 * An Authenticated Users ACE keeps the POSIX ACL from deciding,
-		 * also for sessions that it does not match. For a strict
+		 * also for sessions that it does not match. For a
 		 * MAXIMUM_ALLOWED request, ACEs for the caller's groups or
 		 * OWNER RIGHTS decide before the POSIX ACL, unless the DACL has
 		 * an object deny ACE, which ksmbd does not parse.
 		 */
 		if (!IS_ERR_OR_NULL(posix_acls) && !found && !others_ace &&
-		    !au_ace && !(strict && maximal && grp_ace && !obj_deny)) {
+		    !au_ace && !(maximal && grp_ace && !obj_deny)) {
 			unsigned int id =3D -1;
=20
 			pa_entry =3D posix_acls->a_entries;
