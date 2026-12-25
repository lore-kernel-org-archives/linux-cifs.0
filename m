Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798203868;
	b=ODKMht7lRAVKLQK39TZu2nvzIwn4361THs5dz4Wp5NuZWjS+VcQrGCgo9NZcvQNgA/cn
	 YLiWuuvDlYhOphoi+feFrmtshLgPPNH7KAulCOz2sBKBZdZWdpBwuOHVchIzHMiEOC/8b
	 qzl1NimUk9MTei4pCWshBJIvOw5xIgDOyBk3yrMbyQukWJUydUjqCrOdm6w5TrotqoFnB
	 qw+jqjIN3ssp3oVckUd+hTBVcMgazp6OMdWwa+32mV796MpZCt/czo+2uySsVr5uqU8XK
	 /7R58La63sZhuzt4BK9PzZZiekCy9M9pzqIF5ixNyZIXblRenuTictSKEN1Pek5uqNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798203868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/ruPdlmYF9bHYAW7pLAMBQgM95tv7of2mmdpgbQ+rVs=;
	b=mGtYcyMbSMOcMRa2H58mqg4rD9YTDE8bZqRk+UPw4ry21bcq9sBkg8NYpniO09fK+KoB
	 835QdPVY6kuS6NNazefRPEUB0qduLTJFrFSVXQHEEWyuI6onw7xws0iSVd8bx8Pi8f1vF
	 8C4HqwHpORpojBG82zJT2fCJSuo1d5+LzpHw5MhDn7x6/4snA3/HS4C07UKT6tpkIeBMF
	 giQjD4bPBbYcMKUMtifl2yCflZ+yDhKPGVRvl3baaWhXAeiXnmK2hwscGeMC/z1kw3Y/a
	 TIRHcXgpdN8k3xLVjCjn6KBQIYiz3yVWxTVYEskrXrJekzO2h7q74jmK7269DmHPuvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Q/FC+y9T";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DEC4606A321
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 13:04:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DEC4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q/FC+y9T
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so25455235e9.2
        for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 05:04:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798203867; x=1798808667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ruPdlmYF9bHYAW7pLAMBQgM95tv7of2mmdpgbQ+rVs=;
        b=Q/FC+y9TBMmvDRHU3hy7xpIqnYtMCcSkRLTHbU9nW3jTInxaXXA0T4AWjYXRcvkESc
         v/uSYgQQn4jLTsSulDAyxz8FJjRfiWSkcouRRu5sSZFd11Ii4EIGoMevmYtpVwRwnVoB
         EgwCjzJK/dClqk/buKx61yCtTeMieJpw4NKUmLxplT9n8eoFLzG5NdMgFY8qZHijxs2/
         /4oMsIHTICOlUHvRbbjfAgWazIsSET60sb0nEIYrRU25X/ybxYy1EIjuMR0Npd6F4hdn
         tSnD8UIk5fYTM/Hohh8+OB/XCK7uiWPZkpIRpci0MZByaCKJrpD44ujuMdCFCMM/XF4L
         f6MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798203867; x=1798808667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ruPdlmYF9bHYAW7pLAMBQgM95tv7of2mmdpgbQ+rVs=;
        b=2pbeN6Vb+J7JrnRdzDdx4PomSyPF0MgmCtkhgWW06szgiT5huzSudnZKZ2OrkEJ5UT
         LAFhAxor+dPNuaAKR5nU+i1yRxPLmmEm+J0CMwh92f84nRfqygtuvQ3vdtiba211a1SH
         k3QDyWWiqSNX0q6nCaxJYKfdAL/bSHoTyl4UPwKRkZyqWV7PzfHpL49K3buFOCgNfVeA
         l8CWtoweYqPQ9Hoz8+dgRPXVOPLEuONdz6JJP5rz+R/C6wHfUP+i0EhU0QXS8tBlikee
         SAcmfT7dhGBrFOWnGc8DUT3YJDf/21NzUkGSTKsgVsM4morCuSJCz7d0Q2pWeu7T4axg
         tImA==
X-Forwarded-Encrypted: i=1; AL+hErGSWmI0D4lhCIPsl0uPWvVoNPW5IVziaNp4QcOovUGbwgzl/qUHjixF7mrk1xHwcz5/6T2fXtvWsZoH@vger.kernel.org
X-Gm-Message-State: AB4q+uH5NeudU4Ea6kAPxu9dz0SSvimnpTMYRHaMqpr+vqzJyg58WTiX
	n7I6YcM4LaSJg1VPmx0Wf3/s4O1aXBgLahUNwoPWSPPlwWBsoy405hCR
X-Gm-Gg: AZFdTZdLqsS+gp/QifxGtwuQzjDbwTV0YMSTewpjsc05pzlHo56nb0g5G+kShwSOTtz
	rklkYg6MKCQapgX9qPmsFLvbV477e2bpPjb2aTtSZ67c+b953YYC/3I3J6NLl8g5ZXdSgbUJvOr
	Xpn4kSr826+Judkn2Kqnl05joxb0HdyGiuFTnuuj33Z7RlUfsNKainzQC+XZAoy4vkcaEQS51PL
	HGzbn2Yi2Ufo/IGBHMeArVEROzli625PnGsFAbKjnc7AOPEzG2dY9oiSO/IQ1whq0IcQaMT19/0
	5M12jRy3DWsJvixTp85JfWtEGg0+zWHzDHnpPW5TBrEsPiLw6TDXAPVWsCgG9JtvRjYrV/K+wvE
	Zrnv92BPASHawuuiHMwsbnbmHuOUHYSDGjcyAz4l6xrPQUv6DmWD+XM127R6lAE5bgfh6YoLamt
	tRIpH+tzv8znVhqq56LMIekREOltVHG1eMdZpDi2021r92li+mxIhnAGiPkW0MwX/3XmmhvfiEk
	gZ2PTCrV4bg+drXcob4YwQAY4fPNwEYbTGVbUW65Cpvum6R3PSRnNN6qZWH6bMetfX0pEuYPNC0
	xNNYy5N00XS545qP55pTG/I1dIDBg/hA5KswFJ8MN27tI23VCqOTn1D13BLgoBJh8oFmriDl
X-Received: by 2002:a05:600c:64c8:b0:4bc:32b9:c413 with SMTP id 5b1f17b1804b1-4bdcf85bf2amr183871065e9.1.1798203866808;
        Fri, 25 Dec 2026 05:04:26 -0800 (PST)
Received: from DESKTOP-PFSHGSH ([5.175.156.76])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm453489545e9.9.2026.12.25.05.04.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 05:04:26 -0800 (PST)
From: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hasan Flayyih Abdullah <fleyah33x@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Ian Bridges <icb@fastmail.org>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v11 2/2] ksmbd: do not match Authenticated Users for guests asking for MAXIMUM_ALLOWED
Date: Fri, 25 Dec 2026 16:04:15 +0300
Message-ID: <20261225130417.165342-2-fleyah33x@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261225130417.165342-1-fleyah33x@gmail.com>
References: <20261225130417.165342-1-fleyah33x@gmail.com>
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
Changes in v11:
- Rebased on "ksmbd: match SIDs exactly in the DACL access check", which
  removed one of the three conditions that this patch changed and
  switched the other two to smb_sid_equal(). Adjusted the comment. The
  change is the same: authenticated instead of authusers.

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

v10: https://lore.kernel.org/all/20261223150423.1323-1-fleyah33x@gmail.com/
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

Based on ksmbd-for-next d22e11cbcd39.

Tested together with 1/2, with fs/smb from ksmbd-for-next d22e11cbcd39
on mainline 07aa4b02beee, with KASAN in QEMU: a guest's MAXIMUM_ALLOWED
open of a file granted only to Authenticated Users is refused (it read
the file before), the guest's explicit read stays refused, and the
owner and another authenticated user still read the file both ways.
No KASAN reports.
The ksmbd KUnit tests (ksmbd-smbacl, ksmbd_secdesc) pass on UML with
the series on d22e11cbcd39.
Not run: smbtorture, anonymous sessions.

 fs/smb/server/smbacl.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index eec7d9e..101c837 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -1167,12 +1167,11 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 	bool is_owner, owner_rights = false;
 	bool maximal = *pdaccess & FILE_MAXIMAL_ACCESS_LE;
 	/*
-	 * MAXIMUM_ALLOWED requests that are not strict match every session
-	 * against Authenticated Users. Strict ones match SIDs as explicit
-	 * requests do.
+	 * Strict MAXIMUM_ALLOWED requests match SIDs as explicit requests
+	 * do. Authenticated Users matches only authenticated sessions, also
+	 * for MAXIMUM_ALLOWED.
 	 */
 	bool open_max = maximal && !strict;
-	bool authusers = authenticated || open_max;
 	vfsuid_t vfsuid;
 
 	ksmbd_debug(SMB, "check permission using windows acl\n");
@@ -1258,7 +1257,7 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 		     (!open_max ||
 		      compare_sids(&sid_unix_NFS_mode, ace->sid)) &&
 		     !smb_sid_equal(&sid_everyone, ace->sid) &&
-		     (!authusers ||
+		     (!authenticated ||
 		      !smb_sid_equal(&sid_authusers, ace->sid)) &&
 		     !smb_sid_is_owner_rights(ace->sid) &&
 		     !member))
@@ -1339,7 +1338,7 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 		    !(ace->flags & INHERIT_ONLY_ACE))
 			or_ace = true;
 		if (smb_sid_equal(&sid_everyone, ace->sid) ||
-		    (authusers &&
+		    (authenticated &&
 		     smb_sid_equal(&sid_authusers, ace->sid)))
 			others_ace = ace;
 		if (smb_sid_equal(&sid_authusers, ace->sid))
