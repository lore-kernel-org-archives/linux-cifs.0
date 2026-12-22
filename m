Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938152;
	b=rNnyaUTeSG85tqZLd4/O5+lADHZg9WkGTpCbywKMeFhDciAViszYCtM7Df9+rb65NuHM
	 HjE4j0v2Z/XHMPymMsuUZV10TMKpjjbgveKgm62E6WRL7EX0qES8GGZtkLRrJ6vWBq26t
	 FacCCW9uau2gSmdtTL1/mYVBsp/84EAQmOPoGT69vKtuAZUPIHM7htfJvMBoy9u5J+7vG
	 /QAGomVTht1ZBOqXvrnJevowh47LKduAVn9tqM4OGVpBtHtP9ha61NXEFih0tTo8mWKqu
	 Wi4lPMrUPZfoOLcLY7rhjqahRGBVh1NVxK/y0QFFdGWx47ut+boeg7OmkM3Vd4rA3rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/l0hhQLTimSqrwD3TA6JQgene6qhTg66a9VgKVIG6cg=;
	b=nN2zbwA0os2X5gtYHtgHZIc/RSLwm/i2DtIVowGOswCDVh8lMnmOoXT6bQPRrbL+IZOh
	 TO1C/rEjgXwhWCtKh+4uP3VrI6webFEZKZtmJm5O3ctIVYCy8xy+VehYnjpwx94dMjCHe
	 gVCgjN1MG0GLbWdWaMeIiBIDe2UllhzLC2MrDeBUgz041gpFTMG4F5IGzz+jwcki2MNTM
	 LShySeJQuuGBEycsylESZd0gIJv0FZ1ijxhSaovCdYLIFQ+A2zl9DnviWBBrssFaHqOYL
	 x6O5xj26SIyu3Fy9BovSpkUkRbTQUm9grpoodF4Keya4CADBUQdy0kawkjkQdo16pAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gRP0ewtu;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72FFF606A337
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 11:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72FFF606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gRP0ewtu
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so481082f8f.0
        for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 03:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797938151; x=1798542951; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/l0hhQLTimSqrwD3TA6JQgene6qhTg66a9VgKVIG6cg=;
        b=gRP0ewtuxmFqE1cK23sNUI8QKx9D2Qnb5Qryna3mn1i/IGZHrqePBiJOasodUAC28d
         DoYDhk9COfTfZFlcfGZ6DIqWOb9O0a6COFJ0s5K0DrIgwEJTLUA8ngctPeqaP+PnGjgB
         X2RjP1YtIp1kU+NS98omwFgE/lkBziuvIaTsYNEmFoJrVraXjIxRhFIxvOzIOzEaEaKE
         TWf4XLPntkA0XrUMAysLdrTeKNizDYQcsAcD6cKvQWS9OY15yjeYQKMPnzx4PgrPN1mF
         pK/RgSgjAKbq1g0i/WkDTsBcDayDc/FjSIqFXfDFKAHsVmT3mA+BjU8q+hdiHej7HEzr
         BBkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797938151; x=1798542951;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/l0hhQLTimSqrwD3TA6JQgene6qhTg66a9VgKVIG6cg=;
        b=A0xk8tUY92PvXmooa9EI8mUQWve9Y5GsSjHSm9AqgM1uy/rfk0zHWfVDT0wRtSv17T
         ZHQMrTQT+isn1E5Ke4mblZNsdWr6yOtRksVtHhzXbabEINmBHO62ay5T/kpXuNGfYslb
         wAu4gogKQSk9TRGbsPLvda3MCGJnKtHNcUSmccz+tJD1hDYFcRi2/RO7pySea3CqEwT0
         5+Wb3WQWiK/CumB6mBJh1/LhKhC84c4sOQXwSZ8GAq/PaZ+PXLNgOrgHhKtPOgmHLvfi
         dXA5ZVS4fblZOckl0h5ZMx9AuP+dxhyz+UyAbQig/9sOAIvzIpDsihoWlWR1mrf5EKL9
         xmeg==
X-Forwarded-Encrypted: i=1; AL+hErGBOSxtPI9zMMjzJh2HPDAZzsHOV1dzKt72X5x31aoRpQid+f90Uu7EAB6/RT7x2/MmjSaaxFHFSRKx@vger.kernel.org
X-Gm-Message-State: AB4q+uEusoiUoABSPlx1Od9KL3D2s1DbByM5mH519iQhv50i0icJX42D
	NqbvqNBVJHgL/mFPqhQJLN+vbjsg+mkWwqms2RQhjsRA9gDMOP5hkOMV
X-Gm-Gg: AZFdTZfwMQ8FJc5d4CHBfqCgYSS32/kRbW4PKc+aH/WqHwNPUszmIsEtaE8NwJu+7NZ
	Gb1qyTUz3WX4qKi0YRyv6TGffTG//DGUkZaO4OaIweWOOuhIoqDGAfGnN1Zm5GOSuoF2wKTS9BT
	i39tcxY/fUL8Z5Ty/jVSiE17FxRGeuIKip/sHt8YndyXzcj/82imlHcID+s3ip7k/L8m66P7+wo
	wtluBIa3vou42WSYxBMx7bKc+z78cvdWYNgBXfVf9lKOJMxoqdwwwoeUUgy/+GZnc4ABh/ToJOr
	gpX3NtRSF2CVpDeJTqwAzlWoVOcOejY6c5wisMvODsou/mvjYXsSzeDO8toHmGA8wIYIUwnqz4e
	UINRfGJbEmSXE0U572HAuJgp4qEmidJCQ1VizkoyaN0Tvui1uZdNubkdQ1j3ipRSktXy9k+3SwX
	Rxh3R+0KntjE5ooiPOHR+h7sdEyohJ3umDGNx/jiGmPFBcw4TrFrPY2NTgYzhq0C9z7ao6W/EFs
	AxjTZ6JEuD4NhcSY30jv8itOYP8fzFzad9ow1LRbQslufylEUsTiGjYvxYSsMMhMxwg+hso1zes
	dTO7XTiqkR/wopKZN6EHLY4YG05sjMRYX9fcJFAuSPqvmcParZ5FN4ViUAxX8V2UNG9iD+B8CUK
	jI5pX+qPLQ+gpsN8/fgc=
X-Received: by 2002:a05:6000:41d1:b0:4a7:5115:22c8 with SMTP id ffacd0b85a97d-4f00e1d855cmr3026508f8f.48.1797938150562;
        Tue, 22 Dec 2026 03:15:50 -0800 (PST)
Received: from DESKTOP-PFSHGSH ([5.175.156.110])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0307sm22760567f8f.43.2026.12.22.03.15.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:15:50 -0800 (PST)
From: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hasan Flayyih Abdullah <fleyah33x@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Ian Bridges <icb@fastmail.org>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v5 2/2] ksmbd: do not match Authenticated Users for guests asking for MAXIMUM_ALLOWED
Date: Tue, 22 Dec 2026 14:15:35 +0300
Message-ID: <20261222111538.730-2-fleyah33x@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261222111538.730-1-fleyah33x@gmail.com>
References: <20261222111538.730-1-fleyah33x@gmail.com>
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

v4: https://lore.kernel.org/all/20261211161535.1372-1-fleyah33x@gmail.com/
v3: https://lore.kernel.org/all/20261211120745.1171-1-fleyah33x@gmail.com/
v2: https://lore.kernel.org/all/20261211075125.151-1-fleyah33x@gmail.com/
v1: https://lore.kernel.org/all/20261210184233.287-1-fleyah33x@gmail.com/

The AI assistant was Claude (models claude-opus-5-5, and
claude-opus-5-6 for the last tests). A reproducer was offered to the
maintainer separately.

Based on ksmbd-for-next 14be9d75aaad. smbacl.c has not changed there
since 4f1fc2af62f5, and the smb2pdu.c changes in between are outside
smb2_open(). The tests below were run on 4f1fc2af62f5, and again with
the patched smbacl.c and smb2pdu.c of 14be9d75aaad inside that tree,
with the same results. I did not build the rest of 14be9d75aaad.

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
index 32f74be..b6c41bb 100644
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
 
@@ -1303,7 +1302,7 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 		    !(ace->flags & INHERIT_ONLY_ACE))
 			or_ace = true;
 		if (!compare_sids(&sid_everyone, ace->sid) ||
-		    (authusers &&
+		    (authenticated &&
 		     !compare_sids(&sid_authusers, ace->sid)))
 			others_ace = ace;
 		if (!compare_sids(&sid_authusers, ace->sid))
