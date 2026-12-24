Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078695;
	b=5YQ5s/3jEZz/xECAB2Ovl7x+JMJtMvl6SmNopuR8Dd7P7bQgcSYe2iyppmCS8nhLeGjY
	 GELtfKnUOpwAbEAOrde1zFnIkua40dyxMNPdEEoFUgbDID46BUArmSwO4k5kz4iJEow7f
	 wCrer9iPmc2YbT0Rhymvnlq9+IvMMoEGA64USbuoU7qAw3Jqbl8Pfewexzvq93AZiq6uT
	 TSFmwB9G/FhpxX6dMylKl30n0J36pBF2VXdQGU772555Y7IuAUdalmzXLER/kfpFOj69C
	 NooejnUsSB6tboduLxBl32YYQub9d/fzIgxIywYFTgF9CZkiCuz76JMsBI5kHUCKMOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078695;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GfDQmDLqKH/S5phzlrKEp1xt4w7x9noOT/rofCQf2HQ=;
	b=U7fhQkSNE2miFE/1uRLZFe+bCH37Fm6Bgp6er6cVr4ieQM4AbQBQiSAnXOFIuKuIsjxk
	 wNxdUyJ1XfJk0C9q8kisvOAKn2WTvl6/MVGgUftCA/TsrBIyMW5bL4NMaR2IaW8QubJaW
	 6pYO6FoOWRDeZ87SUYrWcnvRYqGcTwizuZFWUpSbfePIbKnOCEBLAZPWbRgBH82fqvZB2
	 ncUCp+ub1m0iSu2MQhxYS2zseTC/QCxQTDeK+Mg/4fgzFNH5td1QRNI0aFwUE3v3LxQU2
	 7LqYncyTn9AsAuWkWSTQE7eHw6KhrR3IOOxfPt/sRau9lKVB+mQ73zv1Watf9SlFMeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=vxvfO0ac;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D111606A33B
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 02:18:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D111606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=vxvfO0ac
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 44948C935A; Thu, 24 Dec 2026 11:18:13 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798078693;
	bh=eC0SmhT6mY2V0ng8+ei8zdh6/+WyXuTvrWqfO5GS/Uc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=vxvfO0ace2AJdbJxb0XOFHkLUmi4SmslXFok7N2W3vNYuUq4ajyXIaFlZ5tDhkgV2
	 ZNITtTec/0/jc7J2VIa6DAMuZXcbbONa4Y5Q+tW7gVEW9QQ40IU2s6GBXPCHptSDWr
	 XTGGgecPnFVWa9c1j4MSJalE1Qb6XJiyt/bDr7D4ECLuA2OcaK6twfEk2O+2ldtaUI
	 6EbAd7l/IxnUfqLOGoLl8MzvEAmlbl0SKSPSfPcPeRpShiVARusaEoPUJtswiVLskp
	 bAIRx6akRb9og629yltQUxPstxgdU9j+uTDVCd2A2L0NWbZ0v2SnAu0aM8v3jwc4pf
	 Rju9JdDWXv7+Q==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
    Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>,
    Bharath SM <bharathsm@microsoft.com>, linux-cifs@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH 2/2] smb: client: give FILE_DELETE_CHILD only to those who can
 write
Date: Thu, 24 Dec 2026 11:13:53 +0900
Message-ID: <20261224-cifs-chmod-v1-2-zakinko@snowrabbit.org>
In-Reply-To: <20261224-cifs-chmod-v1-0-zakinko@snowrabbit.org>
References: <20261224-cifs-chmod-v1-0-zakinko@snowrabbit.org>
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

A directory keeps the ACL that it has until the next chmod.

Fixes: f2156d35c958 ("cifs: Enable sticky bit with cifsacl mount option.")
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 fs/smb/client/cifsacl.c | 32 +++++++++++++++++++++++++-------
 1 file changed, 25 insertions(+), 7 deletions(-)

diff --git a/fs/smb/client/cifsacl.c b/fs/smb/client/cifsacl.c
index 224cd0e..0919cb7 100644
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
 
@@ -981,6 +983,7 @@ static void parse_dacl(struct smb_acl *pdacl, char *end_of_acl,
 	num_aces = le16_to_cpu(pdacl->num_aces);
 	if (num_aces > 0) {
 		umode_t denied_mode = 0;
+		bool exact_mode = false;
 
 		ppace = kmalloc_objs(struct smb_ace *, num_aces);
 		if (!ppace)
@@ -1005,6 +1008,7 @@ static void parse_dacl(struct smb_acl *pdacl, char *end_of_acl,
 				fattr->cf_mode &= ~07777;
 				fattr->cf_mode |=
 					le32_to_cpu(ppace[i]->sid.sub_auth[2]) & 07777;
+				exact_mode = true;
 				break;
 			} else {
 				if (compare_sids(&(ppace[i]->sid), pownersid) == 0) {
@@ -1039,6 +1043,13 @@ static void parse_dacl(struct smb_acl *pdacl, char *end_of_acl,
 		}
 
 		kfree(ppace);
+
+		/*
+		 * The group and others have no FILE_DELETE_CHILD if they cannot
+		 * write. That does not make a sticky bit.
+		 */
+		if (!exact_mode && !(fattr->cf_mode & 0022))
+			fattr->cf_mode &= ~01000;
 	}
 
 	return;
@@ -1184,6 +1195,13 @@ static void populate_new_aces(char *nacl_base,
 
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
@@ -1193,9 +1211,9 @@ static void populate_new_aces(char *nacl_base,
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
