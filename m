Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798038273;
	b=ynw0vXhmORfw5XXU/H2kTF90LH7VMUBZZJ6eZERle9wVxaeF9Bn46MeiYxa5/zIh+FlA
	 QPZ5M6XbpqB2ZzXIOhp8Wu4pqpKVu3rMOdD55Wmb7zkN7Xgn++3fwGWqY/J2+JHah1EC2
	 Gayn7D0NAKG92ydk1URJsmhuaUV026oC8LCgjpBh3nuy+eev30GZVGB9k1Yl1mIfLLDct
	 c53J9AN7mwdTj3qSa9nFRtbJVxMk6FU26UijbJ7onIbB1TtYJ544tSIgXlTiz+RzU5Iad
	 siMXY9cKmGIPvBsfmq73SuQos4lVw3JaRQv5p3bdfouYMxKQqm7dI2VQoDrQEhWLemQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZgmWsjPB5Z+wDZbXYLgIXOXmgGs8HBl0F6wXYhdo5yg=;
	b=usfnuWlQC9YxWQX0/4noahQESeBIwULhlu9VVPCzbeQA9rzIphh6UOuMNOsYDtSmj83M
	 W5aiYXD8S64i57W8IXhvyTgkyOE25B6lngt/DnKtN0yLNsDi9BHMHKfb10w+bcmQuQg3K
	 xpZQKySw5JnZRVR2DQG9HzQ3Zt65yV1/FS/yBQAO9ckeOrS9WQo0WWH1LMC0t5AHf25zW
	 gFn3rEHUAn6kiFV/AgqKjGQhx7q3ylMb5pa4bHYrhj0E+0FJW6Q0wZ6d1GzQxhqvAz7rr
	 9UhU2B+5YuSB9r9scf1VlMAxfk5g2pJocEUlH/ZW70daZNb+z/JfdHo7IVEiMWtgU/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nef6FLQn;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5470606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 15:04:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5470606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nef6FLQn
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efa69d4cc1so1348066f8f.0
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 07:04:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798038271; x=1798643071; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZgmWsjPB5Z+wDZbXYLgIXOXmgGs8HBl0F6wXYhdo5yg=;
        b=Nef6FLQnyEGTh/32jJ8ij8tBesS6IJrUVMaLoRRnmq5mtvOHN/m41ycsT8894W58X7
         oQKvOBRUBovFy/NRPVCn2c2VJh3mrLsPxODHwEOG1plULKVQhZ/Wq3UDpmPgq/0yF1xm
         e1xJ7TMTlKj5yVvj2ZjXUOpwM1u7uNWCYI+H0Gw2yyzs0lGnmt0iChHBHZWOZ5gSMMMk
         1qIwQcKbT24i87vCNobC2jHaNWAOgfrdSG0B2PopLcxhdC7nHId0Sd5NivUv+cNyPC7S
         AHbuFwyvOjf8rEe1VRNFLHrYpsiMRVIqpu/u870ClnMd55yf4hJ8juAYnGKCcHOWZgMr
         n6iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798038271; x=1798643071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZgmWsjPB5Z+wDZbXYLgIXOXmgGs8HBl0F6wXYhdo5yg=;
        b=OhPnxzu4ev/EYYU8jU7zWHADWR1dIRlr+ZN2bXNHOSqRJUjEKHNfXrvvwdDABYD0Eo
         GEIYYViB7IZrgYJfduR2NfpcVC7H0LCsaYErT75GB4HC+3Bc8ZlWcsRoYwtIR1JXXUsu
         Wxrv59fG3yqSh1AHnBh3nq5pSupnrSX0zEnaiZPwQpSHjq8Wf0hznewzrNMX6jxbUevt
         9sABzk7yLd3TE9Tncma6Y2vMh/NqeEnTjR3oKF35Y/GCnYV/m2FT+8DnA//ksyBpgAL7
         6r6v9uzarnxTnhGCgaYwdOpWTPqgYQMuoJDmomjokymn0bcQS97cXtP59LKCl56xDkCK
         8QUw==
X-Forwarded-Encrypted: i=1; AL+hErEgF4L4Cs3yazwD+7+okZahk1m5M8xLorVi+SoFFrWpR13PunO4zWui3cvrayCaHvITywwuM+d2+KPH@vger.kernel.org
X-Gm-Message-State: AB4q+uERV+mYSasEvPMMrYsQqwO3ZfzLvooa/ri1p4SFs8tYKn+vOSC0
	KyytRxvac1VHw60NL9CN4y24Q9YxVE/oexRTaX0DLPddVHdDMYdtSsfzVUeyYBG+
X-Gm-Gg: AZFdTZeADnGg/qDMDeKSylh+f2UUrnB9vtvMPHNij3dJsdsy+3JIY3G0wOAAfk3iGTd
	5uHUqQZHkfp3BItyf/hXr46zwzjFRSEI/CyZ9gAfnXz95Uj24uXl3Vm5+ZSEjEIJ0Fuzkwu0+kT
	mfGbmXRZKTYY4CtNOAvuV5ELRLd6TSbEb1p4Mw9BPp3SeH5ft61a0daUhZwSVShQCWaZDxmyfN/
	s5kM4RdMRkUgphM2WPZMI8C+I/OqTKrnf6se7zVW5/sEgwgyDvAQqwlq7QNuwR+NafjiViz3KlS
	pucE9k9C+gFbeT/Ife0uHt9cVdg3r2hzooOdwo7zEWY+r5BKl5n5FcE/yhKXoPfv6SK0X/usvtj
	xGRccqCFzDmUCTVoZNVOxpKZE5l6hujDJElLxFPfRa8hao3i3j36lmGNphLgp1j0wpWrJCqAnc+
	2yvcnrs9aZDqVkEkukR0tSKqkFTKg0AXu8nH2yXl/nk4EpCgv1E911oFkcL1K0KK0fzDNDMUvh8
	XcnzcchSDjVWJ5OqsY6/XswpdUU61tcBkfy3cbXFtQHkY3zw4fLdAvEsPX2TtRg7CZUTnwMi8fS
	NqGmMyZwSAKuzKkKgicp6A1zH39cIASnFTWvC0yCeCLPJ7uyPBCcfVt4vaLIdZA+0qVdy8NSZzc
	Fw1YJyKHmE39dG2Jy0Ys=
X-Received: by 2002:a05:6000:2b85:b0:4e8:8dcf:f279 with SMTP id ffacd0b85a97d-4eff7c2258dmr8083657f8f.22.1798038271220;
        Wed, 23 Dec 2026 07:04:31 -0800 (PST)
Received: from DESKTOP-PFSHGSH ([5.175.156.110])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm32396042f8f.9.2026.12.23.07.04.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:04:30 -0800 (PST)
From: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hasan Flayyih Abdullah <fleyah33x@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Ian Bridges <icb@fastmail.org>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v10 2/2] ksmbd: do not match Authenticated Users for guests asking for MAXIMUM_ALLOWED
Date: Wed, 23 Dec 2026 18:04:21 +0300
Message-ID: <20261223150423.1323-2-fleyah33x@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261223150423.1323-1-fleyah33x@gmail.com>
References: <20261223150423.1323-1-fleyah33x@gmail.com>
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

smb_check_perm_dacl() matches the Authenticated Users SID for every
session when an open asks for MAXIMUM_ALLOWED:

	bool authusers = authenticated || open_max;

Commit 20bed0d6ff62 ("ksmbd: evaluate the DACL in order for explicit
access requests") stopped guest and anonymous sessions from matching
Authenticated Users, because guests could read files granted only to
Authenticated Users. That holds for explicit requests and strict
MAXIMUM_ALLOWED requests only. A guest that puts MAXIMUM_ALLOWED in
DesiredAccess still gets the rights of an Authenticated Users ACE.

With a share that has "guest ok = yes" and "map to guest = bad user",
and a file whose DACL is owner full access plus S-1-5-11
FILE_GENERIC_READ, set by the owner over SMB:

  guest, DesiredAccess FILE_READ_DATA -> STATUS_ACCESS_DENIED
  guest, DesiredAccess MAXIMUM_ALLOWED -> open succeeds, READ returns
                                          the file content
  guest, MAXIMUM_ALLOWED on a file with
  only the owner ACE -> STATUS_ACCESS_DENIED

Match Authenticated Users only for authenticated sessions, whatever the
request, and use authenticated directly. The previous patch keeps a
guest whose access comes from a group ACE able to open such a file with
MAXIMUM_ALLOWED.

Found, and the fix written, with an AI coding assistant (Claude); I
reviewed and tested it.

Fixes: cc2f133e80eb ("ksmbd: fix maximum allowed access checks")
Reviewed-by: Ian Bridges <icb@fastmail.org>
Signed-off-by: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
---
Changes in v10:
- None to this patch; rebased on the new 1/2.

Changes in v9:
- None to this patch; rebased on the new 1/2.

Changes in v8:
- None to this patch; rebased on the new 1/2.

Changes in v7:
- None to this patch; rebased on the new 1/2.

Changes in v6:
- None to this patch; rebased on the new 1/2.

Changes in v5:
- None to this patch. Sashiko's comment on it is about the POSIX ACL
  fallback, which 1/2 changes; see there. 1/2 also keeps this patch
  from failing a guest's open on the MxAc query.

Changes in v4:
- None to this patch; rebased on the new 1/2.

Changes in v3:
- Reword the comment so it does not claim more than the code does.
- Rebased on the new 1/2.

Changes in v2:
- Use authenticated directly and drop authusers (Ian).
- Depends on 1/2, which keeps group ACEs working for MAXIMUM_ALLOWED.
- Rebased on ksmbd-for-next.
- Kept Ian's Reviewed-by, since this change is the one he suggested;
  dropped his Tested-by because the series changed.

v9: https://lore.kernel.org/all/20261223083954.990-1-fleyah33x@gmail.com/
v8: https://lore.kernel.org/all/20261222160137.540-1-fleyah33x@gmail.com/
v7: https://lore.kernel.org/all/20261222131647.1441-1-fleyah33x@gmail.com/
v6: https://lore.kernel.org/all/20261222120441.229-1-fleyah33x@gmail.com/
v5: https://lore.kernel.org/all/20261222111538.730-1-fleyah33x@gmail.com/
v4: https://lore.kernel.org/all/20261211161535.1372-1-fleyah33x@gmail.com/
v3: https://lore.kernel.org/all/20261211120745.1171-1-fleyah33x@gmail.com/
v2: https://lore.kernel.org/all/20261211075125.151-1-fleyah33x@gmail.com/
v1: https://lore.kernel.org/all/20261210184233.287-1-fleyah33x@gmail.com/

The AI assistant was Claude (models claude-opus-5-5, and
claude-opus-5-6 for the last tests). A reproducer was offered to the
maintainer separately.

Based on ksmbd-for-next 14be9d75aaad. smbacl.c has not changed there
since 4f1fc2af62f5, and the smb2pdu.c changes in between are outside
smb2_open(). The tests below were run with the patched smbacl.c and
smb2pdu.c of 14be9d75aaad inside 4f1fc2af62f5. I did not build the rest
of 14be9d75aaad.

Tested together with 1/2, with fs/smb from ksmbd-for-next 4f1fc2af62f5
on mainline 07aa4b02beee, with KASAN in QEMU: a guest's MAXIMUM_ALLOWED
open of a file granted only to Authenticated Users is refused (it read
the file before), the guest's explicit read stays refused, and the
owner and another authenticated user still read the file both ways.
No KASAN reports.
The ksmbd KUnit tests (ksmbd-smbacl, ksmbd_secdesc) pass on UML with
the series on 4f1fc2af62f5.
Not run: smbtorture, anonymous sessions.

 fs/smb/server/smbacl.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 99458e6..a63a075 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -1131,12 +1131,11 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 	bool is_owner, owner_rights = false;
 	bool maximal = *pdaccess & FILE_MAXIMAL_ACCESS_LE;
 	/*
-	 * MAXIMUM_ALLOWED requests that are not strict match every session
-	 * against Authenticated Users. Strict ones match SIDs as explicit
-	 * requests do.
+	 * Strict MAXIMUM_ALLOWED requests match SIDs exactly, as explicit
+	 * requests do. Authenticated Users matches only authenticated
+	 * sessions, also for MAXIMUM_ALLOWED.
 	 */
 	bool open_max = maximal && !strict;
-	bool authusers = authenticated || open_max;
 	vfsuid_t vfsuid;
 
 	ksmbd_debug(SMB, "check permission using windows acl\n");
@@ -1220,7 +1219,7 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 		    (compare_sids(&sid, ace->sid) &&
 		     compare_sids(&sid_unix_NFS_mode, ace->sid) &&
 		     compare_sids(&sid_everyone, ace->sid) &&
-		     (!authusers ||
+		     (!authenticated ||
 		      compare_sids(&sid_authusers, ace->sid)) &&
 		     compare_sids(&sid_owner_rights, ace->sid) &&
 		     !member))
@@ -1229,7 +1228,7 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 		if (!open_max && !member &&
 		    !smb_sid_equal(&sid, ace->sid) &&
 		    !smb_sid_equal(&sid_everyone, ace->sid) &&
-		    !(authusers && smb_sid_equal(&sid_authusers, ace->sid)) &&
+		    !(authenticated && smb_sid_equal(&sid_authusers, ace->sid)) &&
 		    !smb_sid_is_owner_rights(ace->sid))
 			continue;
 
@@ -1308,7 +1307,7 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 		    !(ace->flags & INHERIT_ONLY_ACE))
 			or_ace = true;
 		if (!compare_sids(&sid_everyone, ace->sid) ||
-		    (authusers &&
+		    (authenticated &&
 		     !compare_sids(&sid_authusers, ace->sid)))
 			others_ace = ace;
 		if (!compare_sids(&sid_authusers, ace->sid))
