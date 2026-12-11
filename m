Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005752;
	b=slDPCEc681a9U5ylUyEdYCctkq91EVtLNuaQ5hKuM3X41e5YbtCUgRWC4yKnNeSNvZ+e
	 enJXOQ9Xph0F8wDl3RS99Rn0cIbnYZ/zAt9bDqa1PuHd8EMKMzb7yAJwhWLB8PWHvpeAM
	 ZwAcf5Tdstt9vtLzY/m3FU4rqkwuoW7yp/2Ed/17mFccU7d1Dz73keTwbGMOodXU8tznE
	 qIbTDcp1evAf64EZ/EjWZ+5HIU1NDatcdqsuBYnsbobnzipawoACblFEKd/NSicnZzKnx
	 zMd8/F8oiFw0+uk4+bn7x1EtK1iRowNXTieMaWpHGvgiCVi1qcJA90l9PMPfHsE1a/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jrq4fa3zo8dXanKCEZpEDoYV6WG9aP/AwRUuQNJN7qY=;
	b=Ofeo5eABabCl9cwKOuiCznZ6+8ylS5Zy2WKPDKiU2CYKVzdMphBm2x4MCAwOtay2G8Zq
	 fNJKZkAq8Upgz3uzZHB62Xi543BZJu19RjnXDCHVcy++BrppB7wFJk1on4gdJjU1US5rw
	 mjwBUd+At/HPSZSeCuPC5oGoc0jhkusuIaE/r32eT/hp34dvxhx9DPdTCzSA3J2o4JDAX
	 ZlY7Q6u1jOdEHw+RJWElhiUmh+9bOjm1jN1t4JsYykfEe8mItcrNxF6Ow0J4OXgFDhngx
	 XSFUVX8dzKT9z5AJ0vMlv+eM5MYZCRjYhtQhO/BA5lXrLq7JVNxxM8E3q504PkDq8UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I6E9U0N0;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC966606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 16:15:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC966606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I6E9U0N0
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so11012155e9.1
        for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 08:15:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005750; x=1797610550; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jrq4fa3zo8dXanKCEZpEDoYV6WG9aP/AwRUuQNJN7qY=;
        b=I6E9U0N0TvsHdNEomC1ewUj47oFOr6Kko8sxITlD2zdsSqdc3g9v/N+AO+ISKt4965
         4c7Q8J5B2rP+zbwAhiF2SLONXB8/5rZmpfwsft5Pdtzjz59v+wt/TMDvRUqFQsQcCLmx
         XE0dwR1Ye36Lts1+LXaJwhNO3pcbbL2g1HPHk6vaaSSyQeBU8P38+MdWHsyfCLLPUXNa
         qZjhe2IJqkQTrUMHminY85nLjOK9VnjDBaOYoMTjffRZY6Eww3EtDxZSZjkyoU5VK8O8
         hmC/xn5uT7QIpm4tQVbJbZ25pgsUkSkqB9RcJtyERVyzVCtj1f7292YxERNw9Z7vHO+I
         Az6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005750; x=1797610550;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jrq4fa3zo8dXanKCEZpEDoYV6WG9aP/AwRUuQNJN7qY=;
        b=EG1N2irbK2lAy/IiVjV9u9IINbztJCVPK6X/wu1XU0tg5FxFzwXTHum77ebd26fNf0
         xPEmUEM7/KVeQQ6acfA1yyii6mL9sIiPghQMzHcwLhuiSNVbXMBb8FjLjlfl6M7+qQ+7
         oINzlqObTzqbuyGbPJjOczjSlYnYCHEwl3EQEVCKFEVFglXc6of00txlrSH7e/TTbqnP
         8PKsSsX+yTekZYUvzOEQBRXeFBkw4GUQNdaw36J7dAMU+uhgQvHI2STRBWWW78daJmhZ
         +lzoWtMQwAZW+9pgis8jYQRTvd1hDyZNcrlMxSPjwka4ymmJoBVuAYSnJ83w5VnPs8ye
         yMxg==
X-Forwarded-Encrypted: i=1; AL+hErGPk/ddoI9+uwDJDT9rqMRZMIsH8LK+nTy7Az6zD+kNDQk3oF6UByVRbewsyteqvh52zHSgff4AQlL1@vger.kernel.org
X-Gm-Message-State: APuU4Z+P0yP6gYZii/aX59AHNoMtiLr0tF5EY10J9RvLPClMdxTCrO8p
	FP4S0eMdMNXFwVlGxWfNx2G0jmrJO3f/fGJo8rw3h28msSPcLxhoGrBV
X-Gm-Gg: AZFdTZfkvWspRQMS6XVdnE5F4YCwiEUR6lbNRZiiL4w2NvypirdJEBnwuCius45zchH
	5sGu4s5IRdRmPhoVEnu9dmTLE7PAf5ShHXevZ0mVBmMab1tLVRysvdtzOyK82Iyh37rSnrSmKcP
	ZG8/25NsOhgo/a0NfO0/8JLix+h7zyZJID6zMXHHGmjNe6DqsOGFMKa5KwIoEwHCKyIk8beAaBL
	oVoPFepfU/cDnqEmfpTRX7rz8bLc8V3NlxQ/tboqsCFcxAY2WqwQ5/tMupNX41mMaOBzkZHsmGa
	C3QQcbndz74Moj2m3pBz1uWscYvTCUW36cNX5qsVJqqc02th8xQxNnfAy6HKhlVRknjlovdabyd
	cj6DOZLlFeZw67mbYCBDnpK9yqc4zePcHDdkjs6D+R3+foaYcv/hHeO4tqTVamr3A7GDVlsrhzG
	+61YVXfOSgQYijhWiOunvRlKIgeaNssLKt7qXwhZ2iFTv9x7Fd4jfjNrZ0YtM7pPmGjADK0/jXp
	/UbGsg6qJteehRsmL9SuKJYnB3tgR3D6RYPQGvoEz4TZnFYY6+/gYuXtvSZzTUVJmD8HIAzY+9P
	J3JUqdOY5yuhP7whm7BCK8Rikh5Vm+mwXKuZKceA7IoiDdZ3bDYF
X-Received: by 2002:a05:600c:8710:b0:4bb:6b6b:fbaa with SMTP id 5b1f17b1804b1-4bc27a176f9mr60090775e9.16.1797005750336;
        Fri, 11 Dec 2026 08:15:50 -0800 (PST)
Received: from DESKTOP-PFSHGSH ([89.46.207.25])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4c5fa8sm54367325e9.13.2026.12.11.08.15.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:15:49 -0800 (PST)
From: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hasan Flayyih Abdullah <fleyah33x@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Ian Bridges <icb@fastmail.org>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v4 2/2] ksmbd: do not match Authenticated Users for guests asking for MAXIMUM_ALLOWED
Date: Fri, 11 Dec 2026 19:15:33 +0300
Message-ID: <20261211161535.1372-2-fleyah33x@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261211161535.1372-1-fleyah33x@gmail.com>
References: <20261211161535.1372-1-fleyah33x@gmail.com>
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
MAXIMUM_ALLOWED requests only. A guest that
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

Found, and the fix written, with an AI coding assistant (Claude); I
reviewed and tested it.

Fixes: cc2f133e80eb ("ksmbd: fix maximum allowed access checks")
Reviewed-by: Ian Bridges <icb@fastmail.org>
Signed-off-by: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
---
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

v3: https://lore.kernel.org/all/20261211120745.1171-1-fleyah33x@gmail.com/
v2: https://lore.kernel.org/all/20261211075125.151-1-fleyah33x@gmail.com/
v1: https://lore.kernel.org/all/20261210184233.287-1-fleyah33x@gmail.com/

The AI assistant was Claude (model claude-opus-5-5). A reproducer
was offered to the maintainer separately.

Tested together with 1/2, with fs/smb from ksmbd-for-next 4f1fc2af62f5
on mainline 07aa4b02beee, with KASAN in QEMU: a guest's MAXIMUM_ALLOWED
open of a file granted only to Authenticated Users is refused (it read
the file before), the guest's explicit read stays refused, and an
authenticated user still reads the file both ways. No KASAN reports.
Not run: smbtorture, anonymous sessions, the smbacl KUnit tests.

 fs/smb/server/smbacl.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)
diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 0b6471f..1a5b283 100644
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
@@ -1218,7 +1217,7 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 		    (compare_sids(&sid, ace->sid) &&
 		     compare_sids(&sid_unix_NFS_mode, ace->sid) &&
 		     compare_sids(&sid_everyone, ace->sid) &&
-		     (!authusers ||
+		     (!authenticated ||
 		      compare_sids(&sid_authusers, ace->sid)) &&
 		     compare_sids(&sid_owner_rights, ace->sid) &&
 		     !member))
@@ -1227,7 +1226,7 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 		if (!open_max && !member &&
 		    !smb_sid_equal(&sid, ace->sid) &&
 		    !smb_sid_equal(&sid_everyone, ace->sid) &&
-		    !(authusers && smb_sid_equal(&sid_authusers, ace->sid)) &&
+		    !(authenticated && smb_sid_equal(&sid_authusers, ace->sid)) &&
 		    !smb_sid_is_owner_rights(ace->sid))
 			continue;
 
@@ -1300,7 +1299,7 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 		    !(ace->flags & INHERIT_ONLY_ACE))
 			or_ace = true;
 		if (!compare_sids(&sid_everyone, ace->sid) ||
-		    (authusers &&
+		    (authenticated &&
 		     !compare_sids(&sid_authusers, ace->sid)))
 			others_ace = ace;
 		if (!compare_sids(&sid_authusers, ace->sid))
