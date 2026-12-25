Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161864;
	b=BAY4CN/G8f6Uhyj+StNZSKeyZJ1Px8gPjdNgLPAHADHtszhKPQWdo4qcLjXc+hkp4Pb4
	 sCPIcK8LwK9UuY/juvh62QbOK61FAo3EOYw3NXixY5Y00H5SHjCfK5OBL0rWJjFZLRqyA
	 j9wYfL4PjRfxG906iz231/906PrHO2deHf9A4lf4mq0be0x8xOzsbSTBviHvRuqKq5InH
	 G4Hu0hKoUXCB0WUdVSBkNOBHXQ+9UlJMVo/F0yoGyUSHFMuw25gjEFP47FZoLIUplzPu3
	 l39XXdPH0AEfORpML3GUtFkmqfuahSRfguP99ZD7vNolMvTYee0L/FvAnK3i4eerPrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161864;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rYZNjsSiZ5TAS9i3JP8g7hLW6LF6oouiXSqzRoN7oSA=;
	b=D8qQCh87L5K3OTXpGODx9k9SFp2gaQDzcDQRd6nA7C68d4q8AgaX7PEAjyOUNrSGBnEY
	 go+7Z8zYXdvkZ9g7enHtBMlyvCYaGWh/klkq9wQQvlc2xuCkqnSglzkDPx0t8iqeTlf3Z
	 MKg+6ayRRGz9NGrOrKpWZKFzRw3xHMzM68IzY08QLK/a1oGI/qY1NsvzLpHveI2sfeDGc
	 +itfvM2yhMgcTuQdTIZpajcuuglMa+OEqItyfNlyMfS+BNpHbT5f/VswA841xobzLosji
	 V9vp+lM6TUXsPc/O5s8oz1PNrGCQytwtzhHcY2Xt0mZhAM1HYXcJAldcg/be+tDaXtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=hQ0PKJXH;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58AED606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 01:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58AED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=hQ0PKJXH
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 76250C9358; Fri, 25 Dec 2026 10:24:22 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798161862;
	bh=ROyZVYFMDsQWHJN8Y+D59hqy5wy5AHJ50sHmfdNB2zY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=hQ0PKJXHQL4CbWhLNG90CDEFhN5NQ6Wzu8vUqJBzDDBt9biXZ4pXF1fftw3q/ErG2
	 K3HfcRR94ZauLeyAop2A3T0kKE4VUuEn08Xih/gSzz7XDuEvfzJ6o89G9xDOCPvGTM
	 jr6oEKHMidTbdJomFwlTLC3YIYPf8XBAFTWBuAXEfBV/o694suteKRY8lMB3nUCxpD
	 lpfMDm58GWeLl0WOPajke0dNXZ73XXPO4hK0j4rlUTTXkwgyCui19sN1OCdb+d9W70
	 1MIW7U/hAfTE8dYCXBYbPs5AO2qLaRQw/KRxChzdgpETOrydwMxshz7f3od7h6npdK
	 5Nmyvh/0cOoHQ==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
    Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>,
    Bharath SM <bharathsm@microsoft.com>, linux-cifs@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v3 3/3] smb: client: show the group bits if owner and group
 have the same SID
Date: Fri, 25 Dec 2026 10:24:13 +0900
Message-ID: <20261225-cifs-chmod-v3-3-zakinko@snowrabbit.org>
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
index 48050bc..45d6033 100644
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
