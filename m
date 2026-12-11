Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990881;
	b=FH/hPdR3p80O5UKEAfLSGECHHDGzMeDDj3t1p3aLuLT5Hk72uUG1qbZQRiEGS29Hbem4
	 Hz/fH2n8Bllhxt27xfgsWgdAlSBx5T+o7ODeLsvwz2QrYPsJLUi5M7ptt9rlvmIC+gHXL
	 WyaGrboe4o1HG+toRLPUh4o3ZFxUzDKcALmNL3VVjsATMK5Z6Et/HhZ0WYcRGoP0Xqgo8
	 ZrrCcaTaSQhhe2Vgnjf1WxU51AI174iPKqHxrj7hU6BxEjfL9qZ84Qw4XPQmwpqyIqFBS
	 NK5JFhd7GSHKhNMNGbty4iuZo/r5+P9Yy6N5LI9JC87TxiI4CrUDGolYRsNOZCg+sgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Las3A1o5Si5/7lgU850phbbraGGnpeHS2Zp2KIxYpAc=;
	b=cXAqciLZXlFycmAHnLM4ooItV+zZ9FAQTUixywK0hClrLMDfKm+e6E3Fca0R8OhYquTB
	 kvJRliMOQsCVoXGFpqkSNGP5yCsGvbUvFKHSLS/GnmJr0Ps9tpk9Tn85FErQn/+m1m6z5
	 abzD9FwTx/Wsag5AN9IatA6+OdjSkWEuVMWbH09eerUhGEgSpp62kT4+8cUlESbdEhKlM
	 B5D4azi86HUaLSXwhzsB2dyukpEYKIYDR1f7Pq61lsGo1wzCzY5ypVa4rcLM/kHmoabum
	 /EPsF+C8479QW9vE4w9K0n8mnNRsdQgwQEffOwRJZovB8iNDAg44VRSd6XlnJ62D3uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1fpnEF4;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D87F606A325
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 12:08:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D87F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1fpnEF4
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-491846221ffso463435f8f.3
        for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 04:08:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796990879; x=1797595679; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Las3A1o5Si5/7lgU850phbbraGGnpeHS2Zp2KIxYpAc=;
        b=T1fpnEF4g/ftDptbw6Fm6H4bUUnua8TgeXnNgnhNSBP1PUpCSb58bNKlsfJ271BGHK
         NiUYMXPXK4Y127Phpmacmd2eojgsJ8Dzr1mjsBnsbaFoqCh8QYaAYMAfZOUJvFWuyoYT
         UNhprgs4ZfJxA2yG40dZ7n/6lxsDfjDtvaHG0jGwvnsJqlnm4xyteRlGLq7fv5gVcjA1
         lG1BNWpfIm7lm9FnO6JGQer2Qvq8X/zxk652T9KOdpPXasKWKAoHxVYkxo1azoIDsHcl
         wh3k0Yt06B5kLfjbLHgwE0GUjmMjODWTUf/dpDPbNwvuA6zgq4FWJbIleQVuW0JSr9kz
         ylOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990879; x=1797595679;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Las3A1o5Si5/7lgU850phbbraGGnpeHS2Zp2KIxYpAc=;
        b=sVoAOUohUKpJDrvoa3HcCZAxyecgPH4qItXJg9qA3vGNOJitIWrUfPBuk2IQHL4nZA
         d3kF2eQhffZs/cV3atRV25cZBbnRg7KOv10P53zKfIIL3ST7a68hbw+6w9qIw6p7DxbX
         bTuzT/9s4xWC5yzpxK1ECRIhCsalCPA3bSTPQcAMGTvbNj0IKXAoLVLdhcmvMFL/yBAT
         sTJnrfFtcbdyftwZQAkydL68CbUKqL99nMda90MggR2c9ExBasY/RigMfhEkhBskgCZh
         3Kye6SMjFWVE/SUyKrWoOVGZ2CK/koRH02wlWfnkxenF0jkRywSe9T+4Lr+X1cOo7HIh
         Gr1w==
X-Forwarded-Encrypted: i=1; AL+hErFYp85BsFjHL9nEUPkz9cv0Vcml6psn2SGUv5wOdRGMjBLvQ+CJQRaFOLCSoorqvKXxDOQdPKf4vanh@vger.kernel.org
X-Gm-Message-State: AB4q+uGxCd8PazEu64KKoCyB3HpZsotms9la7z9X16vjnwVhb7z+yPpN
	Fki6t+L9L+6jeGTc1naU9EyY6Py6wZdErh7dJHyccM154u/5UKM3y844
X-Gm-Gg: AZFdTZf2Rz9yNeFV04MwYQ6fqjk0Qm2xwJ8TblIXYby2ROirbN2k0s3wA/DDIA5VidA
	yUsfF01+qSXk7U/BO1THaRmgB1O/HKjaR+Kz2z4z9cFWaCs0cSLWIXX3g8nshBKcI1NlfnsAU3B
	St8AtZIzGYqVNCfjJilBy/JTGoV+Rm6syuFZPPCmosiW9CptqkgWvALTAUx+y4h1xr5Bn8sew5Y
	+MqorJc0e5VCQVirL6lhQNeRLGo8jv/lJyL/LK0lnv7PXfTJRPHIxRAPgMn9zuiyFzzRoq/oY+b
	1wZ2aJIfVe7EUS7JNHMpiupJ5C94BU0cUSI0OTdr8jsFX3E6fwTGWsvsuwircAsT0tD82veAnJL
	+LUvYz0gf0iQHnJnLzZfWtVpReSEQUBuENJqH/AOK07JIyhIhaDIl/7te/jZVPXR62VDZAB3pZr
	KYSSZdPbVGy2HbhHoRaY66XU3+kM2k6GNa3nJ1HE27IVmbNfDAness8XfRR2Qs4aQrhkIZDbBZf
	TzUfYyq7rLoDcqsXdzcTvHY4hvmAHEmFwqRMB4A9tz5AKcMcmUsc8ix9zeCRI8G5YzPdPFQnu0v
	FjM3CL+WryxmSDFPySMbgqOJosmHXs92aTtvORycbG9gQgjYkyjcmuOjfJl6h5H4nQJ8HuKD0g=
	=
X-Received: by 2002:a5d:5d0d:0:b0:4a9:df02:6040 with SMTP id ffacd0b85a97d-4e33a14c8aemr4001846f8f.3.1796990878339;
        Fri, 11 Dec 2026 04:07:58 -0800 (PST)
Received: from DESKTOP-PFSHGSH ([89.46.207.25])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290bd2esm5578366f8f.47.2026.12.11.04.07.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:07:57 -0800 (PST)
From: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hasan Flayyih Abdullah <fleyah33x@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Ian Bridges <icb@fastmail.org>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v3 2/2] ksmbd: do not match Authenticated Users for guests asking for MAXIMUM_ALLOWED
Date: Fri, 11 Dec 2026 15:07:44 +0300
Message-ID: <20261211120745.1171-2-fleyah33x@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261211120745.1171-1-fleyah33x@gmail.com>
References: <20261211120745.1171-1-fleyah33x@gmail.com>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

smb_check_perm_dacl() matches the Authenticated Users SID for every=0D
session when an open asks for MAXIMUM_ALLOWED:=0D
=0D
	bool authusers =3D authenticated || open_max;=0D
=0D
Commit 20bed0d6ff62 ("ksmbd: evaluate the DACL in order for explicit=0D
access requests") stopped guest and anonymous sessions from matching=0D
Authenticated Users, because guests could read files granted only to=0D
Authenticated Users. That holds for explicit requests and strict=0D
MAXIMUM_ALLOWED requests only. A guest that=0D
puts MAXIMUM_ALLOWED in DesiredAccess still gets the rights of an=0D
Authenticated Users ACE.=0D
=0D
With a share that has "guest ok =3D yes" and "map to guest =3D bad user",=0D
and a file whose DACL is owner full access plus S-1-5-11=0D
FILE_GENERIC_READ, set by the owner over SMB:=0D
=0D
  guest, DesiredAccess FILE_READ_DATA -> STATUS_ACCESS_DENIED=0D
  guest, DesiredAccess MAXIMUM_ALLOWED -> open succeeds, READ returns=0D
                                          the file content=0D
  guest, MAXIMUM_ALLOWED on a file with=0D
  only the owner ACE -> STATUS_ACCESS_DENIED=0D
=0D
Match Authenticated Users only for authenticated sessions, whatever the=0D
request, and use authenticated directly. The previous patch keeps a=0D
guest whose access comes from a group ACE able to open such a file with=0D
MAXIMUM_ALLOWED.=0D
=0D
Found, and the fix written, with an AI coding assistant (Claude); I=0D
reviewed and tested it.=0D
=0D
Fixes: cc2f133e80eb ("ksmbd: fix maximum allowed access checks")=0D
Reviewed-by: Ian Bridges <icb@fastmail.org>=0D
Signed-off-by: Hasan Flayyih Abdullah <fleyah33x@gmail.com>=0D
---
Changes in v3:=0D
- Reword the comment so it does not claim more than the code does.=0D
- Rebased on the new 1/2.=0D
=0D
Changes in v2:=0D
- Use authenticated directly and drop authusers (Ian).=0D
- Depends on 1/2, which keeps group ACEs working for MAXIMUM_ALLOWED.=0D
- Rebased on ksmbd-for-next.=0D
- Kept Ian's Reviewed-by, since this change is the one he suggested;=0D
  dropped his Tested-by because the series changed.=0D
=0D
v2: https://lore.kernel.org/all/20261211075125.151-1-fleyah33x@gmail.com/=0D
v1: https://lore.kernel.org/all/20261210184233.287-1-fleyah33x@gmail.com/=0D
=0D
The AI assistant was Claude (model claude-opus-5-5). A reproducer=0D
was offered to the maintainer separately.=0D
=0D
Tested together with 1/2, with fs/smb from ksmbd-for-next 4f1fc2af62f5=0D
on mainline 07aa4b02beee, with KASAN in QEMU: a guest's MAXIMUM_ALLOWED=0D
open of a file granted only to Authenticated Users is refused (it read=0D
the file before), the guest's explicit read stays refused, and an=0D
authenticated user still reads the file both ways. No KASAN reports.=0D
Not run: smbtorture, anonymous sessions, the smbacl KUnit tests.=0D
=0D
 fs/smb/server/smbacl.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)
diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index d821815..6ddddeb 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -1131,12 +1131,11 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, co=
nst struct path *path,
 	bool is_owner, owner_rights =3D false;
 	bool maximal =3D *pdaccess & FILE_MAXIMAL_ACCESS_LE;
 	/*
-	 * MAXIMUM_ALLOWED requests that are not strict match every session
-	 * against Authenticated Users. Strict ones match SIDs as explicit
-	 * requests do.
+	 * Strict MAXIMUM_ALLOWED requests match SIDs exactly, as explicit
+	 * requests do. Authenticated Users matches only authenticated
+	 * sessions, also for MAXIMUM_ALLOWED.
 	 */
 	bool open_max =3D maximal && !strict;
-	bool authusers =3D authenticated || open_max;
 	vfsuid_t vfsuid;
=20
 	ksmbd_debug(SMB, "check permission using windows acl\n");
@@ -1214,7 +1213,7 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, cons=
t struct path *path,
 		    (compare_sids(&sid, ace->sid) &&
 		     compare_sids(&sid_unix_NFS_mode, ace->sid) &&
 		     compare_sids(&sid_everyone, ace->sid) &&
-		     (!authusers ||
+		     (!authenticated ||
 		      compare_sids(&sid_authusers, ace->sid)) &&
 		     compare_sids(&sid_owner_rights, ace->sid) &&
 		     !member))
@@ -1223,7 +1222,7 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, cons=
t struct path *path,
 		if (!open_max && !member &&
 		    !smb_sid_equal(&sid, ace->sid) &&
 		    !smb_sid_equal(&sid_everyone, ace->sid) &&
-		    !(authusers && smb_sid_equal(&sid_authusers, ace->sid)) &&
+		    !(authenticated && smb_sid_equal(&sid_authusers, ace->sid)) &&
 		    !smb_sid_is_owner_rights(ace->sid))
 			continue;
=20
@@ -1286,7 +1285,7 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, cons=
t struct path *path,
 		    !(ace->flags & INHERIT_ONLY_ACE))
 			or_ace =3D true;
 		if (!compare_sids(&sid_everyone, ace->sid) ||
-		    (authusers &&
+		    (authenticated &&
 		     !compare_sids(&sid_authusers, ace->sid)))
 			others_ace =3D ace;
 		if (!compare_sids(&sid_authusers, ace->sid))
