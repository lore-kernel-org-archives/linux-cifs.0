Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798002790;
	b=NUh4dqPMqHJht4Jfyw++Lu/FKrI6ixNdN/DdLSbCcARXht4qINV4xCJdV+luW3g/nVGi
	 L15ISsS2354sqJARzp+6vIeq8ZxohIh0HHCoIAP87+KfewKgwsWGHtzwTIAnGrCTnAijQ
	 RvofecorckiOBcPQoLwMtL2CwT9Nl0vClr4XUxsJ5wYCbDubWfEJa9i2y7rkZVetBFVNB
	 Wswuk3RzOQYV+xdaTPE+mL2XMJLglb/WBkfS8BkW0AuXuNU8nN4E/8QPAgzgM54CG/FPJ
	 sjaLUUN/WaPt+FnqEDPfy0vhtEheDmP2PaYpVp2eqn3m6bIKJFmIWBUax0I20fTeYFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798002790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LsCZP9SGbhi34qKo1NrWu+RwDoAUHHp7AnOBrrtrO48=;
	b=p22ckq3s7JMk8XTZ/9b9TGF4B5IA/A/VvgY40aLSoQ/yw9mulsKc44wQByG6YN2qheUp
	 PqrMuqucUBTarznYlUEleExKszM588l13tqxmedNDhya+hwAxWUwq/ajE84Pmn0n2JLnT
	 Y3vzDo41blFFiotdZKmciPxcBog1ygQxPVeUV99tEnfTXVgBhnCykQPgtcmP0HKPvIxA0
	 NFCw2SYoK0WZvj3x8Bsi2mtynWYTEqO534fpw2MyCZP7CC5QRT5pA//Yq1QylXoLnRlH+
	 7vbDN5B76NljtDUys8JIq6iAR2aAdUHBeoMOFQj+GG9SBLdXmiJdTxp6ldDAbHtDiHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F790J7zK;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01460606A333
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 05:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01460606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F790J7zK
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4eff4679153so1060508f8f.2
        for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 21:13:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798002788; x=1798607588; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LsCZP9SGbhi34qKo1NrWu+RwDoAUHHp7AnOBrrtrO48=;
        b=F790J7zK9n6mj/Q0ukQKxgp79gg7i9W4y3tCXtcBNTF94iTKI1iyi2Bs2kpLPIW6mq
         PyLIlBp20hulqLka8JmJl5as/4ZeLJU6jFCaYY0bZMgLlg4EIt1qhI9tIfGNuiZMiR1x
         PGmLw7AcoyvJA8SE+yYlWinuq8rGCopng7CIYv2myDBxzCfX47r2M4Ucd0scAcaON7KX
         IPqhqzwFj8XDRlP1P2ynPF0vkhzfvrunfoolOhe5YIVZI7N3HqqMSN8zjafhM4Er35EL
         2lO+Rdt1UwGdG2uX2Fu99t8Al/gxVQt1NaDD+WEJEZzuL5QwhOZLi2t8qREOtZyNLCYg
         JoQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798002788; x=1798607588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LsCZP9SGbhi34qKo1NrWu+RwDoAUHHp7AnOBrrtrO48=;
        b=GDVp5Nh/csklL91anC0skPxt3cy75ELkkSz8K2h7AmtWPlXZfZnVHR4rD2eoSrkmYU
         M4ZRB5TqezMpXyie0z9heHCKQ3ZgVB9HBV6jjsCUtUevIDrinL3iDoaeXammng5O8VV1
         CbwcKmesufd5QU9SX3P2Kn3nKcHPdRG7SYDlHXBKWn2ekYFn1I78Ua70niI+Q/5FIxcE
         F3z4Ng5C+OUFhCATrELlvSFeYIQc8XvCL3JHGzetEHQQJFkKx8jUf1IzKKuht2NukzKW
         gWKkSjALzj6k/kbSXFs0/ozxs40X4QLP0lmXupnfklrvRLMLF5ZFEO0TBp1b0nAWDiun
         pD/g==
X-Forwarded-Encrypted: i=1; AL+hErH/deLcf1+skZmL2iKueB2hQF0Io0FHXqMqGln/gZ+QMA25sKI1XpuCX6QjjoRgCwmeTTLzXayZcw+t@vger.kernel.org
X-Gm-Message-State: AB4q+uFNwNyYwA/eTaiVZO8JSwbzZmBqDWRkwOkBXU0Br6frQ8ecqFv+
	Nf4vb0vGZgF2d1BaZ4Mt8hVlPQheUW5Lae90h8/fGVbwmaUyMA+2hWnda7nDH3MQ
X-Gm-Gg: AZFdTZcmIVMglLbQLV9tUKlt5VKOiPb68vEDbM9xM94TpMjogp+4VN2VjF0ZYn+mmsL
	ntsN8BzL8r9lG4uRyso1Y226YUT2Mwmmvx+AgodE+zRjM1hGLT3nSRQiDCEAkX8EWAaLMI1VsZK
	Q3rfJtu+Oaml3A3CMawGqOCM/JHSDCEZ+EmhKybTSGa1SMj4mxRXG089cR/7gu+u5+P078+Gna3
	UJ/YAQ1vymBHF72wuzz5SMwuhNRlv5i2Vl3T9qQCBbWrDfHdf4nciRGJD0AXrKgv/643cO+ofGz
	krO2hGpTvjUByxqB8f6mXodq2d7rolOFjwV5IgSkRlTxFyubu4bfFtfdQ8IIGpSwSlyFlGiNa5c
	5im/GlhrDYIf9+5j7lAxrf4jJTQVROejuLIzuUNznkS7rc4wnxTaBSAoqsr0Hqe+uAcLkf81D41
	8sUO1ZJhzzqjDXzUjq2yT4EpgqU+AGzBx1zIp9W90LybirVvF7YN+egIa5mTy2cwUwqIC2oqoRA
	CJs3c1BIwk2Wpwl5jYh+u8HSx7+ZfpBaxO9RgQXEZY00qM7gyIoUHBSxiVX8XkEJbloVJ2kGHNq
	SP1cwPIP5mmimSUyfY+DhpJQ4CvwOL8cqK29osWtUJWfTuLyfpjrasIJCkLTiaUF1kBB6UqvRA=
	=
X-Received: by 2002:a05:6000:454b:b0:4ef:fa19:13b6 with SMTP id ffacd0b85a97d-4f00dc01254mr6035121f8f.27.1798002788270;
        Tue, 22 Dec 2026 21:13:08 -0800 (PST)
Received: from DESKTOP-PFSHGSH ([5.175.156.110])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f135d086desm6618377f8f.32.2026.12.22.21.13.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:13:07 -0800 (PST)
From: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Ian Bridges <icb@fastmail.org>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v8 2/2] ksmbd: do not match Authenticated Users for guests asking for MAXIMUM_ALLOWED
Date: Wed, 23 Dec 2026 08:12:54 +0300
Message-ID: <20261223051254.1013-1-fleyah33x@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261222160137.540-1-fleyah33x@gmail.com>
References: <20261222160137.540-1-fleyah33x@gmail.com>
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
index 8a8dff2..865c441 100644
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
