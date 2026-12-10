Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928203;
	b=4WiKyS0M+JmD3cRC0ue8uRN8ltmPZPEC69+/iMLG7pu5zN//TUlWNK7YuJls1Zysioml
	 pjbigrRYKh+wfegNcL5HoXYPX/RLMV4KS3DTpmqRfFb32bdCPbeSwmVPdsSTBrTBDW2e6
	 Ir62nMYdfV5p08+tDbj9fBxNElmLDLbU36SZ05BOHi1/AlSC50rXsKHPmQH194acWTRhU
	 QxRyX2yvqXyvYKoRZRKW/JcYsOvblQICe2rgn9DzmGqytdPJ2ZSAimQcpne+pUFZUNwP7
	 9yC0RKsSUd/jlWfiSZlC+E+B0P0XGrM+42QODlh9icy3TMHThCsyBG3FdZQyg+bW4vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/8Hfeb3MaBNY51Lvab1kwjAV8PB6t7Bl55QCaGg99/g=;
	b=39sLrxwfeqBGB5x8QHztI2Ir7NA0WUTUeaVWTAiCJOjbIbG72dLMSu1j8xB4mQ2y+ITG
	 r1s05Nc7tADffFLZentrSxIiXvZKeQV4EMgVbsGaqKrltFlZqHyxfVh6RBQZj155Konb9
	 6jAj5BPtCnw6pyGcVpmKlB3R53XCuP1arJwquVm/inH9MA7Tqhf9LfqThlPh4bjZ5tef7
	 OiOqTbv1UexkV7iVlnnFRwOJq+DfCCAtQywBmBlBS6OCIpmTQjaKiy3DDywhQij3BFVXE
	 vOz3VQNuUQLBxIlfDRLWFMtmIRr1+voiSMDsak+5f4i+lhAvBtUK9yOx1ssSnWBHw/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oolipz5+;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A125606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 18:43:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A125606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oolipz5+
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so8818635e9.1
        for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 10:43:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796928202; x=1797533002; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/8Hfeb3MaBNY51Lvab1kwjAV8PB6t7Bl55QCaGg99/g=;
        b=Oolipz5+rUuShzXKC2UnJfDjtOSdoNqHSFUYfayJl+TbQxOxUCpatejQf0cshSFaDU
         Occ0rO8/XIi2Ns3wSZPf2AuaDjvqCmediFYjV8s/aa/An5fVzwRakR4UEdN5sP0FPOLB
         8JuoL3ditUlkwv/JZ09aKOMdYKjNxI25yuTgTU+4mNomDT3i2foJSznfyzUL+iTe9ASc
         pdHGO6mJbpCTlroIYHHMnWTehxmcYssCu+e5cJU8md8oWSIJgGxQeaqljXAMI7XANX5v
         smemwcFzpFb1NmlOQLwo3tO14cssgjQp1caTXjzOYZs1FisyDu5BFiH9KJebCFEJQj5n
         MmHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928202; x=1797533002;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/8Hfeb3MaBNY51Lvab1kwjAV8PB6t7Bl55QCaGg99/g=;
        b=dS5MtJksdwbK7ELB0vtOKVIXSNrK0GlQ4YMylpEzw5f+X88/o1HC4X/32ZaoteFnBe
         5wY1g4uFWOKk9zTDu4nH05Cu+zv5IHdMOqRrETfdMoEYA0EfKxPETaB9SWBlEEYtDQGP
         Us7oRm+12kSgWefUTdkNEucrtNHk/G4eLbJyY+4gMl5OXzDGSS3NcqykYZSf7tUSgQHw
         P6ss+zcmLyMRFkgh2Z/4u22SH6ydQTfHUIJsAMUmS0QiW3ZGda9fG2DpHG1UPNCErT1y
         a/zPQDmxu3VMgR+BtLkVoVtAZcgGmB2tp6YM87JSmajnnX8c6pLPk3XNsQKROiZIeZPw
         Ukww==
X-Forwarded-Encrypted: i=1; AL+hErFZS3Aj8CgnuG3Y9tktORj3PvccXeONpEl6W8fDUhZA/alWxMptdJBbJNIDA+qPQxAvlyCpFRap0SBz@vger.kernel.org
X-Gm-Message-State: APuU4Z9NcMJxCKBNyb/g1vdhoPdyUXpENYfGPNQrmpliqBkH/bVquJRh
	o8gcnLdknsqqRdtPFyhc3YFfA71/wvPuhKIt38Vvaeqdr7xYUvhAXopdVWI0+tHl
X-Gm-Gg: AZFdTZd2bNiUwGKX2bl3yjBAixTvwrb3r64jSvNIwpcNJn1MYsTVUYG82GqUMoQjBFj
	UnCsm2rhy7yUlH5vc1F3t8eZGg2C3TiPGphcgPnqzHpa9btio9UB8mXO39zs+RovUJI3f8nCQfm
	8gyx38gTkpJa1Tb5Kue4Z6y+0Z5ZTQYhRaAww3hY+VavBeyIz+vY1tpe8WmEVlR83CLadPPNS8E
	eZAe433Zk5cp7DLzsLVgK1f7PHfkC4Y6qyPRZvuKw7cBxpYmMpS6WTAczGf+q3MsalN+eCecCgj
	l7leNniriIeRTTFtNOJlQMCns5BXtyNLnHhFSX8WIDkXgwrQKkzUierN4WU8DVhor9j9+0iLxsI
	qRPREcL6t/6h6Qh+hWE66NtJlPktb7JLYRZ/LCQlmM0iZsdIC7pIeyb+TBN2ABnf4wUyqA+IhSE
	2vMe7fvgsm0S/oiWwlyN3MM7dPw1fOsktI9+RybWlVLu8HFrqNvD25iqzAxofTKEsgwe+SoEZKK
	xRL9F8tHQ5rBLC75IbaZFbyrvpu7L/AUf9ib9JwDae7qGvG2zS94TiF73Xoc7w4ijledJ3FuWGk
	c+7ATUNoANB65M8VGua0QMcptjLdSb4KUzLDLLR6ucOLCB6Yu/BaYA==
X-Received: by 2002:a05:600c:840f:b0:4bc:2675:e4ce with SMTP id 5b1f17b1804b1-4bc282c4743mr1541885e9.9.1796928201539;
        Thu, 10 Dec 2026 10:43:21 -0800 (PST)
Received: from DESKTOP-PFSHGSH ([223.25.121.43])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27d31477sm3745955e9.1.2026.12.10.10.43.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:43:21 -0800 (PST)
From: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hasan Flayyih Abdullah <fleyah33x@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH] ksmbd: do not match Authenticated Users for guests asking for MAXIMUM_ALLOWED
Date: Thu, 10 Dec 2026 21:42:16 +0300
Message-ID: <20261210184233.287-1-fleyah33x@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

  guest, DesiredAccess FILE_READ_DATA  -> STATUS_ACCESS_DENIED
  guest, DesiredAccess MAXIMUM_ALLOWED -> open succeeds, READ returns
                                          the file content
  guest, MAXIMUM_ALLOWED on a file with
  only the owner ACE                   -> STATUS_ACCESS_DENIED

Match Authenticated Users only for authenticated sessions, whatever the
request.

Fixes: cc2f133e80eb ("ksmbd: fix maximum allowed access checks")
Signed-off-by: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
---
Notes, not part of the commit:

Found, and this fix written, with an AI assistant (Claude, model
claude-opus-5-5); I reviewed and tested it. Per security-bugs.rst it is
treated as public, so only the fix and this description go to the list.

Tested on mainline at 07aa4b02beee4a457f4d96b3a26d1a51faa2538f in QEMU
with ksmbd-tools 3.5.6. A reproducer exists (one script, impacket client)
and is sent to the maintainer separately. Without this patch the guest's
MAXIMUM_ALLOWED open reads the file; with it the open is refused, and an
authenticated user's MAXIMUM_ALLOWED open still gets read access. The
kernel builds with no new warnings (W=1) and the patch passes
checkpatch.pl.

Not done: the anonymous (null) session was not tested, the reproducer
was not run on a kernel older than 20bed0d6ff62, and the smbacl KUnit
tests were not run (they pass authenticated=true, so this line does not
change their result). Only read was shown; the write attempt was refused
by the file's mode bits in my setup.

 fs/smb/server/smbacl.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -1533,12 +1533,14 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 	bool is_owner, owner_rights = false;
 	bool maximal = *pdaccess & FILE_MAXIMAL_ACCESS_LE;
 	/*
-	 * MAXIMUM_ALLOWED requests that are not strict match every session
-	 * against Authenticated Users and do not count ACEs for the
-	 * caller's groups. Strict ones match SIDs as explicit requests do.
+	 * MAXIMUM_ALLOWED requests that are not strict do not count ACEs for
+	 * the caller's groups. Strict ones match SIDs as explicit requests do.
+	 * Authenticated Users matches only authenticated sessions, whatever
+	 * the request: a guest or anonymous session must not get its rights
+	 * by asking for MAXIMUM_ALLOWED.
 	 */
 	bool open_max = maximal && !strict;
-	bool authusers = authenticated || open_max;
+	bool authusers = authenticated;
 	vfsuid_t vfsuid;

 	ksmbd_debug(SMB, "check permission using windows acl\n");
