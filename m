Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798189178;
	b=bhdUkgX7UC0J6Y+ZbzunZv7YfaERQzsK+BdPDu95g6u2pVlUQwDUc91KOw1aM5H+cm4r
	 hlO4KS45vs0PAtGm6YiT3aWP3pocj3vHkfwx6cN7S9qtatd/FwmqC1r0+iOMYzYYdnloE
	 PJVZTlfQOKhNjqpMJWKVFBG4fYRBfNOshYINkGnSAnFXOcYbFEjSnvMoY/2eQ4fBzvZ7L
	 xVJZmyyIiADtNPrGi48OJnOXqBCa8d6k/Rj0+0dPjKhb+1hE5sYy0HI81L9Hudkhx+D+K
	 O1FImIgFhI5JNUGEK7gFia/HElONU99yt6JOEeGPy7hrMlg6JC5i0HnRH/IaUU/QA2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189178;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZZrsdNnsaQ9z5DPFTZkQgw/sWutX7INNNAi31lV6y2s=;
	b=0Hf9PmvQUPDvPMI9AAVBp8pe6lnoZtwF2ndMM5ZqT5fEmOT8w9ZFe/tzAz9xfFw1mLWY
	 NIZL9doh0XrpPErK0J2aEQI/Xxj+46YhgCkJZIzgwIDMSrc1PFo00Ut7Xa+LvkyNI75LY
	 p/yMs8gi1gNcXOhu9E9apDd2baxUS+wnW1A9pgvINjWn1BBGEiMwxn6lBNP3L7E/EL9BP
	 Gyo9miQSkMBYAQcbt+Gx2IL+YQD604Hd7WNiN0J/FMRu9ckMFZLiTAceCHRS19/MXwhnp
	 9jFYf6q4GTgLgEPrd+9FJiaOFXvLavSFfykWxz8+9ouMOYnbrr1a9zzxzxi3vmoAaAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=k5JIWHJ6;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 837A9606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 08:59:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 837A9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=k5JIWHJ6
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 99B4DC935A; Fri, 25 Dec 2026 17:59:36 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798189176;
	bh=ddqLKLTOsvWJE9Mk8XGabzKQyc6lBAo0PfoB0bYWU5U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=k5JIWHJ6AbTK1K0zzj2jm7RzvgpefViaGcRIo/wQ+a23CtrrlcBmJ8s1TUnxPSfeL
	 50Lx2Fd29G2GJmMId88kiEJsJLaXXhpwTEyNdurHuZHP1tWpt4Gt8xuernD8GfOVC2
	 ImAydab3glr5c0aUUvcay+9GxzxBooHyQaiDSZwb2Enb9qCfpaOmyspxwK1qeoIHiP
	 SZGKZYzMwv5Ru9B4EQGB4eYM/4BSYh5O6LokX5VcPy5ilobjYp/+qTphBv1VDZfJIR
	 x+JxJ1fMecHVZtvZgbeMxRp0HGPcvY14+WW//U8DrsZTVwYTB5JYhILeXF4BGMmtiC
	 tSj6iELc31XFw==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
    Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>,
    Bharath SM <bharathsm@microsoft.com>, linux-cifs@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v4 2/3] smb: client: give FILE_DELETE_CHILD only to those who
 can write
Date: Fri, 25 Dec 2026 17:59:26 +0900
Message-ID: <20261225-cifs-chmod-v4-2-zakinko@snowrabbit.org>
In-Reply-To: <20261225-cifs-chmod-v4-0-zakinko@snowrabbit.org>
References: <20261225-cifs-chmod-v4-0-zakinko@snowrabbit.org>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a mount with cifsacl, chmod without a sticky bit gives the group and
everyone FILE_DELETE_CHILD, whatever the mode is. So in a directory with
0755 anyone can delete the files of the owner. The owner always gets it,
and with 0555 can delete the files of others there if the server checks
the access, as with multiuser or noperm.

The right was given to all because parse_dacl() takes a DACL where only
the owner has it for a sticky bit. Give it only along with w, and do not
see a sticky bit if neither the group nor others can write.

If they can write and the owner cannot, as in 1577, the owner still gets
it, since it is what marks the sticky bit.

The ACL for 1755 is now the same as for 0755. The sticky bit means
nothing there, so drop it from the mode that chmod sets, as is done for
other modes that do not fit into an ACL. An ACE just to remember the bit
does not work with all servers.

A directory where the server gives the owner full control and others only
read no longer shows a sticky bit, and neither does one that got 1755
before. An older client shows one on the new 0755.

A sticky bit in dir_mode is kept. With dir_mode=01755 this means that a
directory also shows it after chmod 0755, where the ACL does not say
otherwise any more. chmod leaves the same bit in the inode.

A directory keeps the ACL that it has until the next chmod.

Fixes: f2156d35c958 ("cifs: Enable sticky bit with cifsacl mount option.")
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 fs/smb/client/cifsacl.c | 44 +++++++++++++++++++++++++++++++++--------
 1 file changed, 36 insertions(+), 8 deletions(-)

diff --git a/fs/smb/client/cifsacl.c b/fs/smb/client/cifsacl.c
index d554c29..05c65d7 100644
--- a/fs/smb/client/cifsacl.c
+++ b/fs/smb/client/cifsacl.c
@@ -712,7 +712,10 @@ static void access_flags_to_mode(__le32 ace_flags, int type, umode_t *pmode,
 			!(*pdenied & mask & 0111))
 		*pmode |= mask & 0111;
 
-	/* If DELETE_CHILD is set only on an owner ACE, set sticky bit */
+	/*
+	 * If DELETE_CHILD is set only on an owner ACE, set sticky bit.
+	 * parse_dacl() clears it again if nobody else can write.
+	 */
 	if (flags & FILE_DELETE_CHILD) {
 		if (mask == ACL_OWNER_MASK) {
 			if (!(*pdenied & 01000))
@@ -794,8 +797,7 @@ static __u32 class_access_flags(umode_t mode, umode_t bits_to_use,
 		access_req &= ~FILE_READ_EA;
 	if (!(mode & 0222))
 		access_req &= ~(FILE_WRITE_EA | FILE_WRITE_ATTRIBUTES);
-	/* parse_dacl() takes a DACL without this one for a sticky bit */
-	if (allow_delete_child)
+	else if (allow_delete_child)
 		access_req |= FILE_DELETE_CHILD;
 
 	return access_req ? access_req : READ_CONTROL | SYNCHRONIZE;
@@ -806,9 +808,9 @@ static __u32 class_access_flags(umode_t mode, umode_t bits_to_use,
  * later ACE. This must not take away what the class itself is allowed.
  */
 static __u32 denied_access_flags(umode_t deny_mode, umode_t bits_to_use,
-				 __u32 allowed)
+				 bool deny_delete_child, __u32 allowed)
 {
-	return class_access_flags(deny_mode, bits_to_use, false) &
+	return class_access_flags(deny_mode, bits_to_use, deny_delete_child) &
 	       ~(allowed | FILE_READ_ATTRIBUTES | READ_CONTROL | SYNCHRONIZE);
 }
 
@@ -981,6 +983,8 @@ static void parse_dacl(struct smb_acl *pdacl, char *end_of_acl,
 	num_aces = le16_to_cpu(pdacl->num_aces);
 	if (num_aces > 0) {
 		umode_t denied_mode = 0;
+		umode_t mount_sticky = fattr->cf_mode & 01000;
+		bool exact_mode = false;
 
 		ppace = kmalloc_objs(struct smb_ace *, num_aces);
 		if (!ppace)
@@ -1005,6 +1009,7 @@ static void parse_dacl(struct smb_acl *pdacl, char *end_of_acl,
 				fattr->cf_mode &= ~07777;
 				fattr->cf_mode |=
 					le32_to_cpu(ppace[i]->sid.sub_auth[2]) & 07777;
+				exact_mode = true;
 				break;
 			} else {
 				if (compare_sids(&(ppace[i]->sid), pownersid) == 0) {
@@ -1039,6 +1044,14 @@ static void parse_dacl(struct smb_acl *pdacl, char *end_of_acl,
 		}
 
 		kfree(ppace);
+
+		/*
+		 * The group and others have no FILE_DELETE_CHILD if they cannot
+		 * write. That does not make a sticky bit. Keep one that comes
+		 * from file_mode or dir_mode.
+		 */
+		if (!exact_mode && !(fattr->cf_mode & 0022))
+			fattr->cf_mode &= ~01000 | mount_sticky;
 	}
 
 	return;
@@ -1189,13 +1202,17 @@ static void populate_new_aces(char *nacl_base,
 		sticky_set = true;
 
 	mode_to_access_flags(user_mode, 0700, &user_access);
-	user_access |= FILE_DELETE_CHILD;
+	/* A sticky bit is a FILE_DELETE_CHILD that only the owner has */
+	if ((user_mode & 0200) || (sticky_set && (nmode & 0022)))
+		user_access |= FILE_DELETE_CHILD;
+	if (!user_access)
+		user_access = READ_CONTROL | SYNCHRONIZE;
 	group_access = class_access_flags(group_mode, 0070, !sticky_set);
 	other_access = class_access_flags(other_mode, 0007, !sticky_set);
 	deny_user_access = denied_access_flags(deny_user_mode, 0700,
-					       user_access);
+					       !sticky_set, user_access);
 	deny_group_access = denied_access_flags(deny_group_mode, 0070,
-						group_access);
+						!sticky_set, group_access);
 
 	if (deny_user_mode) {
 		pnntace = (struct smb_ace *) (nacl_base + nsize);
@@ -1939,6 +1956,17 @@ id_mode_to_cifs_acl(struct inode *inode, const char *path, __u64 *pnmode,
 	rc = ops->set_acl(pnntsd, nsecdesclen, inode, path, aclflag);
 	cifs_dbg(NOISY, "set_cifs_acl rc: %d\n", rc);
 
+	/*
+	 * If only the owner can write, the ACL is the same with and without a
+	 * sticky bit. Return the one that parse_dacl() will show.
+	 */
+	if (rc == 0 && pnmode && *pnmode != NO_CHANGE_64 &&
+	    !mode_from_sid && !posix && !(*pnmode & 0022)) {
+		*pnmode &= ~01000;
+		*pnmode |= 01000 & (S_ISDIR(inode->i_mode) ?
+				cifs_sb->ctx->dir_mode : cifs_sb->ctx->file_mode);
+	}
+
 id_mode_to_cifs_acl_exit:
 	cifs_put_tlink(tlink);
 
-- 
2.54.0
