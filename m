Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941094;
	b=1tRo/kIKR00rSRmlPlX5LGnQg4iVlr2WDJXaVJHO37q8LhT/gwO6n4778GPDF54r/ztl
	 V7nDxIfCzMsQIaeeUwIq59/JiQc2PFFwQt1lkXJIk+A2vL/yE1tc+5+KrSWS+TfLGZwhJ
	 Ykidtz1lSlfeh1H2ZCx6lvAASC+esj1gjhze4/ORfOEugFguMymDM7A86lJ9U0HbZKgxO
	 8ErA4kMy0qK7Y/Osn3Gb8F4Nh6K7aBFa1sYPOL5iPkYKNCx0dqSyTXE8GuDl0Uz0eJjWd
	 +QXdXZxRiVcs28i9mHMvZx6oj4/OR7Dsgqylbcm28ArEzsg2fPCOvHTSi0xRQ/F3/ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NdwiyNswsz1UJ5KKn3gIlHn+LJ0tM15zLwQup54IO9o=;
	b=CJ3Su3l8hTOTs3lR5dxISoESNGeeyW/HXnywZO0vfkzEOJp30ttclm4kawZjMNdsG3v8
	 pR4SQetyHXc2D8JUI7gmk4Pu5uY+a/UhHYwgCIEFSx2FJMTLgwdDYFFfP9xhIQYVRLuyy
	 jLlRBR7zCY7FdWiMquYFZ3LcegEtGf9s0bBBHRxK1xy0wY4vo/NVPZOR5A5+NBVcqM/ny
	 Vv91IE8rMIkupwWFdRR27327ZEEzAkhTwUAePnUuY/sBk77ezI3TViET1OubihSyKkYrJ
	 okwNgEAm6RiwG5tULm1NfysO4Dmj1xmkrBZsStIKtJxRIfwKogZ3JNuv1eKLOBOOvYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q+7AhvLs;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71CDA606A31A
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 12:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71CDA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q+7AhvLs
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efce28383aso440262f8f.1
        for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 04:04:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797941093; x=1798545893; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NdwiyNswsz1UJ5KKn3gIlHn+LJ0tM15zLwQup54IO9o=;
        b=Q+7AhvLs6Yp0qnD91ODg5rP3y+dR87WJ35nJzQou7sQEVJ8Ycbaz8OYiClw3O6BdK/
         yc3Vo6qGA4SBaeycD2cWmKsOmAldJtH6ySkCx7gXrIo2Q7FpWT4l6alJnoRxAaOeIetM
         nUq36eujQoVhQFHAKhXiChErxEi0ydCXxZDKz/JTSnNoMYlYf8vEluCSLXrz6LKtWG8k
         KMR5xlyJhhplxwthxMdVB50mk72d+dIsDzq84GlCaVzY83nWCxyvTeUeX+S/4wrc2Gzy
         sWKODR+aE5e0kEo7Bc796JWYgn3WdsMSa0P8HyPL6ZOeDj9HPdemwsLbHrzNWH24JE8u
         ByPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941093; x=1798545893;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NdwiyNswsz1UJ5KKn3gIlHn+LJ0tM15zLwQup54IO9o=;
        b=nGf8qsVf7eAwWrmMhsb/choQ8va1cl3crFNSEVrDoB38qaEf+do52TR/f05o8l8KK4
         tLPIzKGQsnNmKUtLLewspL13WziFSMpI1DZkiF2T9LJW77fxwozWQKW6Ksy6bbnFP6Et
         cC6gBp49ipr3ctLS68hYa/D450m9ugaCGG/7eyJJGr0D+SIEvJJC9eg+uJYdB8+Jb1GV
         Hsj0JYls1APy+2OLkZCJEeKrMZgDYR9qfZDUXxxuyu/WF2IXkLwZHxZD3CI5YXZppvh5
         cKY1Qj3xfp/WTtUwLqRAMHiPxwQmKNf4RzthCfmSJG6YaO4XdRJeqxu2psSXuG9B/lpY
         HIhw==
X-Forwarded-Encrypted: i=1; AL+hErEW2yUWTRs6UPK2MrKhvjFmynvNYoU7Ky1dkBXKqN3WW27W6pGEVvTW+1vunM8NoQuByY14S+qbNtcb@vger.kernel.org
X-Gm-Message-State: AB4q+uEwQ2ZC2wFb8tjACfpFExEtDnyfd0cl8Rw7QWfMLG1OxbGHXbgO
	OflB0lKGC2pAUyQ7s55gz0VcPfCb0JdgHiM4OryoVip+IcQjzqiXVxY4
X-Gm-Gg: AZFdTZcnmxf+OojWRv/iACWCWTFzwQt2IqmwT41HItTBGVB2ATrQdMzUc7T0cJ+1AWt
	bGcEcvmV1nGf85GHCQ1S77Lc4CQgTlW64DJ9Q7XvnOO0PJkyqwNIl2QvxSpQntbLVM5NBCMswI6
	H3w/cTyDDBIhUWOkp8A9nHIjG3ezaMYE7VvBcPsYZ7ixR6tlUUkXc7e8JUN0Qwgyu78sA1VSIpw
	sPQ2P5A44rWJMaTZf4qwmLzawOZTekrxyWyASTX0kAvwdQR0NnY0VApSOLNJMZe8EiHo0LkllWk
	MOF/0YgwO4w3rk7SY5gOWDFPvJ+F5qiRCgnEwKebbA15FhPcAcwszEL5FuwXStwmRWjiREBSSVW
	INBuqMm+5qVhJM6zJO0Sgp1fxrG6Gp1e9rRj7Ez+PEzFfZuwVFzFoQn84mBpNdMWK7RocnFuqWb
	yiFYax0k/6gbkLPi90Vs2USzMTul9OJpzJDM8yi1lsJUERTTS2B4X772QynydNnDAQxL92c3IXb
	7so9X26p4kZZt1o/fm4V20aCa3jWcOpNFXNZtDtayEcIeelc4OxRQjv7nRvqtgpFrp/3HgvG1EX
	B7BbKQxDGpn1SbzJ8rzfAm/vtFkK32S7Ct23GeSUqZ6/p6/1S8kII+VbpOa5Pf9JAELceMIAz1O
	e1NxVSi7swdPaPslk3F0=
X-Received: by 2002:a05:6000:2dc7:b0:4a7:35af:c83c with SMTP id ffacd0b85a97d-4f00dc04f6fmr3490411f8f.43.1797941092566;
        Tue, 22 Dec 2026 04:04:52 -0800 (PST)
Received: from DESKTOP-PFSHGSH ([5.175.156.110])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm7559221f8f.54.2026.12.22.04.04.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:04:52 -0800 (PST)
From: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hasan Flayyih Abdullah <fleyah33x@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Ian Bridges <icb@fastmail.org>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v6 2/2] ksmbd: do not match Authenticated Users for guests asking for MAXIMUM_ALLOWED
Date: Tue, 22 Dec 2026 15:04:38 +0300
Message-ID: <20261222120441.229-2-fleyah33x@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261222120441.229-1-fleyah33x@gmail.com>
References: <20261222120441.229-1-fleyah33x@gmail.com>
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
index 2de44a5..fdbc96d 100644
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
 
@@ -1306,7 +1305,7 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 		    !(ace->flags & INHERIT_ONLY_ACE))
 			or_ace = true;
 		if (!compare_sids(&sid_everyone, ace->sid) ||
-		    (authusers &&
+		    (authenticated &&
 		     !compare_sids(&sid_authusers, ace->sid)))
 			others_ace = ace;
 		if (!compare_sids(&sid_authusers, ace->sid))
