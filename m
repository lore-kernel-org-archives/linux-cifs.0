Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161857;
	b=Q69AMlrTw785hlzFtTWZ+rJRwT5MejSHMQ1t5ytyPi+hnil2Y192RVqd+Xdf8c4UNACC
	 VoTTwVVeFBCiGIDAA++Aqn6TezKX96bqyal5YMKAd+uPmbm/xDE3AABC/iOQi8/lntwfG
	 oy0NGG5CHqGWqWMLStNk+XvrjhVzKUA3J3lS9LgGVlgmpqGnuCIBc9mTw5jykCiy4Iagw
	 MnmnFoB/jsXgd/A/84rdtq9GAwY8ze4WXLHKQb+UsGDHAjFWzFVeXfYt9LI8JXd5bPRBQ
	 9uWPKoxt4swU5NFwMeDuyDsfLVx/wwenZysd+tUNnmrUNWWyZ3cq5BP2KW0vpNKwiTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161857;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Iy2i3rMg1PePvc5XK4mdXUK3eBSJdFNQAzx1wRbdxAk=;
	b=hU5xoBbsuvuVqKngnP+gOrpBz6kMhAsYWM8pxhD5eE99v87tFH4dHbgBT7VK8GQnqOk0
	 5XyvMpjxfmpJxCoedC/bexdgkG8INZnYXaxmn+osfPFiBrU+rtroVznwDpXxsexZ+cn9n
	 BpaAnDP7utHB6b9bpGsvyavfP9aG/GliYDadm4YEtfNAfxm02VVUvcmR7voKzmTU1CRiH
	 4AkNb4wLX6UDnemaVwWMkWKnrd2fmYDLCG2KzMQcNmlbMrXpijWgiRwYQbTo4cXOXc7or
	 ny16CLwzpQ+rDz6tjPoZpSXHS6iXJbHSWfDCK/VyovBsAt/83P03n1PzvysrVK2K+sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=vvoMheP7;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 27D66606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 01:24:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27D66606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=vvoMheP7
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 3B737C935A; Fri, 25 Dec 2026 10:24:16 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798161856;
	bh=R8X6JzyDZEMHLf8EpTdgEKORuQNLHLczeppxptCpCXw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=vvoMheP7X4B8u6N1DhQxdF7OH0pHdhEKhelklISvTN0JVfbG0YFTxcm6JY/2B7/I9
	 TXKhsvytiYjjgdTZLiJBbL6yKU8E+ZLGRTRg6xK7tPOAuICluD/bE0Ecw/Ys1gA0r9
	 QEXnEoUtWROTfTpmZ1aXa+fBCsK/9qBf67hDCqSZSBjHVPjXZAMc+iu7mv0u9l3XXP
	 vAaQC1yLzxSzOwLQnOA5IywCR7kZ2AKS4UaSOuTMSv1L0FQBKNG0e+IX3RlcVhfwiD
	 BtNMnSTnJp8VPHzcki1ixn7+BUz45n3E7rWCaPUKyjJv8+7jvU4TmkUC/xUNPD/his
	 dOAFLQ5HxdSrA==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
    Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>,
    Bharath SM <bharathsm@microsoft.com>, linux-cifs@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v3 1/3] smb: client: use the rights that the mode means in
 chmod with cifsacl
Date: Fri, 25 Dec 2026 10:24:11 +0900
Message-ID: <20261225-cifs-chmod-v3-1-zakinko@snowrabbit.org>
In-Reply-To: <20261225-cifs-chmod-v3-0-zakinko@snowrabbit.org>
References: <20261225-cifs-chmod-v3-0-zakinko@snowrabbit.org>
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
