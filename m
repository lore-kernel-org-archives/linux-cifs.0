Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015205;
	b=YlFzWgNqiCPDusYyIQ+bvPZjwu9Dwk/qkHVOI3ZwaDmrOz3iAZSkpz9VgQWAfN1gLrsO
	 ri8xu7T4DEx1gxMJgHScoTB7eJI6z3TLDHNTXIYABmxayu3ZVNvhortuNarnROVO3onaD
	 kPIFB898zMF1UkPf4hL9ut5rN8DWjTBvwDonJ2EbXfMJ6C5fmj0YRQZT1fvgjdEEEF669
	 BG04+fp62f6zItYHp1zs5Ddf9mrPcS1Bu+WrW1cG4j3CvyzJPLJ/zn/fqPZw1eCkHuIx4
	 Ol8/95zWeY+zhL8a/D7ubdzcdn7O6ka0Q5sOTdSZoXA9b2r4h/Ihnm6oQI+lBfePFrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cl1tW9an51MDPdBfIVQkN72tYuv0chYE17HSn7zZRTw=;
	b=zPw3e0riBXCDJ/ei2Z/M8MiKhHT4LtOIo/p1qSnnZgjy89xi41rJCr8hMmxIKtM/x2by
	 RWXw0kOLMwsoopAJJIK6y+qU+9ZeMHU4QEOtZSYNo8cpfuPPwewVIrY8hPiY1ZoUYlyx+
	 fI+0j2DExsLxIsIZssAn0UFj90No9bhVZ9xSWQPt7BaLVRfw5TTWDovaNfhxzBzOyAOvv
	 NLPu3ldH2gHfi9t4r4g0w+wgsI1XF2y7Ntq/mDFVTjcphS2KM45ZFaDMAmDwbb51goVsh
	 DZimir+fYxtbDjyjKHlOyt2mkotcrckqwaLBiKBUxYl0D1dGnX2f0NA/siXe0+FpT7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ucCjuKlh;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D0F0606A336
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 08:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D0F0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ucCjuKlh
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso971354f8f.3
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 00:40:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798015203; x=1798620003; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cl1tW9an51MDPdBfIVQkN72tYuv0chYE17HSn7zZRTw=;
        b=ucCjuKlhGszT+B80zV5I5OWk4svwFNj/7PdVgVXjFMoLszZD43m60e5wjc9UygB2ki
         8pGQ/rqhOt5YNCCD3/mH6AAJ75i0vjU3uNfXVoV8P1DKUWjHL5KOceJTDPtZiYNCA9pI
         7Q56iAM1LeSVMoT2kVSyURaX/DwTKcF+HBO7cmHP6rqfB92i78O7NnoxcCmMlwXNhk2o
         F8Bcpmrkbgq3+lO0AUhykuFcer4V8KYh1wFg17hgPpVCnh7DMVwDp2U9bPyQAZYJTG7Y
         vDqDPhFl85w0/N3civ+7b4K69Xns/kaxJdjT7FYbWXxz9XlZkP6nuMo+/oSV2qpG3JDL
         rtLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798015203; x=1798620003;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cl1tW9an51MDPdBfIVQkN72tYuv0chYE17HSn7zZRTw=;
        b=u8xKWX1yXS/fjm6ByIPyQPvrY6TYcHnpGTmRwai1jD50n61n8kk90wIs+a450uBi8e
         deJp30MvxOJNABl/ko4BXAzMjOL7qC5PJnsUFNmUS71QcgYEkn3pKWTr2dEw/OYPC2VD
         xYBucJOTTfbSdzWngw2mKPoss18VbYnKEaSCvPimlazleCcpr54S0Q4G1IV1lpA2K4Dg
         ENUd06JjB1kC4yg/yavsauzShbljBECCiYCAv6Q9hZW/T9E/OScpOJpWBoj5D04ZYQMW
         S84tLL6sjCLjiQ/H7riHyediJ70W6GfJRMjBIcCGCff2ugH/lrNK/SEkY8/nTDr5bQ7o
         NQOw==
X-Forwarded-Encrypted: i=1; AL+hErE0nCTBWbMvGZ/ZKmJM9rHHeInORDaaiLtlsf0prPutmJVEtfKBcM2SuBoIcoFbP/4y7pywmPM6tGal@vger.kernel.org
X-Gm-Message-State: AB4q+uEuceayVCgSCvqvmzhPhSIDIEdU8grO2PLITnS1iovmaR0lK3I5
	hr9xYumjQRwEdj74nyCYWS6VkSSshGA9zyqddRx0PKZKHHxciCGdoTmiAyMhacHt
X-Gm-Gg: AZFdTZcWAvyuEovUNg/dvi6HQKYfrQYGmoLMTBu80fYPKszUZlENwS6NlvLkCuELXCK
	956iM0D5vS2jbtC0SyTTdSZpEHitkQ15hCbDlU+vOULFjJTbMuDSZpEFqfRHQWX8EisMI1kNkwF
	Il8a76aExYw8g883vEEQcM5nPYuz54RCTTNOXdxGG+ESbXCgKWawr4ybF+5pdlZ4Wlq9appFb8x
	jtvVJh1CZoDDmTgU14WrAEyjXOrNdmdd0+ulllpEeQGW3oU1kz8YDzyoEVIOSEPQ6kVc2d9yVJK
	X2XklbibmEOFKLiwVJVvtiiEV2LdZOU6Xn1RUZ6LZbWc/OB15FNJH0YMbF3sldlEHfk7ZEeure1
	+zqNLV9XZWZYabC3PvVV/8KNc5ZWBlHaT22lGy3FkiHm2B6QmhA7Ntk15EQNQ/IbbgZwSubPYPM
	kJCaPtRvqvCySIxWh/GEkFBAxfH4cGmX0V5hAyjWU/IJj4t1Md9G80lSPC0ImPx8QbQKr1ESzdU
	z8BdoFZtKJhkax/WIxQnOP63p7JIufFKlJWW3G13Os8kV7drNypCy7KoavFFqyRsyqUV8pCHAy2
	v1Mji3aw7jzvkVtcbO8qa/T52SGhMB5lTKzGTPuegVwn1SEuFzhnXnTy92OAjZqNYVDTQztAHg=
	=
X-Received: by 2002:a05:6000:186f:b0:4f1:492d:25e2 with SMTP id ffacd0b85a97d-4f1492d286amr1037451f8f.12.1798015203342;
        Wed, 23 Dec 2026 00:40:03 -0800 (PST)
Received: from DESKTOP-PFSHGSH ([5.175.156.110])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0a61d2a20sm8370896f8f.7.2026.12.23.00.40.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:40:02 -0800 (PST)
From: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hasan Flayyih Abdullah <fleyah33x@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Ian Bridges <icb@fastmail.org>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v9 2/2] ksmbd: do not match Authenticated Users for guests asking for MAXIMUM_ALLOWED
Date: Wed, 23 Dec 2026 11:39:51 +0300
Message-ID: <20261223083954.990-2-fleyah33x@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261223083954.990-1-fleyah33x@gmail.com>
References: <20261223083954.990-1-fleyah33x@gmail.com>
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
