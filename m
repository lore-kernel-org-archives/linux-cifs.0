Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728516;
	b=MnDrJO/I6UV9xInnQed8Me3eHazZwtbI4Mhiy+59fLGLvyvvWl0cZqFWyjkZxNeP5ZH7
	 sELdMFyMqBBYjGJ5vTLI8MgT9GsdA2owuWdJD/gPtfDDUHrSP7QnaaMH3XHNeyu1jxi0M
	 i8wNaU1OAetXj/mqtLptwudaytQMXTRqXovCxnc3V3wJehbU9WsLPjr7Jf+XwDCe3nsUT
	 MdtSK/ijMXlAVCIzmO8kj3AMxfOso97ddLYW/m66tD2rsjQSLrTKd/7GRpkMDm3IT1hkx
	 FcmqpbCoWFMnSBuESMyx/Sngk/JysSGdDlOkpx0WDc7sYZ1oDstugAHWU2JAjZPkESA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=64dK57EBNV9bjnkFWzR7Ge8N13mJ5vZrvlSpvlBUfQo=;
	b=isBVf/5qqqtwrVLndG5QXXmyM45HZ4D7YQ/VycHYr7CpLudJolcDdE0AmX/ODYzGLhsr
	 ReofU09t1FixaNie4AZfUA22mmhjX65ScaTk2zpw6S+swjvFivTLhCUw3hBQnKZY9quJK
	 yt1cZO6ALy/dWv4WfJnAYAxDBZtMIoIYuKBcKbo/2mGKMcrqwI304Ps5koaS98rU+lrCg
	 NVfRhVHH4SAKkyn6A6vOzxhPzCPbuObcYrCrTqgpZi6a/Db3mkKNC0USVB6E9L4XcGHDX
	 44LTdCkC8SxZveyRmlOlPWj9L0Td/YTIYWIQQyxyv7UsV1Wv58pXEqGPXiLjfoJS4Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BAwtktC4;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54556606A31F
	for <linux-cifs@vger.kernel.org>; Thu, 31 Dec 2026 14:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54556606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BAwtktC4
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso7194478f8f.1
        for <linux-cifs@vger.kernel.org>; Thu, 31 Dec 2026 06:48:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798728515; x=1799333315; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=64dK57EBNV9bjnkFWzR7Ge8N13mJ5vZrvlSpvlBUfQo=;
        b=BAwtktC4fDWFoqG63BIhlcTVFu7o9OiZXhHCIliPikyYuuAvxjxtnMVmpA+lGem+RL
         pm6Bij4C3D+r8k7rEJvAFkcOBhWUVvUVMG10JALFszlosATxGmveNsNbwunCRrgXatF9
         KEU2ecJwgM0Z5pD1VXBALRpvnEgu/vxBXwe5Hd4MK76tSAQMdZeH+IW3G6vqcopGPydO
         f3yRl+tIL8rm1GIcdqmB4iP0oi6ZeePpQmLzeH9GOH4x+Upr+YHUN9vBMiUzk7G+LR5d
         c4ekCYhLiZSiayodHrWhkSF+fQWiXo2l2Y85ImKA4YQ1MvDEZjd9KwcHmstNFD5pqASv
         8nPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728515; x=1799333315;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=64dK57EBNV9bjnkFWzR7Ge8N13mJ5vZrvlSpvlBUfQo=;
        b=OdWRB25BZ6DZ9t5iaOw5ajeSBDFWeh232TQlBNKR6/aFe95oIf5Jk/A4A2PUtLiR5W
         P0shg+wu6jEmBYQkVjOwedm53dZKkJ1G9afoOx/5Xl2zrg+F4YElsLuQarpRhGet9rWX
         c0k4gVXoCF7GUqspvTFK895YJC0LFbejjUrI5CNt9HhcaLqVOBh7dLi1hxDP0m1z0eg5
         OlpxwC6dr+8PJCe092tc5c+o2eJZduHFBaKBPSlkp9gVGAviM5GGEkiAgVhZ/glMw8rt
         AFWi4pGRDya2ndpjrIMqfxXhbb40E20IAMbmYTpR8RQbCZsxGWQyzuFVXOSXc0Mx5EEV
         vFag==
X-Forwarded-Encrypted: i=1; AL+hErFQZVFbcq3Yj3gFnafEX/W1dLFxrDP5i72cvtszYXTwxhbA/NT5TC1+kpeo7qpQijFJt0eb7/fvcGob@vger.kernel.org
X-Gm-Message-State: AB4q+uFRlrUfE+TdSAd9LBMzWXka+PNDThAF90S/WKj+SfSZDIlXnukO
	v4fYv7P6EjRdlJmG1ICZUbLNfFrbZwWRjy5LjbcLkqdTwoa/nIMMrOl1
X-Gm-Gg: AZFdTZdFP/8p5LYSg072JcMxVBObOji6ERCtgdfgpn3wYTO0qMqwB2a6LrcKS/L8i2H
	rF2e+wNcmsr8c6wdLXhM+I3on9JBD7GAm5E8ykLU/lbcLZJm2i1XNfgq8hUaEgoejoVVqQzO/gZ
	7ZEa+FJXofOvFi2kBKH0vU2W7SxfpE/A3zylNMFP+Puw5eVAGN5IuZIzKMuNtAWdcNbSBlSwULX
	XvxNCG9YnhzAnbXgmOQHm/mt0y8FsqD1XuVFtRG1y465y5dN7bsdRWruMPXLyeTWq4W5RSurAn+
	YF1mP7AfOTA+V95gsOJ125Gyumcx1e/7QGJxE/6VyAvsqtTSayeqLpf7Gs/LBpPbVIxQ2+T7S0e
	5RIfdEQujygnr7+eKEl9+lb5i6KToUDTmknTDAVQpTXyWxkzowL2Gu6h2Xj8VTRPxuAciuG+XRP
	mzVYzNYSNJNVW7QjMKO9ooBL7HGyBsobASzjnsQyL74udrog80b9bGTLEEk6NG4FsfiCWumyS0O
	o7OK5UyH1Mxe+2KOgyeOZEOZNB+J9Rt342prUbBcXCWlDBs1DAjZ2ewnv4ZU0TUBH0TN8Ym8XGR
	elQPPzYU6uifa9RQxF3FHMAZlLFJXkTG4DKOrDhZThC1cCEcVDExym7Hi4ZbZnohm+JjxZDEjCh
	atV4b+wS//ScTuHtj8FlxMuP4n903eWaWdJIm0pmDSona36y/oIOahn4QUkfF0UWgsmKlkBXGMA
	==
X-Received: by 2002:a05:6000:4402:b0:493:d5f0:4e68 with SMTP id ffacd0b85a97d-4f00deef6b2mr37804651f8f.36.1798728514607;
        Thu, 31 Dec 2026 06:48:34 -0800 (PST)
Received: from blackwall.tailbdbaf1.ts.net (185-73-105-58.static.wolfnet.cz. [185.73.105.58])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm66897452f8f.54.2026.12.31.06.48.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:48:34 -0800 (PST)
From: Vladislav Lesnichenko <lesnichenko.study@gmail.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Subject: [PATCH v2 1/3] smb: client: require ownership to set security descriptor xattrs
Date: Thu, 31 Dec 2026 14:43:48 +0000
Message-ID: <20261231144350.1122267-2-lesnichenko.study@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231144350.1122267-1-lesnichenko.study@gmail.com>
References: <20261231144350.1122267-1-lesnichenko.study@gmail.com>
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

An ordinary user can change the security descriptor of a file that belongs
to somebody else, with setxattr() on system.cifs_acl and the other
system.cifs_* and system.smb3_* names. chmod() by the same user fails with
EPERM.

The VFS leaves the check for system.* to the filesystem, and
cifs_xattr_set() has none. Commit b73b9a4ba753 ("[CIFS] Allow to set
extended attribute cifs_acl (try #2)") left the decision to the server, but
without multiuser the server only sees the account of the mount. If that
account may change the descriptor, so may every user who can reach the
file.

With cifsacl or modefromsid the client takes the mode from the DACL. So a
user could read and write a file of root with mode 0600, and with
modefromsid set the setuid bit. With the POSIX extensions the server may
take the mode from the DACL. On other mounts only the descriptor on the
server changes.

For system.cifs_acl and system.smb3_acl require ownership or CAP_FOWNER, as
chmod() does. With modefromsid or the POSIX extensions, where the DACL can
hold S_ISGID, also require membership in the group of the file or
CAP_FSETID. chmod() would silently drop S_ISGID in that case, but the DACL
is passed on as it is, so the request is refused with EPERM instead. Clear
the owner, group and SACL offsets of the descriptor before it is sent, and
SACL_PRESENT, as without an offset that would mean a NULL SACL. A server
may apply them even if only the DACL is requested, and the client shouldn't
rely on the server to ignore them.

The other names can set the owner and group. Their SIDs aren't translated
from the user namespace of the caller, and nothing clears setuid and setgid
as chown() does. So require CAP_CHOWN, CAP_FOWNER and CAP_FSETID in the
initial user namespace for them. That includes system.smb3_ntsd_sacl, as a
server may apply all that is in the descriptor.

The permission checks don't apply with noperm, which multiuser implies: the
client makes no such checks there. The offsets are cleared on all mounts,
and a value shorter than the descriptor header is refused with EINVAL
before it is sent.

Without noperm, this no longer works:
 - setcifsacl by users who don't own the file on the client, such as on a
   mount without uid= and without a mapping for the owner, where all files
   belong to the user who mounted
 - setcifsacl -o and -g, and setting any name other than system.cifs_acl
   and system.smb3_acl, without those capabilities. That includes the owner
   of the file and root in a user namespace
 - with modefromsid or posix, a change of the DACL by an owner who isn't in
   the group of the file, such as with uid= and without gid=

Apart from that, setcifsacl -a, -D, -M and -S by the owner work as before.
On all mounts, including noperm, an owner, group or SACL in a descriptor
that is set through system.cifs_acl or system.smb3_acl is now ignored.

Fixes: b73b9a4ba753 ("[CIFS] Allow to set extended attribute cifs_acl (try #2)")
Cc: stable@vger.kernel.org # needs adjustments for <= 6.12
Signed-off-by: Vladislav Lesnichenko <lesnichenko.study@gmail.com>
---
v2: see the cover letter.

The S_ISGID check is coarse: an owner outside the group of the file can't
set any DACL, even one without a mode ACE. Looking at the ACEs would avoid
that. I kept it simple; tell me if you prefer the other way.

This applies to 6.18.y and later as it is. 6.12.y needs
cifs_sb->mnt_cifs_flags in place of cifs_sb_flags(). I can send backports.

 fs/smb/client/xattr.c |   47 +++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/fs/smb/client/xattr.c b/fs/smb/client/xattr.c
index a1048f2355d9..1e6900f31031 100644
--- a/fs/smb/client/xattr.c
+++ b/fs/smb/client/xattr.c
@@ -167,14 +167,61 @@ static int cifs_xattr_set(const struct xattr_handler *handler,
 	case XATTR_CIFS_NTSD:
 	case XATTR_CIFS_NTSD_FULL: {
 		struct smb_ntsd *pacl;
+		unsigned int sbflags = cifs_sb_flags(cifs_sb);
 
 		if (!value)
 			goto out;
+		/*
+		 * The VFS leaves the permission check for system.* to the
+		 * filesystem, and without multiuser the server only sees the
+		 * account of the mount.
+		 */
+		if (!(sbflags & CIFS_MOUNT_NO_PERM)) {
+			/* The DACL can hold S_ISGID */
+			bool sgid = (sbflags & CIFS_MOUNT_MODE_FROM_SID) ||
+				    pTcon->posix_extensions;
+			vfsgid_t vfsgid = i_gid_into_vfsgid(idmap, inode);
+
+			rc = -EPERM;
+			if (handler->flags != XATTR_CIFS_ACL) {
+				/*
+				 * These names can set the owner and group.
+				 * Their SIDs aren't translated from the user
+				 * namespace of the caller, and unlike chown()
+				 * this doesn't clear setuid and setgid. The
+				 * SACL name is included, as some servers
+				 * apply all that is in the descriptor.
+				 */
+				if (!capable(CAP_CHOWN) ||
+				    !capable(CAP_FOWNER) ||
+				    !capable(CAP_FSETID))
+					goto out;
+			} else if (!inode_owner_or_capable(idmap, inode) ||
+				   (sgid && !in_group_or_capable(idmap, inode,
+								 vfsgid))) {
+				goto out;
+			}
+		}
+		if (size < sizeof(*pacl)) {
+			rc = -EINVAL;
+			goto out;
+		}
 		pacl = kmalloc(size, GFP_KERNEL);
 		if (!pacl) {
 			rc = -ENOMEM;
 		} else {
 			memcpy(pacl, value, size);
+			if (handler->flags == XATTR_CIFS_ACL) {
+				/*
+				 * Some servers set the owner and group from
+				 * the descriptor even if only the DACL is
+				 * requested.
+				 */
+				pacl->osidoffset = 0;
+				pacl->gsidoffset = 0;
+				pacl->sacloffset = 0;
+				pacl->type &= ~cpu_to_le16(ACL_CONTROL_SP);
+			}
 			if (pTcon->ses->server->ops->set_acl) {
 				int aclflags = 0;
 
