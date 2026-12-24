Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112782;
	b=ztOJy/ktazss1C/CleI6lkU7DbHsNvkwFb2eMRM1s8BUW0NYXkjei95ZOl+diefrjgp0
	 bESIUssYs4zfO063msR2QcF1S+82ISEJ4iucbgjGaAllrcGZLfmZDHj1oGdU+JPbn89xo
	 oG45FctceMCHg9Fli84IYgEvdvwssSZ6zRUZ4tzVal+y6HFWDUjnrpiB/oTtFwvk9Zkwq
	 tiS0tXF+0UFNS/CjMTIR1NeSwZbTOA2uOrr1pCgHR4GPm3kX0YuLVkwG7YhxND0Gzn6tn
	 EQ7p0XjNFZ2/9SyLx4eg1t2sussaiA8cZweB1Be4FdhpbuL6sHos82vHPF0+upMHfJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112782;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IhMrPPypcOElroZO9kdkPmqhgMCaMhqjIjbcxPRbF10=;
	b=g6Ss1sp5cIvEPslzD52nC3cslmp4FjUbCCurer/rYKPVtqqq0NYEspks3e5hAoc1hG4O
	 S1y2Owd3H35FbjxLqFL7SIzCNK0MmZYOnzQG4yixlbNAgv6VUAu3QvzMhIWzYXr068UBG
	 Vx3NxFGWjynRoisBsIjI5Ks81x6azI/ATb01Mnuwx6hY1vmpG/Tk2qAFAZLY0h8yQr855
	 /mCxJdBRN1rBi0ZVXl2i63S28p+csPy8ztDiei5OFNHwPtpi/syEwMxI7SUkGdAtIcrdY
	 YmVBsV7tXizCBIQ5SznfegT4E1dEq6JfNS/sX3D+ydMB4syTQbBqV2cdaDyF24b/rnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=PaRkY7MB;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2845A606A326
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 11:46:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2845A606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=PaRkY7MB
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 42D8DC9313; Thu, 24 Dec 2026 20:46:21 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798112781;
	bh=O6sklBATPB87HuOtzsK/VY4xQz0VKl8dj+nuei3vSjE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=PaRkY7MBcY/AqvFpJj+OHj6ORZf+TQMxcg26bClx1MWoTFxkVEr5g4CNNZ93agsvy
	 AOkdTRP8RQ/zxkuIcUwVA6eZtSjrsoG2phVie93ug33hWU/V+IFU5sbuMlEWUCCPZz
	 Zdj1nJbgq5tGs7v4t3roUNvFFLHvOebElMgmIn1xh15ged+hgJ5BoLXABQCDhzFAtC
	 yCfKdIFeLvNAWFBoroWO/BgAbqhAta+uR9pexMI4XIhWJdokQy0bVnQut/YnuZuvon
	 kjgdWh6oo8gn6sXwpHQV79Xwjx9XO4TJvGb8My4L/yfmmsO6Gq0jzv5iP5/zj84Bx2
	 3YBcSz0TjK8Lw==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
    Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>,
    Bharath SM <bharathsm@microsoft.com>, linux-cifs@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v2 3/3] smb: client: show the group bits if owner and group
 have the same SID
Date: Thu, 24 Dec 2026 20:46:06 +0900
Message-ID: <20261224-cifs-chmod-v2-3-zakinko@snowrabbit.org>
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

On Windows the owner and the group of a file can be the same SID. With
cifsacl, parse_dacl() then takes all ACEs of that SID for the owner, and
the group bits always read as 0. chmod 0755 sets 0555, the more
restrictive of the two modes for both, but stat shows 0505.

Use these ACEs for the group bits too. Leave out FILE_DELETE_CHILD there,
as it would clear the sticky bit that the owner's ACE stands for. The
group is the owner here, so the sticky bit only matters if others can
write.

Fixes: 0f22053e811c ("cifs: Fix unix perm bits to cifsacl conversion for "other" bits.")
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 fs/smb/client/cifsacl.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/fs/smb/client/cifsacl.c b/fs/smb/client/cifsacl.c
index d80eea9..a04e258 100644
--- a/fs/smb/client/cifsacl.c
+++ b/fs/smb/client/cifsacl.c
@@ -985,6 +985,8 @@ static void parse_dacl(struct smb_acl *pdacl, char *end_of_acl,
 		umode_t denied_mode = 0;
 		umode_t mount_sticky = fattr->cf_mode & 01000;
 		bool exact_mode = false;
+		bool same_sid = pownersid->num_subauth == pgrpsid->num_subauth &&
+				compare_sids(pownersid, pgrpsid) == 0;
 
 		ppace = kmalloc_objs(struct smb_ace *, num_aces);
 		if (!ppace)
@@ -1018,6 +1020,18 @@ static void parse_dacl(struct smb_acl *pdacl, char *end_of_acl,
 							&fattr->cf_mode,
 							&denied_mode,
 							ACL_OWNER_MASK);
+					/*
+					 * The SID can stand for the group as
+					 * well. FILE_DELETE_CHILD is that of
+					 * the owner then.
+					 */
+					if (same_sid)
+						access_flags_to_mode(ppace[i]->access_req &
+								~cpu_to_le32(FILE_DELETE_CHILD),
+								ppace[i]->type,
+								&fattr->cf_mode,
+								&denied_mode,
+								ACL_GROUP_MASK);
 				} else if (compare_sids(&(ppace[i]->sid), pgrpsid) == 0) {
 					access_flags_to_mode(ppace[i]->access_req,
 							ppace[i]->type,
@@ -1050,7 +1064,7 @@ static void parse_dacl(struct smb_acl *pdacl, char *end_of_acl,
 		 * write. That does not make a sticky bit. Keep one that comes
 		 * from file_mode or dir_mode.
 		 */
-		if (!exact_mode && !(fattr->cf_mode & 0022))
+		if (!exact_mode && !(fattr->cf_mode & (same_sid ? 0002 : 0022)))
 			fattr->cf_mode &= ~01000 | mount_sticky;
 	}
 
@@ -1149,6 +1163,7 @@ static void populate_new_aces(char *nacl_base,
 	__u32 user_access, group_access, other_access;
 	__u32 deny_user_access, deny_group_access;
 	bool sticky_set = false;
+	umode_t others_write = 0022;
 	struct smb_ace *pnntace = NULL;
 
 	nmode = *pnmode;
@@ -1184,6 +1199,7 @@ static void populate_new_aces(char *nacl_base,
 		 */
 		user_mode = nmode & (nmode << 3) & 0700;
 		group_mode = nmode & (nmode >> 3) & 0070;
+		others_write = 0002;
 	} else {
 		user_mode = nmode & 0700;
 		group_mode = nmode & 0070;
@@ -1201,7 +1217,7 @@ static void populate_new_aces(char *nacl_base,
 	 * If only the owner can write, a sticky bit changes nothing, and the
 	 * ACL is the same with and without it.
 	 */
-	if (!((group_mode | other_mode) & 0022))
+	if (!((group_mode | other_mode) & others_write))
 		*pnmode &= ~01000;
 
 	/* This tells if we should allow delete child for group and everyone. */
-- 
2.54.0
