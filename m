Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798369672;
	b=AkQEzQcAPey5awlPKWXpJHIVlyAsy0NCeCUnUdC4IBHHraWIKvqCiOKy9rV1yCthCF8R
	 DFQsR14tKMezToE/Coj4w8A2YNQJt9gpq+T56Pe92Mui5+gsdsp+p8jyqSQ50mZDDjScE
	 h+x6xxVKQw2Ck1ewB5o8QUvh7IRCO0o4B3J3GeucWzKT76l1oxE3rnLIRg9UoyHwcE6j1
	 LiGOzKg1R5Mno7TaUfvB5m1eIVcxpdcCFxU3hLHfNDujDbCu/OcMHSAgrdTw/7cmQTu7K
	 lmULfjzwNBPSIdnrFCZl3AyR6sQjUqHAEPiy3xpnuup+2O44mb0mU08VkkyxmQp6tXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798369672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t1eiTOSwLFFT7rbIwD1GrMHJep9q4Wg2nnjkplZSzn4=;
	b=OJ9dt96LdO/+1ODWyKRDtjol4Den9K18Uw72sh33XOju4Dzvz7jvcc77wfiQusV1DMQ2
	 QRRAut6tGKZhq03lBTzHmrZuXu0KNflFoc+8zrGZCNctTSZY+fOtP1L617d83T43u2VuZ
	 QY73ouxeiijrPkZeRhQQAuyWBk8GibHCqd3TarHCTciRA7AjkpW8vrl6WQlBfYYNBhTln
	 6PxeTGrkIDd75gGD7v3DqqPta/Gj+cmmmhJR3D79be2rh2hLBsARBbNOpyb39Sw3PJrye
	 2RxbBMGBTujFfvvUSVfJO3Iw9Z8mF23sPNTkyJslPjx8DMNOecdufbgZqwUDrpuE8xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dXZIHsLU;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A602606A31F
	for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 11:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A602606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dXZIHsLU
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so38374435e9.2
        for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 03:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798369670; x=1798974470; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t1eiTOSwLFFT7rbIwD1GrMHJep9q4Wg2nnjkplZSzn4=;
        b=dXZIHsLUY8hH2YKUE5dY+VOAf/2BT6XHbmQT+OlV8goXzrMxkjrafrHcYkbPwKkHfY
         Ly05ElU3MsnTGLijq+QqiXgVybJhylpfvpVFk9cFGhsPKBTK/ujOFgSun8ka7gcaji5q
         t0Xr///XyWdSNNkt+iGEiWvNN+cQ7eZ0YfpPltPsQgyhXR7OYEGNpH/0pYdyT6ERmMaz
         k0fG9ONd6Qr0WwbW5W9SPjRogivw487+0HrQhqXEhXT7t8jq9cPoMTF8NdGx2M5mi9Ju
         +0CsuF2nL68AvMV9JOsZDt1U08+gOUCqNsScFZHhxwhqp2xANCPgdmM2pfA5LX9dJuWw
         l4BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798369670; x=1798974470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t1eiTOSwLFFT7rbIwD1GrMHJep9q4Wg2nnjkplZSzn4=;
        b=B4tXsCiKA97zyMvVYUmopZcQokWN5a5tj9FHR9p79fU83QffRAM7QCXDVFhbrS+k5q
         lH2op2HYWEkMsR0QCevjGXNk/DCyK5GmZ0RDV63VI21uKbUrPKe7c1iYdUka78hbISQr
         Nfd8xnKuXhoxciLBOzDtwb8wV0VpOxKtpP7HzV1KMF0+odLnT5gKvoz3LFBXt4D4uv+R
         nZ/GRp98yii6DPWnA7GL/ePM8XrzQ7NtxdUkPVRqaJfs8qtOQN159Z7clNrD7zr4N7/A
         OW4jW+s+4dLOgjP06rlehmcOzJ0s3mPRByKZcs56R1L79gvnARmN+DqHtg+sNZh9U+6q
         yKyg==
X-Forwarded-Encrypted: i=1; AL+hErHKf8YYoV776xuJcFJGSBJGvOH+l+dxUqYX4SmhipxIS2TGUOkRA9XmAWvNv0pebmkV1evbREpDldka@vger.kernel.org
X-Gm-Message-State: AB4q+uE2i+8LnMyF9pQBypYT9ev5/YPq798fDDd2vdG6qnmbbWXSBbQv
	meN+EwadqKnATle3uWD3XSCEGAFc/pJkQzHm/KCW55M5aHHle3kel2y6
X-Gm-Gg: AZFdTZefGEcn3CskQqWo7FdoJOUqsAh2nc8Ffuq6sFEroX5d5zdxnADr7UYE4l4GXYq
	2B9lxvB0QEy/uPeW02JtXui/W/sCvv65nFHxo90A75bTatPxZMle5Cez8jlE1lJXpNEOn4VgCIM
	zc5Pq/4ZBGj5lQY7/HUXDyV4C95ryG0f5HoPWswxH/40NXe0Mba8ijsYx6YNfBCWv+FHjA7svk6
	IwK7EXd2jbAYZgjQ7tzN1N8KFcHbLttIq6wACAtsFEiHNlX1U/gALmnxUZe/6TSyZ1F+cCkllVN
	9Yi00b17RthF3vVGc+5x87sPf7DoVYuZOiGfFSp5u68buovUEYWlwJ9sTgIOvcQjLSDusPyx1i6
	/XqJm1O0/6Wb3tWfQbz09+ArZWIZtKlXcqpGXwKODyz0gvSOwcon/1zyuvu2N7bH4ue0mkfz461
	8R1lQuHsmvvih1GYrMMRHbNTvjeeXAU1Lp7/tvDMcCmGelo11yZVSoDuEcLhFWUTvZ4D2SHtJQE
	kpR1RXQazO8BzNLk6c0snQEzHXuXEbBoXtKPDNDhfABciw2VzedhsaVH90i4fs3UYRkN/0miSn/
	CaOdKSTUQqCpE7G7ZxWCXLQSmjD0Zn+U90DqlVgu7Yi1IpFmDjXYfBWPGOmHhNcCuOYByf387sO
	I2l7cEvT6FPJv2tioe9gyEM7F5CbAvMlxDhEl7Abb34I=
X-Received: by 2002:a05:600c:1d20:b0:4bd:c375:cc13 with SMTP id 5b1f17b1804b1-4bdcf8b8af8mr263179365e9.27.1798369669603;
        Sun, 27 Dec 2026 03:07:49 -0800 (PST)
Received: from localhost.localdomain ([2a02:587:9814:0:e5cc:6901:e77a:a1a7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm616993865e9.14.2026.12.27.03.07.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 03:07:49 -0800 (PST)
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v5 2/2] ksmbd: do not grant access for a deny ACE
Date: Sun, 27 Dec 2026 13:07:42 +0200
Message-ID: <20261227110742.78810-2-mike.michalo@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261227110742.78810-1-mike.michalo@gmail.com>
References: <20261227110742.78810-1-mike.michalo@gmail.com>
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

When a DACL is set, parse_dacl() maps its ACEs to mode bits and to POSIX
ACL entries. For a deny ACE, it takes the bits that the ACE does not name
and stores them as granted.

So "deny Everyone: Delete", which names no mode bit, gives others rwx. A
0600 file becomes 0607. On a share without "vfs objects = acl_xattr",
where only the mode and the POSIX ACL are checked, any user of the share
who is not in the file's group can then read and write it. Likewise,
denying Everyone the right to write lets others read, and a deny ACE for
a named user becomes an entry that always includes read. A callback deny
ACE, which smb_check_perm_dacl() treats as a denial, is mapped like an
allow ACE.

Do not store the bits that a deny ACE does not name. Take the bits it
names away from a later allow ACE for the same SID. In the POSIX ACL and
in the bits for others, a SID with only deny ACEs keeps its current bits
except for the denied ones, and a named user gets the bits of others
except for the denied ones.

An allow ACE for the owner or a named user always adds read. Do not add it
if a deny ACE names it, whether that is before or after the allow ACE.

If no ACE gives the owner any bits, use the current ones. Otherwise the
default ACL of a directory can have "user::---", and the owner cannot open
new files in it.

If the file has a POSIX ACL, the group bits of i_mode are the ACL mask, so
take the current bits of the group from the ACL. Do this after the group
SID is known, as they depend on the group that the file is going to have.

A deny ACE for Everyone still does not limit the owner, the group or a
named user with an allow ACE. As before, the owner bits of i_mode and the
ACL mask do not follow the DACL.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Cc: stable@vger.kernel.org
Signed-off-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
---
v5:
- If a deny ACE follows an allow ACE for the same SID, do not add read when
  the deny ACE names it. From the Sashiko review of v4.
- Do not create a default ACL with "user::---".
- Take the current bits of the group after the group SID is known.
- Commit message: the owner bits of i_mode do not change.

v4:
- Only rebased on the new 1/2.

v3:
- Do not give the owner read if a deny ACE names it, or if the owner has
  only deny ACEs. From the Sashiko review of v2.

v2:
- Use the group's own ACL entry, not the ACL mask, as its current bits.
- Default ACL: a user with only deny ACEs gets no more than others.
- A deny ACE for another user never adds read for the owner.
- Look up named users once per ACE instead of twice.
- Rebase on the current ksmbd-for-next.
 fs/smb/server/smbacl.c | 179 +++++++++++++++++++++++++++++------------
 fs/smb/server/smbacl.h |   6 +-
 2 files changed, 131 insertions(+), 54 deletions(-)

diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 78ccfc48e62..b67cfb0d4ea 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -141,7 +141,7 @@ static void smb_copy_sid(struct smb_sid *dst, const struct smb_sid *src)
  * bits to set can be: S_IRWXU, S_IRWXG or S_IRWXO ie 00700 or 00070 or 00007
  */
 static umode_t access_flags_to_mode(struct smb_fattr *fattr, __le32 ace_flags,
-				    int type)
+				    bool deny)
 {
 	__u32 flags = le32_to_cpu(ace_flags);
 	umode_t mode = 0;
@@ -156,15 +156,12 @@ static umode_t access_flags_to_mode(struct smb_fattr *fattr, __le32 ace_flags,
 		mode = 0444;
 	if ((flags & GENERIC_WRITE) || (flags & FILE_WRITE_RIGHTS)) {
 		mode |= 0222;
-		if (S_ISDIR(fattr->cf_mode))
+		if (S_ISDIR(fattr->cf_mode) && !deny)
 			mode |= 0111;
 	}
 	if ((flags & GENERIC_EXECUTE) || (flags & FILE_EXEC_RIGHTS))
 		mode |= 0111;
 
-	if (type == ACCESS_DENIED_ACE_TYPE || type == ACCESS_DENIED_OBJECT_ACE_TYPE)
-		mode = ~mode;
-
 	ksmbd_debug(SMB, "access flags 0x%x mode now %04o\n", flags, mode);
 
 	return mode;
@@ -383,6 +380,73 @@ static bool smb_sid_equal(const struct smb_sid *a, const struct smb_sid *b)
 	return a->num_subauth == b->num_subauth && !compare_sids(a, b);
 }
 
+/*
+ * Apply an ACE to the permission bits of one class (0700, 0070 or 0007).
+ * The first allow ACE of a class sets its bits, except for those that an
+ * earlier deny ACE names. Without an allow ACE, the class keeps its current
+ * bits, except for the denied ones.
+ */
+static void set_class_mode(umode_t cur_mode, umode_t class, umode_t ace_mode,
+			   bool deny, umode_t *mode, umode_t *allowed,
+			   umode_t *denied)
+{
+	if (deny)
+		*denied |= ace_mode & class;
+	if (*allowed & class)
+		return;
+
+	if (deny)
+		ace_mode = cur_mode;
+	else
+		*allowed |= class;
+	*mode = (*mode & ~class) | (ace_mode & class & ~*denied);
+}
+
+/* Set in perms.allow of a named user once an allow ACE for it is found */
+#define USER_HAS_ALLOW_ACE	0010
+
+/* The same for a named user. set_user_modes() sets the final bits. */
+static void set_user_perms(struct posix_acl_state *state, kuid_t uid,
+			   u32 perms, bool deny)
+{
+	struct posix_user_ace_state *user = state->users->aces;
+	int i;
+
+	for (i = 0; i < state->users->n; i++, user++) {
+		if (uid_eq(user->uid, uid))
+			break;
+	}
+
+	if (i == state->users->n) {
+		user->uid = uid;
+		state->users->n++;
+	}
+
+	if (deny)
+		user->perms.deny |= perms;
+	else if (!(user->perms.allow & USER_HAS_ALLOW_ACE))
+		user->perms.allow = USER_HAS_ALLOW_ACE |
+				    (perms & ~user->perms.deny);
+}
+
+/*
+ * A user with an allow ACE gets at least read, unless a deny ACE names it. A
+ * user with only deny ACEs has the bits of others, except the denied ones.
+ */
+static void set_user_modes(struct posix_acl_state *state, u32 other)
+{
+	struct posix_user_ace_state *user = state->users->aces;
+	int i;
+
+	for (i = 0; i < state->users->n; i++, user++) {
+		if (user->perms.allow & USER_HAS_ALLOW_ACE)
+			user->perms.allow = (user->perms.allow & 0007) |
+					    (0004 & ~user->perms.deny);
+		else
+			user->perms.allow = other & ~user->perms.deny;
+	}
+}
+
 static int parse_dacl(const struct mnt_idmap *idmap,
 		      struct ksmbd_sd *sd,
 		      const struct smb_sid *pownersid,
@@ -394,9 +458,10 @@ static int parse_dacl(const struct mnt_idmap *idmap,
 	struct ksmbd_ace *ace;
 	struct posix_acl_entry *cf_pace, *cf_pdace;
 	struct posix_acl_state acl_state, default_acl_state;
-	umode_t mode = 0, acl_mode;
+	umode_t mode = 0, acl_mode, allowed = 0, denied = 0;
 	bool owner_found = false, group_found = false, others_found = false;
-	bool nfs_mode_found = false;
+	bool nfs_mode_found = false, deny;
+	umode_t cur_mode = (fattr->cf_mode & ~0070) | fattr->cf_group_mode;
 
 	num_aces = sd->num_aces;
 	if (num_aces <= 0)
@@ -430,6 +495,11 @@ static int parse_dacl(const struct mnt_idmap *idmap,
 		if (nfs_mode_found)
 			continue;
 
+		deny = ace->type == ACCESS_DENIED_ACE_TYPE ||
+		       ace->type == ACCESS_DENIED_CALLBACK_ACE_TYPE;
+		acl_mode = access_flags_to_mode(fattr, cpu_to_le32(ace->mask),
+						deny);
+
 		if (ace->type == ACCESS_ALLOWED &&
 		    ace->sid->num_subauth == 3 &&
 		    !(compare_sids(ace->sid, &sid_unix_NFS_mode))) {
@@ -440,37 +510,18 @@ static int parse_dacl(const struct mnt_idmap *idmap,
 			}
 			fattr->cf_posix_mode = true;
 		} else if (pownersid && smb_sid_equal(ace->sid, pownersid)) {
-			acl_mode = access_flags_to_mode(fattr,
-							cpu_to_le32(ace->mask),
-							ace->type);
-			acl_mode &= 0700;
-
-			if (!owner_found) {
-				mode &= ~(0700);
-				mode |= acl_mode;
-			}
+			set_class_mode(cur_mode, 0700, acl_mode, deny, &mode,
+				       &allowed, &denied);
 			owner_found = true;
 		} else if ((pgrpsid && smb_sid_equal(ace->sid, pgrpsid)) ||
 			   ace->sid->sub_auth[ace->sid->num_subauth - 1] ==
 			    DOMAIN_USER_RID_LE) {
-			acl_mode = access_flags_to_mode(fattr,
-							cpu_to_le32(ace->mask),
-							ace->type);
-			acl_mode &= 0070;
-			if (!group_found) {
-				mode &= ~(0070);
-				mode |= acl_mode;
-			}
+			set_class_mode(cur_mode, 0070, acl_mode, deny, &mode,
+				       &allowed, &denied);
 			group_found = true;
 		} else if (smb_sid_equal(ace->sid, &sid_everyone)) {
-			acl_mode = access_flags_to_mode(fattr,
-							cpu_to_le32(ace->mask),
-							ace->type);
-			acl_mode &= 0007;
-			if (!others_found) {
-				mode &= ~(0007);
-				mode |= acl_mode;
-			}
+			set_class_mode(cur_mode, 0007, acl_mode, deny, &mode,
+				       &allowed, &denied);
 			others_found = true;
 		} else if (smb_sid_equal(ace->sid, &creator_owner)) {
 			continue;
@@ -481,8 +532,10 @@ static int parse_dacl(const struct mnt_idmap *idmap,
 		} else {
 			struct smb_fattr temp_fattr;
 
-			acl_mode = access_flags_to_mode(fattr, cpu_to_le32(ace->mask),
-							ace->type);
+			/* E.g. a right to delete, which no mode bit stands for */
+			if (deny && !acl_mode)
+				continue;
+
 			temp_fattr.cf_uid = INVALID_UID;
 			ret = sid_to_id(idmap, ace->sid, SIDOWNER, &temp_fattr);
 			if (ret || uid_eq(temp_fattr.cf_uid, INVALID_UID)) {
@@ -491,16 +544,12 @@ static int parse_dacl(const struct mnt_idmap *idmap,
 				continue;
 			}
 
-			acl_state.owner.allow = ((acl_mode & 0700) >> 6) | 0004;
-			acl_state.users->aces[acl_state.users->n].uid =
-				temp_fattr.cf_uid;
-			acl_state.users->aces[acl_state.users->n++].perms.allow =
-				((acl_mode & 0700) >> 6) | 0004;
-			default_acl_state.owner.allow = ((acl_mode & 0700) >> 6) | 0004;
-			default_acl_state.users->aces[default_acl_state.users->n].uid =
-				temp_fattr.cf_uid;
-			default_acl_state.users->aces[default_acl_state.users->n++].perms.allow =
-				((acl_mode & 0700) >> 6) | 0004;
+			acl_mode &= 0007;
+			set_user_perms(&acl_state, temp_fattr.cf_uid, acl_mode,
+				       deny);
+			/* A deny ACE for another user is not about the owner */
+			if (!deny)
+				acl_state.owner.allow = acl_mode | 0004;
 		}
 	}
 	/*
@@ -539,17 +588,34 @@ static int parse_dacl(const struct mnt_idmap *idmap,
 		goto out;
 	}
 
+	/* The owner keeps the current bits if no ACE gives any */
+	if (!acl_state.owner.allow)
+		acl_state.owner.allow = (cur_mode & 0700) >> 6;
+
+	default_acl_state.owner = acl_state.owner;
+	memcpy(default_acl_state.users, acl_state.users,
+	       struct_size(acl_state.users, aces, acl_state.users->n));
+
+	/* Without an ACE for Everyone, the default ACL gives others nothing */
+	acl_mode = others_found ? mode : cur_mode;
+	set_user_modes(&acl_state, acl_mode & 0007);
+	set_user_modes(&default_acl_state, mode & 0007);
+
 	if (owner_found) {
-		/* The owner must be set to at least read-only. */
-		acl_state.owner.allow = ((mode & 0700) >> 6) | 0004;
+		acl_mode = (mode & 0700) >> 6;
+		/* An allow ACE gives at least read, unless a deny ACE names it */
+		if (allowed & 0700)
+			acl_mode |= 0004 & ~(denied >> 6);
+
+		acl_state.owner.allow = acl_mode;
 		acl_state.users->aces[acl_state.users->n].uid = fattr->cf_uid;
 		acl_state.users->aces[acl_state.users->n++].perms.allow =
-			((mode & 0700) >> 6) | 0004;
-		default_acl_state.owner.allow = ((mode & 0700) >> 6) | 0004;
+			acl_mode;
+		default_acl_state.owner.allow = acl_mode;
 		default_acl_state.users->aces[default_acl_state.users->n].uid =
 			fattr->cf_uid;
 		default_acl_state.users->aces[default_acl_state.users->n++].perms.allow =
-			((mode & 0700) >> 6) | 0004;
+			acl_mode;
 	}
 
 	if (group_found) {
@@ -842,10 +908,12 @@ static int get_group_mode(const struct mnt_idmap *idmap,
 }
 
 /* Convert CIFS ACL to POSIX form */
-int parse_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd *pntsd,
-		   int acl_len, struct smb_fattr *fattr, struct ksmbd_sd **psd,
+int parse_sec_desc(const struct mnt_idmap *idmap, const struct path *path,
+		   struct smb_ntsd *pntsd, int acl_len,
+		   struct smb_fattr *fattr, struct ksmbd_sd **psd,
 		   bool strip_nfs_mode)
 {
+	struct inode *inode = d_inode(path->dentry);
 	int rc = 0;
 	const struct smb_sid *owner_sid_ptr = NULL, *group_sid_ptr = NULL;
 	struct ksmbd_sd *sd __free(kvfree) = NULL;
@@ -902,6 +970,13 @@ int parse_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd *pntsd,
 	if (pntsd_type & DACL_PROTECTED)
 		sd->control |= DACL_PROTECTED;
 
+	/* This depends on the group SID above */
+	inode_lock_shared(inode);
+	rc = get_group_mode(idmap, path, fattr->cf_gid, &fattr->cf_group_mode);
+	inode_unlock_shared(inode);
+	if (rc)
+		return rc;
+
 	rc = parse_dacl(idmap, sd, owner_sid_ptr, group_sid_ptr, fattr,
 			strip_nfs_mode);
 	if (rc)
@@ -1618,7 +1693,7 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 	fattr.cf_gid = INVALID_GID;
 	fattr.cf_mode = inode->i_mode;
 
-	rc = parse_sec_desc(idmap, pntsd, ntsd_len, &fattr, &sd,
+	rc = parse_sec_desc(idmap, path, pntsd, ntsd_len, &fattr, &sd,
 			    type_check && !posix_open);
 	if (rc)
 		goto out;
diff --git a/fs/smb/server/smbacl.h b/fs/smb/server/smbacl.h
index 5bf93216110..e240905efff 100644
--- a/fs/smb/server/smbacl.h
+++ b/fs/smb/server/smbacl.h
@@ -44,6 +44,7 @@ struct smb_fattr {
 	kuid_t	cf_uid;
 	kgid_t	cf_gid;
 	umode_t	cf_mode;
+	umode_t	cf_group_mode;	/* group bits without the POSIX ACL mask */
 	bool	cf_posix_mode;
 	__le32 daccess;
 	struct posix_acl *cf_acls;
@@ -83,8 +84,9 @@ struct posix_acl_state {
 	struct posix_ace_state_array *groups;
 };
 
-int parse_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd *pntsd,
-		   int acl_len, struct smb_fattr *fattr, struct ksmbd_sd **psd,
+int parse_sec_desc(const struct mnt_idmap *idmap, const struct path *path,
+		   struct smb_ntsd *pntsd, int acl_len,
+		   struct smb_fattr *fattr, struct ksmbd_sd **psd,
 		   bool strip_nfs_mode);
 int build_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd **pntsd,
 		   const struct ksmbd_sd *ppntsd, int addition_info,
