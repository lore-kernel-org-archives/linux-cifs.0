Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798147418;
	b=v/bEo1yPsXlSHAyVzjpdnu7yYnE3kBo8auCy0ho1LAuUo8WZY7NBWDLT3buLW1tCcW8k
	 hdXFHCBEw48N5iP4HLmweZYmt9aVIxfwI53GE7RCxvlis/GM1mn2nnh54byPW+juWo15C
	 RebnwZcEAgJGuhssNXr74cZ5PBcxWC/g6jXyM7TjRC56d7Zx8mElhFhGyZR1QkHBl/f67
	 esIiZ0ff4pn+0lraeOARcnhaOiEJPwe65Il+xhKdBXOBZg+eBcGB7hD5X/bUOFEx37GWK
	 J5OkV2sxpVFfwl5XUzKg5X7xVq5vaH9ophl9ZDPcMQ2d4ftnpSD8aBrmd5nvSAHoCJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798147418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AIwK3CUeSjuuoi/RT/UMnbhcclAYtYtgy7b4RU8R0BU=;
	b=NXBOlhwBXmdf4UvsyJj09Flm97sO+r3ygUyaBkW7hu2D8TlId3PMPdHixs6yOfJOzrlz
	 vSbnNhYK2/cDue0rtWGsxTlVHTskutWODnZj5s7sg/zgnM8BaDpmnXPjmpkbrzP8Ykn5w
	 Au/SJBOJ+5oMaVv7cHBhgdFug/oLx14Lp6B3zjmHaxSeF9fljnKtr+gQN5/bOco5AB63K
	 YcqPxiwpYXWn/2Psg5ClPc4sSnt5ulPxX2rTj6P07JGYC69rYUXGmViesHqp8HzyjRvQE
	 Qcwj9jTJrWjle7+JWZ1w38D6v6uCGh3qErKlVVfHzrL0cLzMtguVNdSYhqZg5ljm2QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HSGQLgz6;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 575F0606A33B
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 21:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 575F0606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HSGQLgz6
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso27377035e9.0
        for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 13:23:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798147417; x=1798752217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AIwK3CUeSjuuoi/RT/UMnbhcclAYtYtgy7b4RU8R0BU=;
        b=HSGQLgz6jZ0md3crbq0LC+AD8QFxLX7IRDW21l1Z6DITmEFFoap98VurQ+5Z9ui9gQ
         thDtjhCibEOoL39buL6Yd3KN0V21pR5jqr5OxYc5tLgot7bsjvLRMH8b9Tog5xvf3Fay
         HKaN81lYiXB4aSF+Rn8CDhWVgiBEjQVPmnz5EWzsTaWcXIUxU+L/jlKWmgJt7ZKNVuaa
         v7SQC1lkZQm6e8MRtlcfh0SN09/LfqZ6IT+J2W0C3ytaCyOXdn1JlE9zxTibe6+AppX2
         VXDYdgH/UtdwZ1F7+fUu4oNvdDwbb1PbbHcjHGRWOUM0c27RL0GxFLb6VkQ5OM6LlSRB
         PpuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798147417; x=1798752217;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AIwK3CUeSjuuoi/RT/UMnbhcclAYtYtgy7b4RU8R0BU=;
        b=HDmGthh3JnP5zG//NhUkXABc9OyplxW9qAGpqIoQSoWTS1IXu4kdCZaL4LkbHMTXuI
         bdWcfTV9pj+PHdZbSOgoa+B4E5EWV0bRGFsaOMCseKGDZsMKgvziWo6cEiAMuPBSfBWQ
         U44O1A/+A+d8WVnBfJmymrcF+iv8Avx5Dex5bIbc1wNXTUmlm7u9S4fkPpDar0PjABIr
         XKBCu+gMJ2bb6PLoNmyZivI3jaTMmwpWBKy7qMOpkat0zHN+IApu+LELTDqxEiBHlbGs
         wLEEbj3u1k2chWRl8GeMEjApDrVui4p2Y7a+1nbaKn6rOfHFX7Gveotyf1rK4t1+2O9O
         wTfQ==
X-Forwarded-Encrypted: i=1; AL+hErE3VudIYmaPN+8bHRCRi9GhVtJJRA9HEz1a8AnXIZSe1yjoq4KiV1tk6Hg58JbPPk2Alc4Nq99jnMyQ@vger.kernel.org
X-Gm-Message-State: AB4q+uHvKNvkKnhkyw+nhOvOCbVe4LCZKRkVvILz6jHT/6/4DXHp1as/
	RfKBK5I2WQ+P4EOj4qFw+X+qXczzkxcw0z3veGBS20AVXPIM9JQpzbOb/K7JYlsFLsQ=
X-Gm-Gg: AZFdTZfp4ITCW1yY4Eo6RuM3eINOYEm9WsLPg6VkhVIgm9jRbOtNuKtC40TnWXMocwJ
	greq28Dv82gLQYDzmTEnGrJ91A8v6X82Py3xxtdTs/n4wnGH9/db2Sgu/eC+LSaWMVGp0HK07w+
	5TxHMFn0vfUlHApG0aWdpP6YfvzNulbpCThjNu89Y0mNRVyHP+8O6nlLJs3rxHHiSD4Ql1w7irR
	5nYDbQmH5jgJUN/EXA5LVF1GHhBCWZT5BfuORF8QHveeu7l2i5+UhAtjKE8soQccPjz3YOCYSVK
	XjeC3yXaN0wRLp7QJJb1nJALmgq4XW3TaqgJX9kPDBt/jPN3VCTzJj6j0ZEuQEbARsJQlfhWhS/
	9smKiiKEXZeuqgCcZ0U7j/mAVxLE32HwQbiePqYgEXYY4aTVIx0siaqlhFpfy7WqFeE6wXOJLKF
	GotAZnt9Tdk/hQbVuoZmbMiKRDzEnEyEOAYaBeuUfm3wEAz4UmfHBlgQcfFeFdkpMyyRRLaLHCG
	mG+06iuzCiaflsKmfUaPUbU8D3Ir6o6lFw1sYVVPsBEc0Muv+ukcTSzJpuEuqv5glY3m1+42meU
	Y0Tw2Y5ZFogVGpGp/h6+pY1Xxmudk2XFqtj+zLQvjeD9eyu/Ni2462eYKQw88O+jNIBMbhMybCe
	BCuLMNjGoWhvh1QOTAGyuUuPxYZx9RgvKJdZjQZY7lfsnkFfR
X-Received: by 2002:a05:600c:4690:b0:4bd:bae4:b9cc with SMTP id 5b1f17b1804b1-4bdcf8ab6c0mr178822335e9.13.1798147416561;
        Thu, 24 Dec 2026 13:23:36 -0800 (PST)
Received: from localhost.localdomain ([2a02:587:9813:6900:7410:d523:29f4:53a5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm55197105e9.0.2026.12.24.13.23.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 13:23:35 -0800 (PST)
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ksmbd: do not grant access for a deny ACE
Date: Thu, 24 Dec 2026 23:23:32 +0200
Message-ID: <20261224212332.66960-1-mike.michalo@gmail.com>
X-Mailer: git-send-email 2.56.0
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

Never grant a bit because of a deny ACE. Take the bits it names away from
a later allow ACE for the same SID. Without an allow ACE, the owner, the
group and others keep their current bits except for the denied ones, and
a named user gets the bits of others except for the denied ones.

A deny ACE for Everyone still does not limit the owner, the group or a
named user with an allow ACE.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Cc: stable@vger.kernel.org
Signed-off-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
---
 fs/smb/server/smbacl.c | 141 ++++++++++++++++++++++++++++-------------
 1 file changed, 97 insertions(+), 44 deletions(-)

diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 25a7e3c5e66..1e7e850f119 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -140,7 +140,7 @@ static void smb_copy_sid(struct smb_sid *dst, const struct smb_sid *src)
  * bits to set can be: S_IRWXU, S_IRWXG or S_IRWXO ie 00700 or 00070 or 00007
  */
 static umode_t access_flags_to_mode(struct smb_fattr *fattr, __le32 ace_flags,
-				    int type)
+				    bool deny)
 {
 	__u32 flags = le32_to_cpu(ace_flags);
 	umode_t mode = 0;
@@ -155,15 +155,12 @@ static umode_t access_flags_to_mode(struct smb_fattr *fattr, __le32 ace_flags,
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
@@ -382,6 +379,70 @@ static bool smb_sid_equal(const struct smb_sid *a, const struct smb_sid *b)
 	return a->num_subauth == b->num_subauth && !compare_sids(a, b);
 }
 
+/*
+ * Apply an ACE to the permission bits of one class (0700, 0070 or 0007).
+ * The first allow ACE of a class sets its bits, except for those that an
+ * earlier deny ACE names. Without an allow ACE, the class keeps its current
+ * bits, except for the denied ones.
+ */
+static void set_class_mode(const struct smb_fattr *fattr, umode_t class,
+			   umode_t ace_mode, bool deny, umode_t *mode,
+			   umode_t *allowed, umode_t *denied)
+{
+	if (*allowed & class)
+		return;
+
+	if (deny) {
+		*denied |= ace_mode & class;
+		ace_mode = fattr->cf_mode;
+	} else {
+		*allowed |= class;
+	}
+	*mode = (*mode & ~class) | (ace_mode & class & ~*denied);
+}
+
+/*
+ * The same for a named user. perms.deny stays set until an allow ACE for the
+ * user is found. If there is none, set_denied_users() sets the bits.
+ */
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
+	} else if (!user->perms.deny) {
+		return;
+	}
+
+	if (deny) {
+		user->perms.deny |= perms;
+	} else {
+		user->perms.allow = (perms | 0004) & ~user->perms.deny;
+		user->perms.deny = 0;
+	}
+}
+
+/* A user with deny ACEs only has the bits of others, except the denied ones */
+static void set_denied_users(struct posix_acl_state *state, u32 other)
+{
+	struct posix_user_ace_state *user = state->users->aces;
+	int i;
+
+	for (i = 0; i < state->users->n; i++, user++) {
+		if (user->perms.deny)
+			user->perms.allow = other & ~user->perms.deny;
+	}
+}
+
 static int parse_dacl(const struct mnt_idmap *idmap,
 		      struct ksmbd_sd *sd,
 		      const struct smb_sid *pownersid,
@@ -392,9 +453,9 @@ static int parse_dacl(const struct mnt_idmap *idmap,
 	struct ksmbd_ace *ace;
 	struct posix_acl_entry *cf_pace, *cf_pdace;
 	struct posix_acl_state acl_state, default_acl_state;
-	umode_t mode = 0, acl_mode;
+	umode_t mode = 0, acl_mode, allowed = 0, denied = 0;
 	bool owner_found = false, group_found = false, others_found = false;
-	bool nfs_mode_found = false;
+	bool nfs_mode_found = false, deny;
 
 	num_aces = sd->num_aces;
 	if (num_aces <= 0)
@@ -428,6 +489,11 @@ static int parse_dacl(const struct mnt_idmap *idmap,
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
@@ -436,37 +502,18 @@ static int parse_dacl(const struct mnt_idmap *idmap,
 			fattr->cf_posix_mode = true;
 			nfs_mode_found = true;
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
+			set_class_mode(fattr, 0700, acl_mode, deny, &mode,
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
+			set_class_mode(fattr, 0070, acl_mode, deny, &mode,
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
+			set_class_mode(fattr, 0007, acl_mode, deny, &mode,
+				       &allowed, &denied);
 			others_found = true;
 		} else if (smb_sid_equal(ace->sid, &creator_owner)) {
 			continue;
@@ -477,8 +524,10 @@ static int parse_dacl(const struct mnt_idmap *idmap,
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
@@ -487,16 +536,16 @@ static int parse_dacl(const struct mnt_idmap *idmap,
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
+			set_user_perms(&default_acl_state, temp_fattr.cf_uid,
+				       acl_mode, deny);
+			/* A deny ACE for another user is not about the owner */
+			if (deny)
+				acl_mode = (fattr->cf_mode & 0700) >> 6;
+			acl_state.owner.allow = acl_mode | 0004;
+			default_acl_state.owner.allow = acl_mode | 0004;
 		}
 	}
 	if (fattr->cf_posix_mode) {
@@ -504,6 +553,10 @@ static int parse_dacl(const struct mnt_idmap *idmap,
 		goto out;
 	}
 
+	acl_mode = others_found ? mode : fattr->cf_mode;
+	set_denied_users(&acl_state, acl_mode & 0007);
+	set_denied_users(&default_acl_state, acl_mode & 0007);
+
 	if (owner_found) {
 		/* The owner must be set to at least read-only. */
 		acl_state.owner.allow = ((mode & 0700) >> 6) | 0004;

base-commit: a7d0bbf322f05eff5c875cec15387adad2821fcd
-- 
2.43.0

