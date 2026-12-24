Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112776;
	b=ncTGtJmpAMjFxWF84bPDRIrQTvVZt5hDiIJ6afgKydA4iTGVSEf39mzDsQcsTAvJGVqx
	 hTJbxfhu5bWvefJyweCMBgqlGzfU4WjRZ+OaYfQlonU+8+8oJErw6J8Tlq6B4UWzKskc/
	 /0DD0i25Fk0jzGx/L6beefzGH58b2lwgOVEkjBQlhjyosCPRt5WOE1ETfvl4xus2Q0emn
	 uRv7ZYVYO3C+Qetsk5KXuLXmcYdtJTgXXSdo8KkKP0jw6fdnfIvgEAH97R9Gl74OMTmlp
	 7F+NSkkohd54CXzeuOT84PNXCMciLfKlwl5aojK8WRx92WDeVIPENL9QB89TnZqk8Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112776;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Iy2i3rMg1PePvc5XK4mdXUK3eBSJdFNQAzx1wRbdxAk=;
	b=hpjfYrTFz7dLMFnFRGyTW+qZi8jwYGWo6cHuZYhjDTSiB+K6QW/CCRhURPEKJP+JyMxu
	 X2wODQgO3h7lY1l+1yN0eDy21FVl4OAdyi7nVIqLa5Slv83G2TMimu1RI56OyQoQbJ4v+
	 Up9ifJvcPO2NOgpqUFJ7kKRpAAYkS7oRYGSZzQCXcRyLhOfURGrCVUsSJsXQ/iYx9+HbY
	 Pd20hVK+ygtwxM9FN+Qj1SAl81d6cgx7R5gkdvXyrMBJcDpYXYbAiLidwcF5uJd1WT0Bb
	 FCxfF1Gy6k7DpUyilH3J2LfVWh0B/DWmev+FUOjgeoIznpmEHesvP//0eAOEWwBD98A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=vPl8BAYh;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E4ADF606A33B
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 11:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4ADF606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=vPl8BAYh
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 08544C9358; Thu, 24 Dec 2026 20:46:15 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798112775;
	bh=R8X6JzyDZEMHLf8EpTdgEKORuQNLHLczeppxptCpCXw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=vPl8BAYhZQCWi1fdy4Ef3AtJ5ghtfp5fN7F8mXKZwjKz8VV+R8d8MYPPNz9OA//X8
	 JCZU0+ACc1Qz9GT0CkhDSKzp0JlhmDhfDQtLRjnanm8oJLGIF1j67/jgE/cCIat7F/
	 Bxhk/wPpJR3prAebyUo02P4KMckh3T5q5h40S2KlJPXdqd99blFuzzG57R+cRENBEQ
	 2AWDHLCDIqA6ezi2wTp8NcySgtv7Y0STuOOX4x6K35sAZSrrGlgVKDjOCJkkURHMB+
	 UAJT6eJMzkMoPT5ICsJhpN7/dVW50Z8HQ3heqjZMR2MBXMi5xHJjF06D9tZ92d0/UX
	 PKjAdt4HTG7bQ==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
    Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>,
    Bharath SM <bharathsm@microsoft.com>, linux-cifs@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v2 1/3] smb: client: use the rights that the mode means in
 chmod with cifsacl
Date: Thu, 24 Dec 2026 20:46:04 +0900
Message-ID: <20261224-cifs-chmod-v2-1-zakinko@snowrabbit.org>
In-Reply-To: <20261224-cifs-chmod-v2-0-zakinko@snowrabbit.org>
References: <20261224-cifs-chmod-v2-0-zakinko@snowrabbit.org>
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

On a mount with cifsacl, chmod turns each class of the mode into an ACE
that allows, and into one that denies if a later class has more bits.
The rights come from SET_FILE_READ_RIGHTS, SET_FILE_WRITE_RIGHTS and
SET_FILE_EXEC_RIGHTS. These overlap, and each has DELETE, WRITE_DAC and
WRITE_OWNER, which only the owner should have.

So the group and everyone get these rights with any of r, w and x. And
an ACE that denies one bit also denies rights that the class needs for
the bits that it has: with 0624 the group cannot open the file to write.

Give the group and everyone just what r, w and x stand for, with the
rights to write attributes only for w and to read EAs only for r. Deny
only what the class is not allowed itself. A class with no bits gets
READ_CONTROL and SYNCHRONIZE at most: Samba without acl_xattr takes
FILE_READ_EA for r.

The ACE that denies the group now comes after the one that allows the
owner if they have any right in common, not only for r, w and x. An
owner who is in the group would lose that right otherwise. So more modes
get a deny ACE after an allow ACE, as 0705 does already.

With 0, 2, 4 and 6 for each class, 18 of the 64 modes gave a class less
than the mode. Now all of them give what the mode says, and all 512
modes read back as before. FILE_DELETE_CHILD stays as it is here, since
its absence is what marks a sticky directory.

A file keeps the ACL that it has until the next chmod.

Fixes: 97837582bc1e ("[CIFS] Allow setting mode via cifs acl")
Fixes: 0f22053e811c ("cifs: Fix unix perm bits to cifsacl conversion for "other" bits.")
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 fs/smb/client/cifsacl.c | 91 ++++++++++++++++++++++++++++-------------
 1 file changed, 63 insertions(+), 28 deletions(-)

diff --git a/fs/smb/client/cifsacl.c b/fs/smb/client/cifsacl.c
index d0f6a55..d554c29 100644
--- a/fs/smb/client/cifsacl.c
+++ b/fs/smb/client/cifsacl.c
@@ -776,27 +776,51 @@ static __u16 cifs_copy_ace(struct smb_ace *dst, struct smb_ace *src, struct smb_
 	return size;
 }
 
+/*
+ * What a mode allows the group or everyone. SET_FILE_*_RIGHTS are for the
+ * owner: each of them also has the rights to delete the file and to change its
+ * DACL and owner, and to read and write its attributes. Some servers take
+ * the right to read EAs for r, so do not give it without r.
+ */
+static __u32 class_access_flags(umode_t mode, umode_t bits_to_use,
+				bool allow_delete_child)
+{
+	__u32 access_req;
+
+	mode &= bits_to_use;
+	mode_to_access_flags(mode, bits_to_use, &access_req);
+	access_req &= ~(DELETE | WRITE_DAC | WRITE_OWNER);
+	if (!(mode & 0444))
+		access_req &= ~FILE_READ_EA;
+	if (!(mode & 0222))
+		access_req &= ~(FILE_WRITE_EA | FILE_WRITE_ATTRIBUTES);
+	/* parse_dacl() takes a DACL without this one for a sticky bit */
+	if (allow_delete_child)
+		access_req |= FILE_DELETE_CHILD;
+
+	return access_req ? access_req : READ_CONTROL | SYNCHRONIZE;
+}
+
+/*
+ * What to deny a class so that it does not get the bits in deny_mode from a
+ * later ACE. This must not take away what the class itself is allowed.
+ */
+static __u32 denied_access_flags(umode_t deny_mode, umode_t bits_to_use,
+				 __u32 allowed)
+{
+	return class_access_flags(deny_mode, bits_to_use, false) &
+	       ~(allowed | FILE_READ_ATTRIBUTES | READ_CONTROL | SYNCHRONIZE);
+}
+
 static __u16 fill_ace_for_sid(struct smb_ace *pntace,
-			const struct smb_sid *psid, __u64 nmode,
-			umode_t bits, __u8 access_type,
-			bool allow_delete_child)
+			const struct smb_sid *psid, __u32 access_req,
+			__u8 access_type)
 {
 	int i;
 	__u16 size = 0;
-	__u32 access_req = 0;
 
 	pntace->type = access_type;
 	pntace->flags = 0x0;
-	mode_to_access_flags(nmode, bits, &access_req);
-
-	if (access_type == ACCESS_ALLOWED && allow_delete_child)
-		access_req |= FILE_DELETE_CHILD;
-
-	if (access_type == ACCESS_ALLOWED && !access_req)
-		access_req = SET_MINIMUM_RIGHTS;
-	else if (access_type == ACCESS_DENIED)
-		access_req &= ~SET_MINIMUM_RIGHTS;
-
 	pntace->access_req = cpu_to_le32(access_req);
 
 	pntace->sid.revision = psid->revision;
@@ -1109,6 +1133,8 @@ static void populate_new_aces(char *nacl_base,
 	__u64 other_mode;
 	__u64 deny_user_mode = 0;
 	__u64 deny_group_mode = 0;
+	__u32 user_access, group_access, other_access;
+	__u32 deny_user_access, deny_group_access;
 	bool sticky_set = false;
 	struct smb_ace *pnntace = NULL;
 
@@ -1162,42 +1188,51 @@ static void populate_new_aces(char *nacl_base,
 	if (nmode & 01000)
 		sticky_set = true;
 
+	mode_to_access_flags(user_mode, 0700, &user_access);
+	user_access |= FILE_DELETE_CHILD;
+	group_access = class_access_flags(group_mode, 0070, !sticky_set);
+	other_access = class_access_flags(other_mode, 0007, !sticky_set);
+	deny_user_access = denied_access_flags(deny_user_mode, 0700,
+					       user_access);
+	deny_group_access = denied_access_flags(deny_group_mode, 0070,
+						group_access);
+
 	if (deny_user_mode) {
 		pnntace = (struct smb_ace *) (nacl_base + nsize);
-		nsize += fill_ace_for_sid(pnntace, pownersid, deny_user_mode,
-				0700, ACCESS_DENIED, false);
+		nsize += fill_ace_for_sid(pnntace, pownersid, deny_user_access,
+				ACCESS_DENIED);
 		num_aces++;
 	}
 
 	/* Group DENY ACE does not conflict with owner ALLOW ACE. Keep in preferred order*/
-	if (deny_group_mode && !(deny_group_mode & (user_mode >> 3))) {
+	if (deny_group_mode && !(deny_group_access & user_access)) {
 		pnntace = (struct smb_ace *) (nacl_base + nsize);
-		nsize += fill_ace_for_sid(pnntace, pgrpsid, deny_group_mode,
-				0070, ACCESS_DENIED, false);
+		nsize += fill_ace_for_sid(pnntace, pgrpsid, deny_group_access,
+				ACCESS_DENIED);
 		num_aces++;
 	}
 
 	pnntace = (struct smb_ace *) (nacl_base + nsize);
-	nsize += fill_ace_for_sid(pnntace, pownersid, user_mode,
-			0700, ACCESS_ALLOWED, true);
+	nsize += fill_ace_for_sid(pnntace, pownersid, user_access,
+			ACCESS_ALLOWED);
 	num_aces++;
 
 	/* Group DENY ACE conflicts with owner ALLOW ACE. So keep it after. */
-	if (deny_group_mode && (deny_group_mode & (user_mode >> 3))) {
+	if (deny_group_mode && (deny_group_access & user_access)) {
 		pnntace = (struct smb_ace *) (nacl_base + nsize);
-		nsize += fill_ace_for_sid(pnntace, pgrpsid, deny_group_mode,
-				0070, ACCESS_DENIED, false);
+		nsize += fill_ace_for_sid(pnntace, pgrpsid, deny_group_access,
+				ACCESS_DENIED);
 		num_aces++;
 	}
 
 	pnntace = (struct smb_ace *) (nacl_base + nsize);
-	nsize += fill_ace_for_sid(pnntace, pgrpsid, group_mode,
-			0070, ACCESS_ALLOWED, !sticky_set);
+	nsize += fill_ace_for_sid(pnntace, pgrpsid, group_access,
+			ACCESS_ALLOWED);
 	num_aces++;
 
 	pnntace = (struct smb_ace *) (nacl_base + nsize);
-	nsize += fill_ace_for_sid(pnntace, &sid_everyone, other_mode,
-			0007, ACCESS_ALLOWED, !sticky_set);
+	nsize += fill_ace_for_sid(pnntace, &sid_everyone, other_access,
+			ACCESS_ALLOWED);
 	num_aces++;
 
 set_size:
-- 
2.54.0
