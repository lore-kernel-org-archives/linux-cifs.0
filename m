Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798189181;
	b=TqsXK+rjvlr333bCv/sdftPoHWv7MBW2+a7xxl3ZSpfGwb6kJEXD9XGMlb9aDaI4ZjvK
	 ihGdDzmlwenUZgRjNJEoCLeMlLoVkOFIGWVhhxcZqJnNuepr9WzTDGIkoYV6ao/7b9V36
	 evwWHOb/ykTnua3QXVBafpquX9urbCQ4rA+R/3aC25kIBHjhl1aL3uBKty1sUyspLZkMH
	 Q/Gd1u4pyPonVZwL7kZTI31/LKqicZkY+8w/fih6PT7/JXIwjAoXzv7a1Zle994HVuUKY
	 IWf1EjAB5ysW7sCtR+jSJBVwyLJBb2vgXoofep6UMCECNtDHJK91XBwbUi5gApHbweg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189181;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VJOrLu88YDKYX6Ti8jUIQmmHT44HYzDbRKkdAVsrHR8=;
	b=r1L6QEQYuP5N5W5JrWVVh3kIX5gqB9oiR5sKUoFopAlM16hdnzRktA4TSUw1tM+dE0rT
	 5l2GqaRcX7WL3YIa7eYWMuqCqoru6bv+bEBr5XGhLtmjEEd6KMMPG2QUI5LiLE9zU4jvy
	 Ci5dZqtDGdiDh1iDB55stQxMYlkfq5W0DQsMHTZuOsoM8O5EYLzOxBrnB/UB6Os/lqNY6
	 niy5GXVqGarKGWmnDk+2/i8lII4EvzJbPzGWT15Q5LbHL2T0xmH6rDg5AlEVaiKUUccXz
	 jyH3kIPKAi5103nP7O9zZyP5ULgtsUQ9vh+aetw+Z7IKWy41gkEXy5xWMqX1qBmpoRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=FPXNwkbo;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 74706606A320
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 08:59:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74706606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=FPXNwkbo
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id B646EC935B; Fri, 25 Dec 2026 17:59:39 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798189179;
	bh=YOraq50lFUFmF03eakHowrfAXHkksySMa8D8PJTRWg8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=FPXNwkboPlx3zfG/rfCgH2fqlZ0sej8WXinypRtXbv3BgADHM8byZ+uBumdL1oNR0
	 cwjLE+O50WWGaLYhwWGVB2/iJNskqShyVAGCV1yisNiKMiwImGkIcn00qhzUlrxqfN
	 +294z3zR0b+uNJtA0W6BF+FCkWdTyJiXG9+NzutSo0XpyPwLEEtwcnRzVqyMHckiX0
	 jP9MtiWXPSpONnoiJQqVYh7cKYamVVatVTy8bwSgvkIPoXJrZc9cbF1JD5K3VwYXev
	 jrKL4vC5rO9H4T3J/BNMTkesUnw0/WezJDlzLrh5VXFVr2CE3ZDzbB9VrybTCc2TEe
	 qJjdn+XHRPj1Q==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
    Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>,
    Bharath SM <bharathsm@microsoft.com>, linux-cifs@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v4 3/3] smb: client: show the group bits if owner and group
 have the same SID
Date: Fri, 25 Dec 2026 17:59:27 +0900
Message-ID: <20261225-cifs-chmod-v4-3-zakinko@snowrabbit.org>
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

On Windows the owner and the group of a file can be the same SID. With
cifsacl, parse_dacl() then takes all ACEs of that SID for the owner, and
the group bits always read as 0. chmod 0755 sets 0555, the more
restrictive of the two modes for both, but stat shows 0505.

Show the group the bits that both the owner and others have. The bits of
the owner alone are not safe to show. With gid=, or if the SID does not
map to a gid, the file has the gid of the mount, and its members could
use the file through the mount as the owner can. So 0750 still shows
0500.

chmod now returns the same bits. The group is the owner here, so a sticky
bit only matters if others can write.

Fixes: 0f22053e811c ("cifs: Fix unix perm bits to cifsacl conversion for "other" bits.")
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 fs/smb/client/cifsacl.c | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/fs/smb/client/cifsacl.c b/fs/smb/client/cifsacl.c
index 05c65d7..c8f505a 100644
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
@@ -1045,6 +1047,16 @@ static void parse_dacl(struct smb_acl *pdacl, char *end_of_acl,
 
 		kfree(ppace);
 
+		/*
+		 * The ACEs of a SID that is both the owner and the group count
+		 * for the owner above. Show the group only the bits that others
+		 * have too: the gid can be one that has nothing to do with the
+		 * SID, such as that of the mount.
+		 */
+		if (!exact_mode && same_sid)
+			fattr->cf_mode |= (fattr->cf_mode >> 3) &
+					  (fattr->cf_mode << 3) & 0070;
+
 		/*
 		 * The group and others have no FILE_DELETE_CHILD if they cannot
 		 * write. That does not make a sticky bit. Keep one that comes
@@ -1143,6 +1155,7 @@ static void populate_new_aces(char *nacl_base,
 	u32 nsize = 0;
 	__u64 user_mode;
 	__u64 group_mode;
+	__u64 shown_group_mode;
 	__u64 other_mode;
 	__u64 deny_user_mode = 0;
 	__u64 deny_group_mode = 0;
@@ -1181,12 +1194,18 @@ static void populate_new_aces(char *nacl_base,
 		/*
 		 * Case when owner and group SIDs are the same.
 		 * Set the more restrictive of the two modes.
+		 * parse_dacl() shows the group only what others have too.
+		 * A sticky bit is for others only.
 		 */
 		user_mode = nmode & (nmode << 3) & 0700;
 		group_mode = nmode & (nmode >> 3) & 0070;
+		shown_group_mode = group_mode & (nmode << 3);
+		if (!(nmode & 0002))
+			nmode &= ~01000;
 	} else {
 		user_mode = nmode & 0700;
 		group_mode = nmode & 0070;
+		shown_group_mode = group_mode;
 	}
 
 	other_mode = nmode & 0007;
@@ -1195,7 +1214,7 @@ static void populate_new_aces(char *nacl_base,
 	deny_user_mode = ~(user_mode) & ((group_mode << 3) | (other_mode << 6)) & 0700;
 	deny_group_mode = ~(group_mode) & (other_mode << 3) & 0070;
 
-	*pnmode = user_mode | group_mode | other_mode | (nmode & ~0777);
+	*pnmode = user_mode | shown_group_mode | other_mode | (nmode & ~0777);
 
 	/* This tells if we should allow delete child for group and everyone. */
 	if (nmode & 01000)
-- 
2.54.0
