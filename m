Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005749;
	b=slb5jiH+vlk/D0VpGJHfXzD97hhrMfnzSSOWQ2nGoEYr+uJaCwO07AtcQcVM0UuCGKLm
	 tlbCdvFjA82HsGDeb0iEm/K4iBIlLsJ/I1G/VubVY8OuLB/GCQeQB3ipdHBIB8xgz20Ky
	 E8Iio6mh7nTxRr5Z+at4ES2UBl+iT8GanaVa025L2YuKmIDPI1peG8ZOYdGDfcgVOqdkM
	 Gpph45dWxxVXize/P+PJBixG6mYfB89yOZW5vJqPq/bl/3W1DNUSmCTk0JXmcQo+/ODC0
	 tziY4VFS0FbQoxrJKBOqJ0KuUEt2Y82LbQQx5/S+Y5+s5XAtiJL3nMvxJJXJ1JwDC0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iOy8JZRlQ65PUF/hes9LC8AEf/36TFkyBJAS1PXeMIY=;
	b=iB1fzSchaPZ4JRflcP2V0zVeCBkep5BQRVNlqT+UQhJXP6summ5lYpXBbdaXj6VDbN1z
	 gXvUCbiK7SUIGBDdSv72xxwyQR1ttJyor1x93vrG8NNdxHVqQv5cIna4M3tFtz02743Vb
	 5epyNkWR7jChKzWgOaf+/PL41cBDtHPN3uXoA9rcJ8t/Fgq31oqqVkROjbEuUx6+IQgUM
	 ooO+K/6/F5yTw+cgOQ2u6JyAh/n25Up0rPtalSDo9QcDeP4vflrptYG1Ca7IqcnpLJOgo
	 QehsuIUEV27z9Gnyukfr4YIAWx8d2BTBwBlY+NVfU5RT3giV2/tny00Wt5JIdnuoxjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fwqo51WF;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A1EA606A335
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 16:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A1EA606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fwqo51WF
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so8365725e9.0
        for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 08:15:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005747; x=1797610547; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iOy8JZRlQ65PUF/hes9LC8AEf/36TFkyBJAS1PXeMIY=;
        b=Fwqo51WFRcTnXy4/fepbaGPWndiBni3UxjT3O1Yi4zIygGtHHbp3hsPxfjf1mTx4hD
         Hia8NE2fykeSG8O1nJMF+fW0Yd4jigEIHhlws2zDPD6Sl+8NOgpq9INxQa0HBHOej8h3
         uRcp5YnqsNONUhWKBgIPHGcVx/J+ESEyv0A1g7du90ATrUz1OiEveYRcnjfOQs4i3fzR
         Qroc+j1it2F9Qe9B980FdYb9xKbZSSQLgTB/69FNCzLmAT8MBK+ApcLmn5usaipVbOfO
         1zefrI4/EiFXz08TL+0oPBg9nVlGo6EqPO2KY0UYt/Y0qPhwMHTo/aVl16qFnepmd6uu
         EPhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005747; x=1797610547;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iOy8JZRlQ65PUF/hes9LC8AEf/36TFkyBJAS1PXeMIY=;
        b=VJWrIwXH7HHGWtfVo7GQLeN1od/pzUHklxaJ7plz4CGwjKc2YydDccbCKP0r7p8aWj
         1msuN2kpZJr9Wn/KpeW223jGNNu0uQI6OiRB3W3HF0HChizdCXy7YVsny9Yd2LvEKa5p
         gedEl23/XzgutnUMINbgQV50pDxS+mF8JWi2fj8IxyQllR+UsqZG6FMmNHV7DtEC5rBv
         Az0zOemkdn3AmlwNLORrb7JzQZJMUxu7XLC0uBCD3Fy21Pvo1787cTYhCsC35S/xLqoD
         JwPI5P1yaHnxRWK63I4rQLTbgfQ0RkuFiX21m+q5nmpOshDs+E0y3TJqQ8AjCO9BAOlm
         xKog==
X-Forwarded-Encrypted: i=1; AL+hErHoJe25HJx+TVUGXWSW2J3lQGLuz7Lpdgl3sIDn4HivPZiZetmi4VpIS+ghtlDVMc5raTMQgMdvPnEL@vger.kernel.org
X-Gm-Message-State: APuU4Z+2CTU80yIcUpKYhSVP16w1WOv1wzcFvi7uCCvBvKptOQnR/xtI
	n3v3NWFzmNrTWhZzGuFmJFNvEbUXkLlCocMDKXJiagq6JpucdfSyX7ZlHK6R9w==
X-Gm-Gg: AZFdTZc2LDLG+bozghz+9K65DbUQBojfSpMTbNcfx52DdOQPui8P0C6fD0tlA/mVKpW
	ZbovDO7DMPDXBNIBdfsgJlZFRO1qzJyDlIMd+ttMq8Xun9IVz+iaIvzH1HQkx5H/4y8Kc7chdvP
	NO0Q3ZVkLOHxnGV9VXAFi6t+nJMKM7NyFpRdqg1H27nR9NvDd0264vssvSMFn89Flh4RfKtqKYH
	3eQJS1yRfitZiIK7wNJLuNHuuv+H8H95oWFDoxaK8U8DvTE/6283OxUj/nNvsLYm2y4FCmnBbK6
	FPDD7K/lyavAmD1u3Kr/7PjDfjNU0rRbCbSIMe9Ge9G0aDg0RRIW5jDrDWVLgI+u9CjMNMPORxk
	ww26XgYfFy6GL7nm7gzY3LY6/k4eJDmxWiKoifK4pBanoz5s91pm97hKT6K+GS8Qels0L6PJBxi
	NJrXic+JW2zKAaF/P+Bj0gEbIJuXZyyt26JrOiowU9uv6gJgx01zCi0ovrltkUie3nmpIBRx6D4
	Ea3SXbTBWGd69SG4nvQrngQJshsPPrpdroHEi/dDf16pv7jRLnRv9T33UguPJoV+BV2o90uSA3v
	7AiYn6O8Td5cR8CVz3Ao4AUO6+mJDlelvsfiqUUiA653Dh2Sfl0A
X-Received: by 2002:a05:600c:354b:b0:4bc:1525:74a7 with SMTP id 5b1f17b1804b1-4bc27a4d99bmr60386045e9.35.1797005746483;
        Fri, 11 Dec 2026 08:15:46 -0800 (PST)
Received: from DESKTOP-PFSHGSH ([89.46.207.25])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4c5fa8sm54367325e9.13.2026.12.11.08.15.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:15:45 -0800 (PST)
From: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hasan Flayyih Abdullah <fleyah33x@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Ian Bridges <icb@fastmail.org>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v4 1/2] ksmbd: count group ACEs in DACL order for MAXIMUM_ALLOWED
Date: Fri, 11 Dec 2026 19:15:32 +0300
Message-ID: <20261211161535.1372-1-fleyah33x@gmail.com>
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
ACE that grants write or DELETE on an object the caller cannot write, or
in a directory it cannot write, would then fail an open that succeeds
today. In smb2_open(), drop the read, write, execute and DELETE rights
of a MAXIMUM_ALLOWED result that ksmbd_vfs_query_maximal_access() does
not give and that the request does not name, so that the
inode_permission() checks that follow do not fail the open on them. On
a file, FILE_EXECUTE goes with read access, as ksmbd reads with either
right and the open does not check MAY_EXEC. When neither a read right
nor, on a file, a write right is left and the VFS refuses read, keep
only FILE_READ_ATTRIBUTES and READ_CONTROL besides what was requested
explicitly. Refuse the open if the result has no right.

This applies to the whole result, not only to rights from group ACEs:
where the DACL grants more than the VFS allows, a MAXIMUM_ALLOWED open
that was refused may now succeed with the read, write, execute and
DELETE rights that both allow. Other rights, such as WRITE_DAC, come
from the DACL as before. A deny ACE for the owner's group now also
limits the owner's MAXIMUM_ALLOWED result, as deny ACEs for Everyone or
for the owner already do.

smb2_handle_app_instance_id() also counts group ACEs now. It still
requires read access through the VFS.

A group deny ACE can now leave the MxAc result at zero, which
smb2_open() took as not computed and replaced with what the VFS allows.
Report the DACL result as it is.

Add FILE_EXECUTE for FILE_GENERIC_EXECUTE to what group ACEs grant, as
for the other ACEs, unless a group ACE denies it, so that a
MAXIMUM_ALLOWED request with FILE_GENERIC_EXECUTE is not refused when
only group ACEs apply.

The POSIX ACL fallback already lets group ACEs decide first for a strict
MAXIMUM_ALLOWED request. Do the same for every MAXIMUM_ALLOWED request,
now that their group ACEs are counted. With an object deny ACE, which
ksmbd does not parse, leave group grants out of a MAXIMUM_ALLOWED
request that is not strict, as before.

Found, and the fix written, with an AI coding assistant (Claude); I
reviewed and tested it.

Fixes: 42ac1f1917ae ("ksmbd: grant a caller what its groups and OWNER RIGHTS ACEs allow")
Signed-off-by: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
---
Changes in v4 (after Ian's and Sashiko's review of v3):
- Keep FILE_EXECUTE on a file the caller may read (Ian). v3 dropped it
  when the mode has no execute bit. Reproduced: a guest's
  MAXIMUM_ALLOWED handle on a 0774 file with Everyone read and a group
  GENERIC_ALL ACE lacked FILE_EXECUTE with v3 and has it now. An
  explicit READ_DATA | EXECUTE open keeps it on all builds.
- Keep the explicitly requested rights instead of skipping the whole
  limit when the VFS refuses one of them. MAXIMUM_ALLOWED |
  FILE_GENERIC_EXECUTE on that file was refused with v3 (and without
  the series) and opens now.
- Report a zero MxAc result instead of the VFS rights. With a group
  deny-all ACE before Everyone read, the guest's MxAc was 0x00120089
  with v3 and is 0 now.
- Add FILE_EXECUTE for FILE_GENERIC_EXECUTE to group grants. From
  reading only: in the file I built for it the VFS refused the guest
  read, so the open was refused on other grounds.
- Leave group grants out of a non-strict MAXIMUM_ALLOWED request when
  the DACL has an object deny ACE. From reading only.
- Also treat FILE_DIRECTORY_FILE as a directory when limiting rights,
  as smb2_create_open_flags() does. From reading only.
- Drop grp_allowed, which equals grp_granted now.

Changes in v3 (after Sashiko's review of v2):
- Limit the rights in smb2_open() for directories too. With v2, a guest
  whose group ACE grants DELETE on a readable directory in a parent it
  cannot write was refused the open. Reproduced, and fixed.
- Refuse the open if no right is left. With v2, a guest whose only
  right was a group FILE_READ_DATA on a file it cannot read got a
  handle with no rights. Reproduced, and fixed.
- Limit FILE_EXECUTE as well, so a MAXIMUM_ALLOWED result keeps it only
  when the VFS allows it, as ksmbd_vfs_query_maximal_access() does.
- Drop "strict" from the POSIX ACL fallback guard. From reading only:
  over SMB the stored SD is dropped when the POSIX ACL or mode changes
  afterwards, so I could not reach this fallback with a group ACE.
- When no read or write right is left and the VFS refuses read, keep
  only FILE_READ_ATTRIBUTES and READ_CONTROL (and what was requested
  explicitly), so that SYNCHRONIZE or WRITE_DAC from a group ACE does
  not make the open check MAY_READ (Sashiko's third case). Reproduced
  with Everyone READ_CONTROL + group GENERIC_READ on a mode 770 file,
  and fixed. For a directory only read counts, since the open drops
  write access there; that part is from reading only, as ksmbd gave
  the group read access too in the directory I built.

Changes in v2:
- New patch. Namjae pointed out that with v1 a guest whose read access
  comes from a Unix group ACE is refused when the DACL also has an
  Authenticated Users ACE, and that the MxAc query fails the CREATE the
  same way.

v3: https://lore.kernel.org/all/20261211120745.1171-1-fleyah33x@gmail.com/
v2: https://lore.kernel.org/all/20261211075125.151-1-fleyah33x@gmail.com/
v1: https://lore.kernel.org/all/20261210184233.287-1-fleyah33x@gmail.com/

The AI assistant was Claude (model claude-opus-5-5).

Tested with fs/smb from ksmbd-for-next 4f1fc2af62f5 on mainline
07aa4b02beee, with KASAN in QEMU, ksmbd-tools, a guest mapped to
nobody:nogroup, a group ACE for S-1-22-2-65534, and /share 0755 owned
by another user. Guest opens, MAXIMUM_ALLOWED unless noted, without ->
with this series:
  group read + Authenticated Users read:         read   -> read
  same file, explicit read + MxAc context:      opens  -> opens
  only a group GENERIC_ALL ACE, mode 774:        denied -> read
  deny group FILE_READ_DATA, then Everyone read: read   -> opens, READ
                                                           refused
  group FILE_READ_DATA only, mode 770:           denied -> denied
  Everyone FILE_EXECUTE only, mode 771:          denied -> denied
  Everyone READ_CONTROL + group read, mode 770:  opens  -> opens
  directory, Everyone read + group GENERIC_ALL:  opens  -> opens
  Everyone read + group GENERIC_ALL, mode 774:   read, no FILE_EXECUTE
                                                 -> read, FILE_EXECUTE
  same, MAXIMUM_ALLOWED | FILE_GENERIC_EXECUTE:  denied -> read
  group deny all, then Everyone read,
  explicit FILE_READ_ATTRIBUTES + MxAc:          MxAc 0x00120089 -> 0
With v1 alone the first two are refused. With v2 the directory is
refused and the group FILE_READ_DATA file opens with no rights. No
KASAN reports.
Not run: smbtorture, anonymous sessions, the smbacl KUnit tests.

 fs/smb/server/smb2pdu.c | 49 ++++++++++++++++++++++++++++++-
 fs/smb/server/smbacl.c  | 50 ++++++++++++++++++--------------
 2 files changed, 77 insertions(+), 22 deletions(-)
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 876b15a..cd3bced 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -4715,6 +4715,7 @@ int smb2_open(struct ksmbd_work *work)
 	int rc = 0;
 	int contxt_cnt = 0, query_disk_id = 0;
 	bool maximal_access_ctxt = false, posix_ctxt = false;
+	bool maximal_set = false;
 	bool aapl_ctxt = false;
 	bool durable_rsp = true;
 	__u64 aapl_req_bitmap = 0, aapl_client_caps = 0;
@@ -5043,6 +5044,7 @@ int smb2_open(struct ksmbd_work *work)
 resolve_path:
 	file_present = false;
 	maximal_access = 0;
+	maximal_set = false;
 	rc = ksmbd_vfs_kern_path(work, name, LOOKUP_NO_SYMLINKS,
 				 &path, 1);
 	/* The share root must never be removed. */
@@ -5261,6 +5263,49 @@ resolve_path:
 		if (rc)
 			goto err_out;
 
+		/*
+		 * The DACL can give MAXIMUM_ALLOWED read, write, execute or
+		 * DELETE rights that the VFS does not, for example through a
+		 * group ACE. Drop those that were not requested explicitly, so
+		 * that the inode_permission() checks below do not fail the open
+		 * on them. Refuse the open if the result has no right.
+		 */
+		if (req->DesiredAccess & FILE_MAXIMAL_ACCESS_LE &&
+		    !(daccess & FILE_MAXIMAL_ACCESS_LE)) {
+			__le32 checked = FILE_READ_DESIRED_ACCESS_LE |
+					 FILE_WRITE_DESIRE_ACCESS_LE |
+					 FILE_EXECUTE_LE | FILE_DELETE_LE;
+			__le32 asked, data, vfs_access;
+			bool dir = S_ISDIR(d_inode(path.dentry)->i_mode) ||
+				   req->CreateOptions & FILE_DIRECTORY_FILE_LE;
+
+			asked = smb_map_generic_desired_access(req->DesiredAccess);
+			ksmbd_vfs_query_maximal_access(idmap, path.dentry,
+						       &vfs_access);
+			/* Reading a file needs FILE_READ_DATA or FILE_EXECUTE */
+			if (!dir && vfs_access & FILE_READ_DATA_LE)
+				vfs_access |= FILE_EXECUTE_LE;
+			daccess &= vfs_access | ~checked | asked;
+			/*
+			 * With neither a read right nor, on a file, a write
+			 * right, any right besides FILE_READ_ATTRIBUTES and
+			 * READ_CONTROL makes the open check MAY_READ. If the
+			 * VFS refuses it, keep only those two and the rights
+			 * requested explicitly.
+			 */
+			data = FILE_READ_DESIRED_ACCESS_LE;
+			if (!dir)
+				data |= FILE_WRITE_DESIRE_ACCESS_LE;
+			if (!(daccess & data) &&
+			    !(vfs_access & FILE_READ_DATA_LE))
+				daccess &= FILE_READ_ATTRIBUTES_LE |
+					   FILE_READ_CONTROL_LE | asked;
+			if (!daccess) {
+				rc = -EACCES;
+				goto err_out;
+			}
+		}
+
 		if (maximal_access_ctxt) {
 			maximal_access = FILE_MAXIMAL_ACCESS_LE;
 			rc = smb_check_perm_dacl(conn, &path, &maximal_access,
@@ -5280,6 +5325,8 @@ resolve_path:
 			if (maximal_access == FILE_MAXIMAL_ACCESS_LE)
 				ksmbd_vfs_query_maximal_access(idmap, path.dentry,
 							       &maximal_access);
+			/* A DACL can deny every right */
+			maximal_set = true;
 		}
 	}
 
@@ -5900,7 +5947,7 @@ resolve_path:
 	if (maximal_access_ctxt) {
 		struct create_context *mxac_ccontext;
 
-		if (maximal_access == 0)
+		if (!maximal_set && maximal_access == 0)
 			ksmbd_vfs_query_maximal_access(idmap,
 						       path.dentry,
 						       &maximal_access);
diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 25a7e3c..0b6471f 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -1122,18 +1122,18 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 	const struct ksmbd_ace *ace;
 	int i, found = 0;
 	unsigned int access_bits = 0, denied = 0, grp_granted = 0;
-	unsigned int grp_allowed = 0, grp_denied = 0, bits;
+	unsigned int grp_denied = 0, bits;
 	const struct ksmbd_ace *others_ace = NULL;
 	bool or_ace = false, obj_deny = false, au_ace = false, member, counted;
-	bool grp_ace = false;
+	bool grp_ace = false, skip;
 	struct posix_acl_entry *pa_entry;
 	unsigned int sid_type = SIDOWNER;
 	bool is_owner, owner_rights = false;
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
@@ -1197,6 +1196,10 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 		     ace->type == ACCESS_DENIED_CALLBACK_OBJECT_ACE_TYPE) &&
 		    !(ace->flags & INHERIT_ONLY_ACE))
 			obj_deny = true;
+	}
+
+	for (i = 0; i < sd->num_aces; i++) {
+		ace = &sd->aces[i];
 		/* An object ACE or a SID with no sub-authority matches no one */
 		if (ace->obj_len || !ace->sid->num_subauth)
 			continue;
@@ -1229,26 +1232,26 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 			continue;
 
 		bits = ace->mask;
+		/*
+		 * An object deny ACE, which ksmbd does not parse, could deny
+		 * what a group grants, so MAXIMUM_ALLOWED requests that are not
+		 * strict do not count group grants then.
+		 */
+		skip = open_max && member && obj_deny;
 		switch (ace->type) {
 		case ACCESS_ALLOWED_ACE_TYPE:
 			grp_ace |= counted;
-			if (counted)
-				grp_allowed |= bits;
-			/* An open's MAXIMUM_ALLOWED takes no group grants */
-			if (open_max && member)
-				break;
 			if (counted)
 				grp_granted |= bits;
-			access_bits |= bits;
+			if (!skip)
+				access_bits |= bits;
 			break;
 		case ACCESS_DENIED_ACE_TYPE:
 		case ACCESS_DENIED_CALLBACK_ACE_TYPE:
 			grp_ace |= counted;
 			if (counted)
-				grp_denied |= ~grp_allowed & bits;
-			/* nor group denials */
-			if (!(open_max && member))
-				denied |= ~access_bits & bits;
+				grp_denied |= ~grp_granted & bits;
+			denied |= ~access_bits & bits;
 			break;
 		}
 	}
@@ -1264,9 +1267,14 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 		if (!open_max && obj_deny)
 			access_bits = 0;
 		if ((raw_daccess & FILE_GENERIC_EXECUTE_LE) &&
-		    S_ISREG(d_inode(path->dentry)->i_mode) &&
-		    (access_bits & GENERIC_READ_FLAGS) == GENERIC_READ_FLAGS)
-			access_bits |= FILE_EXECUTE;
+		    S_ISREG(d_inode(path->dentry)->i_mode)) {
+			if ((access_bits & GENERIC_READ_FLAGS) ==
+			    GENERIC_READ_FLAGS)
+				access_bits |= FILE_EXECUTE;
+			if ((grp_granted & GENERIC_READ_FLAGS) ==
+			    GENERIC_READ_FLAGS && !(grp_denied & FILE_EXECUTE))
+				grp_granted |= FILE_EXECUTE;
+		}
 		granted = requested | access_bits;
 	} else if (!obj_deny) {
 		/* An explicit request takes the ordered result */
@@ -1303,13 +1311,13 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 		posix_acls = get_inode_acl(d_inode(path->dentry), ACL_TYPE_ACCESS);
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
 			unsigned int id = -1;
 
 			pa_entry = posix_acls->a_entries;
