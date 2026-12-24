Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112779;
	b=BqwcT664l24Z1BNQTZGwyWZj6jNTfCVTzoE3amA0xHl9ILxUyuFUclYHINh6j7s/CcMa
	 vrlJ5cDqUORL2Krr+BTg+xG/7+uXKxvS8n+K78ADZ1OY5kF+4BfusfmI4HwraoUVEhzTb
	 bfKkNtWW/2ycHd004qkNPmdkhl/0QUFT2QS1WMfkaZttgvH7pkMI/Vnr/13qLX7FG+xwn
	 +d3ffopg4MOt2x3nDmjSd/W/tndXNyoLdH+mEurKMEXSWbVsA7spfpZPG9PpkWISdyLXj
	 4Lv6d7Aumf/kDWLGcyE1ho8HeW/wKZfKkq28VakYcEe/SbhMXN2Q97+SIRkPz0X9TNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112779;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Sh0CkZ2YExmftSV205J+bxqdPv9lK+mbeeRuwRiqqQ0=;
	b=s10E+27FTde2hPVUySHwOTAVLBDy33oZ3u38nlbegnoBSAauYfx+wzTJg10orZoHGE0i
	 WHhAJn+qh+nocETOk195SmoBC+p+cEDrECaLXACxh9bTthPopwxzOJp1I6MZqJyLFhTLB
	 74Z4tf+hUQcc7Whi4RhgtElHY7fY/HhnzyNT0P71Hn/cNePG9hupJGJp5cm0CbJYDVY0C
	 wS8xILob8xhkGi2meUsjJxPyUbOoTqd4NuaX1kwtkHfaqambxF1JltYwZjm7V7UpLzjNt
	 oAxPORprHOnp6A4gTxQAcr0qBgM8Fz+t92KbdOiQ4H7UKVJhYcT+X1m5XW61zVdmc1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=OLqTARZZ;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ED31D606A31F
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 11:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED31D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=OLqTARZZ
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 2550FC935A; Thu, 24 Dec 2026 20:46:18 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798112778;
	bh=moTQlo36vhkpzaia8iL9tz835FRETPZU/CvJwA7ZRqw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=OLqTARZZXub61j9q+onLXkud6AmegoXATkUbB20kRr6v3qTanRyn3upo1XlFXTx1c
	 lSQpR2R1pYWCuTOe6mQW/PytgCJXTffH9xFGYrK4B8rRqLR4CQrMRG+HIEcuFmJJDH
	 Nns0KhVyieiDN2Kdms9B8shL/u8Z77lxxH9a8FWDT5EOtskiz6IU7ogYTAlf5oSB6F
	 xOm0YRWY1wJw+y6hroZARpu60IuRsYD3Lxo7DtDwZKyk6yn7k8T1Nm1kvFzDz2oDM0
	 1TebJ4rfncaLHpuhCjgIjdY13OkGZjA9fszOVNmIplWA6b3pteeuu0ujTIpg3YPSIT
	 DlWklg3+j46EA==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
    Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>,
    Bharath SM <bharathsm@microsoft.com>, linux-cifs@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v2 2/3] smb: client: give FILE_DELETE_CHILD only to those who
 can write
Date: Thu, 24 Dec 2026 20:46:05 +0900
Message-ID: <20261224-cifs-chmod-v2-2-zakinko@snowrabbit.org>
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

On a mount with cifsacl, chmod without a sticky bit gives the group and
everyone FILE_DELETE_CHILD, whatever the mode is. So in a directory with
0755 anyone can delete the files of the owner.

The right was given to all because parse_dacl() takes a DACL where only
the owner has it for a sticky bit. Give it only along with w, and do not
see a sticky bit if neither the group nor others can write.

The ACL for 1755 is now the same as for 0755. The sticky bit means
nothing there, so drop it from the mode that chmod sets, as is done for
other modes that do not fit into an ACL. An ACE just to remember the bit
does not work with all servers.

A directory where the server gives the owner full control and others only
read no longer shows a sticky bit, and neither does one that got 1755
before. An older client shows one on the new 0755.

A sticky bit in dir_mode is kept. With dir_mode=01755 this means that a
directory also shows it after chmod 0755, where the ACL does not say
otherwise any more.

A directory keeps the ACL that it has until the next chmod.

Fixes: f2156d35c958 ("cifs: Enable sticky bit with cifsacl mount option.")
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 fs/smb/client/cifsacl.c | 34 +++++++++++++++++++++++++++-------
 1 file changed, 27 insertions(+), 7 deletions(-)

diff --git a/fs/smb/client/cifsacl.c b/fs/smb/client/cifsacl.c
index d554c29..d80eea9 100644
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
@@ -1184,6 +1197,13 @@ static void populate_new_aces(char *nacl_base,
 
 	*pnmode = user_mode | group_mode | other_mode | (nmode & ~0777);
 
+	/*
+	 * If only the owner can write, a sticky bit changes nothing, and the
+	 * ACL is the same with and without it.
+	 */
+	if (!((group_mode | other_mode) & 0022))
+		*pnmode &= ~01000;
+
 	/* This tells if we should allow delete child for group and everyone. */
 	if (nmode & 01000)
 		sticky_set = true;
@@ -1193,9 +1213,9 @@ static void populate_new_aces(char *nacl_base,
 	group_access = class_access_flags(group_mode, 0070, !sticky_set);
 	other_access = class_access_flags(other_mode, 0007, !sticky_set);
 	deny_user_access = denied_access_flags(deny_user_mode, 0700,
-					       user_access);
+					       false, user_access);
 	deny_group_access = denied_access_flags(deny_group_mode, 0070,
-						group_access);
+						!sticky_set, group_access);
 
 	if (deny_user_mode) {
 		pnntace = (struct smb_ace *) (nacl_base + nsize);
-- 
2.54.0
