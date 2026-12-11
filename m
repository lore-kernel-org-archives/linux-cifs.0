Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975499;
	b=PNnzCL0dJ5FCWpNodtbJCk9P1nnacs234pBdd4b2oLsWh/AL1ESH89MpYs6jyeEGf1vN
	 WJvk5C8cymjs7z8zFxx/yT1QSFJNSxnkE7IF+InlAuynO9tgiJSX/Fsl6lSAHBA4cE4LE
	 AsDnUZNvLdhDcg6tRYShQJicsduuwDIgv+zIoJ0rGJb45xgaLQ6k4LnBXafkNk4LxPKCI
	 nQznrCPaRimhtAFF69Uc51MpmJhM491Tdu7faUbCu/pfUiBcK5n9C4QaI/BNWo1o9eW0H
	 EVLvgC6Nb2OJwKrJHGhJWLwuuKMLZ6AfbaWR2MNWd/fHY8sr88eMahHRuPhdQJ4GK+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oECa48aKov2KludoIVrSJ18ehRhM0PB6lxZx6YFa7ic=;
	b=sxpTwviWTTk7Uz4Pctgdret6WmN5MUDLJ/zQkBFIvhr6ii7EG3hHFiIcDTGb6f4zu05e
	 XgI75oybVxx+enLZav6XDl/NtmO3fYhJtUOEpubmJKXpJrXd62aMvgdGp7J22T6lawX50
	 rRZ+JkD4rxeN038UooICvNkxmLG4JbyeTlL7qRtwNtbENd9Kvf7nhCydhdnZaTUe2S3LW
	 C8A2XOL3GDkPO1V7y529z9fniplTT77XR0MZrE0RS0GPXVktbKekNIPZ96SzfM4J1BkX+
	 4Iiq2vnk6g4NvPhkznDNHdgT4y2cdIWs21S8nIYkgtPV3NsIsSh+mjpsQis2EQ57EPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B+EvWv6U;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE4A606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 07:51:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BE4A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B+EvWv6U
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so1972235e9.1
        for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 23:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796975497; x=1797580297; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oECa48aKov2KludoIVrSJ18ehRhM0PB6lxZx6YFa7ic=;
        b=B+EvWv6Ujurk9J+D3BQfh4ZJz/FIkUlnl6XtgbH+92rq9Xcp3PTjeWey3aFtHjvP9x
         U3InqXbRAzDLySGSBps0wEau42HBwt6O6Ga2x9d5TOKJmxumbGKxYOMnzqImEuUKo55N
         tupsW46MXyKuVWb9D82nF9v9cVB24Ay03NJXtXudiF2hjcS/xVTini/nKvaJsiBlEucC
         kbrHCqL1h0+8eXljbCN1IdQmHjnAqcupP5rXritiy+dyM+JTB/T1dngGVhsJtVvVSHlW
         bYa/QlndOvbMqzfTOrk3b4swUcABXbLbMkkhoyWxq0KwsJhIYnybNXgVUnG7a45i5weK
         fCsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975497; x=1797580297;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oECa48aKov2KludoIVrSJ18ehRhM0PB6lxZx6YFa7ic=;
        b=YBFjB2WeVAzgKBy9PQyqdaaXIa0WsuH1ldl2ReQ2sKb4gMDApASsvgOqrviXbxSInn
         Hf4gY8/2J7McVsXk9Rad0TAdKLyWLy2EEjSmOmGI7uTjMSceCu36bjj6rceO+n5Qe6us
         dqQqJN0BjmHqrCvX7jNlty8yD1hn2g54wtsjAKm0jnet+bGBBbfuYLPWfiI5ksIYgR4A
         xJinhAKiGZ3+XVNuwChrFDdgJXghjGSle2jaoNvRbpnvQJFhy5fTkf/LphPXueDsNnlq
         RviB3RdFv6MzKRkjOApFN2j6+CPBwmILHVYv0v1U6VimgIlO6JTvQjMddLmgHlO1R4ql
         RcVg==
X-Forwarded-Encrypted: i=1; AL+hErFn6HGE7OOxaCagJ7oaZrriEEoY6/8lj2gKiqbkzgiQp2IOA5gUoDquc9MBSYTa/FFMzqIFnguOl8p8@vger.kernel.org
X-Gm-Message-State: APuU4Z++ywyon+vnzqktJYC52l9GKcH9OyH/dWpEwSNDrNCMQo/HfgKq
	1YMhZzQ4AKGlVWEJ1+YjxjZlEQ2iLHJv0yfiDb28zF2NV7ZxBL0mp1kG
X-Gm-Gg: AZFdTZf5C+yce+gvqnZY7F2NpnAIlJYopAJ8OG+BAo1hZCZFbrJ6NbPAwY+yAbqeA73
	RjW+lSoPSo2eOfUeQ39u5/ai3Rn9uyWPtBJzm9rowpBZL9Lon8fxMj11fEaeWHHjMFjGxyLWrJQ
	KR36SJ7PHrGu3BH7cXqibz0bo0n/Ki0sMZsOliJN7/Cqgf+ZyxTMx0EQpeZxeGPSkmDID21Wafe
	63ffrMDbnqh5Mona8SjM6lVnZacszXiM31WMEZ35Xwy2e7J4t0eqeiBeTUtfX9AIuSssrdqZUHG
	7dKHUsZqXLM6dYkcXtkm8WySe4KMifyTicLoHYr2cQ6+OZ2DsOacdgBdFUnbHyUpddyDrAK/Bx/
	SlgphuBNW1N+Pvk0YKAezE7uupRGiyAUUIy8EetMKXoxiv48f4YzVwwY8FZe6/CZJoY73N5vu0K
	gAf+37abHX4htdpafeVCYt/f7c0VWjbNW1ArKAnarO1S48fSELFkztRIgCl70IyVBiT0vBR3BIy
	YaXxVgpriJuJLZPp4Ngp4hbgm5zPBqKijZZT5AkZ+zVrzlCyLvjqQdGt/agxzON4fTSQ9YxXwtf
	PWm8GyyzymfrDCTP6fa05hy89fp/Dy/7/bExxnpSB5hWN3vRlLHobA==
X-Received: by 2002:a05:600c:c16e:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bc2c7a9cd1mr11315925e9.2.1796975496831;
        Thu, 10 Dec 2026 23:51:36 -0800 (PST)
Received: from DESKTOP-PFSHGSH ([223.25.121.43])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a774ab3sm29758095e9.4.2026.12.10.23.51.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:51:36 -0800 (PST)
From: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hasan Flayyih Abdullah <fleyah33x@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Ian Bridges <icb@fastmail.org>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v2 2/2] ksmbd: do not match Authenticated Users for guests asking for MAXIMUM_ALLOWED
Date: Fri, 11 Dec 2026 10:51:21 +0300
Message-ID: <20261211075125.151-2-fleyah33x@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261211075125.151-1-fleyah33x@gmail.com>
References: <20261211075125.151-1-fleyah33x@gmail.com>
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
Authenticated Users. That holds for explicit requests only. A guest that
puts MAXIMUM_ALLOWED in DesiredAccess still gets the rights of an
Authenticated Users ACE.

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

Fixes: cc2f133e80eb ("ksmbd: fix maximum allowed access checks")
Reviewed-by: Ian Bridges <icb@fastmail.org>
Signed-off-by: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
---
Changes in v2:
- Use authenticated directly and drop authusers (Ian).
- Depends on 1/2, which keeps group ACEs working for MAXIMUM_ALLOWED.
- Rebased on ksmbd-for-next.
- Kept Ian's Reviewed-by, since this change is the one he suggested;
  dropped his Tested-by because the series changed.

v1: https://lore.kernel.org/all/20261210184233.287-1-fleyah33x@gmail.com/

Found and written with an AI assistant (Claude, model claude-opus-5-5);
I reviewed and tested it. A reproducer was offered to the maintainer
separately.

Tested together with 1/2 on ksmbd-for-next 4f1fc2af62f5 with KASAN in
QEMU: a guest's MAXIMUM_ALLOWED open of a file granted only to
Authenticated Users is refused (it read the file before), the guest's
explicit read stays refused, and an authenticated user still reads the
file both ways. No KASAN reports.

 fs/smb/server/smbacl.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)
diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 53e9923..93fd4d5 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -1131,12 +1131,12 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 	bool is_owner, owner_rights = false;
 	bool maximal = *pdaccess & FILE_MAXIMAL_ACCESS_LE;
 	/*
-	 * MAXIMUM_ALLOWED requests that are not strict match every session
-	 * against Authenticated Users. Strict ones match SIDs as explicit
-	 * requests do.
+	 * MAXIMUM_ALLOWED requests that are not strict count every ACE that
+	 * applies to the caller. Strict ones match SIDs exactly, as explicit
+	 * requests do. Authenticated Users applies only to authenticated
+	 * sessions, also for MAXIMUM_ALLOWED.
 	 */
 	bool open_max = maximal && !strict;
-	bool authusers = authenticated || open_max;
 	vfsuid_t vfsuid;
 
 	ksmbd_debug(SMB, "check permission using windows acl\n");
@@ -1214,7 +1214,7 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 		    (compare_sids(&sid, ace->sid) &&
 		     compare_sids(&sid_unix_NFS_mode, ace->sid) &&
 		     compare_sids(&sid_everyone, ace->sid) &&
-		     (!authusers ||
+		     (!authenticated ||
 		      compare_sids(&sid_authusers, ace->sid)) &&
 		     compare_sids(&sid_owner_rights, ace->sid) &&
 		     !member))
@@ -1223,7 +1223,7 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 		if (!open_max && !member &&
 		    !smb_sid_equal(&sid, ace->sid) &&
 		    !smb_sid_equal(&sid_everyone, ace->sid) &&
-		    !(authusers && smb_sid_equal(&sid_authusers, ace->sid)) &&
+		    !(authenticated && smb_sid_equal(&sid_authusers, ace->sid)) &&
 		    !smb_sid_is_owner_rights(ace->sid))
 			continue;
 
@@ -1286,7 +1286,7 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 		    !(ace->flags & INHERIT_ONLY_ACE))
 			or_ace = true;
 		if (!compare_sids(&sid_everyone, ace->sid) ||
-		    (authusers &&
+		    (authenticated &&
 		     !compare_sids(&sid_authusers, ace->sid)))
 			others_ace = ace;
 		if (!compare_sids(&sid_authusers, ace->sid))
