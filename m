Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728524;
	b=U0afwH6UD/4O8Zo5DK0iu9KPd0yt9/iFz0+0L9INkvEOyvHx4IIHVu8Jvz2Etyw0ONP4
	 fP2EW7hW6+NvP7etPoqBbDPLyF/GZLVqPuzkG5SMJVmR3STcOk+CvtWQNbK3oB1QeYT5U
	 atslsjrxL+1BZXk6r4B0lfh8AbwYFbyu90eUx5ofJyBJQRUHTh8q+rExPJvzgeObjM8zS
	 aPxRLe2AgOPClCzOId8QoYStT4PjsRNsJ+2B2TXi4wXguO3PNJ17/0YY2Sz0K6pB+HM33
	 1scvOFEMlpd3WvM+haPQXkcMGFLqoPzTIpkDrvDeG6VTbb0kNN+dVTfEUc0+NBiKa/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LD4gPaNfh6Dt5EUQglenIYOFNlIy9Q6G9TzWPMsW8Aw=;
	b=Slj1guSHTjGLDZXv0nguReFkymo9fQP+RFJ177o8UqbZhkIOGzcGn9lz7j3nnMeymBAr
	 lqoIpr71+XM7IneonoAg6iOS1GosjX0ofYycEpt7hotNnJMGvq5zo+Jq1Zb6H7SDWsCWS
	 xBE+Ok6J79EepE3IIMmKjLQXBE+QSgxWHBh///EqfdMDBqBph4jPy0aV3RGVt3GaUjhlg
	 1oYHQgmSA5O3FHieStJ0aaspPbswR0HywgrhgbxqQGQhUnBV/bpeawHH0/DL8YD16TSO4
	 o+U6tIGMLrMz+LIFj6BaOjz3IFw2WgSl0UuwYccvToAFIIJKsmWb3gFLxzaYwHyuOIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pc8dw8rR;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F176B606A31F
	for <linux-cifs@vger.kernel.org>; Thu, 31 Dec 2026 14:48:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F176B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pc8dw8rR
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f154008758so4229645f8f.0
        for <linux-cifs@vger.kernel.org>; Thu, 31 Dec 2026 06:48:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798728522; x=1799333322; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LD4gPaNfh6Dt5EUQglenIYOFNlIy9Q6G9TzWPMsW8Aw=;
        b=Pc8dw8rRMG3CaKHkZ0RkeN8AeRBndXas0MEIdokyZ9kE8Mn897/vfeVsYblwOtCUN0
         V4NzDuirpWinsTSjwpCXPxUFyHyreSmzgxnAixvj1xIuXo25cz73jNVmF1OBJc3pasP+
         FPztjtoe7hu722oczrODP5IycLN9zSgXjxKiKc9o80h9OHMBANvX0grBOz1qGMRBK3rL
         wHyqrbREaF73lzoAMGL8fHi2f+uYmMHU44GB74WMyTxq3kWBuECB2OYjimkdlvOdopbA
         BDMBGRGqAWv9A2FJwzwBUY/iEgGm5e9gYiXkw7Q3cpH4/KiXc8hq6mwSYI9yQGCIC4PQ
         M+xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728522; x=1799333322;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LD4gPaNfh6Dt5EUQglenIYOFNlIy9Q6G9TzWPMsW8Aw=;
        b=Hz3OWcBTnRXdd3AYKH0vG/9ujyfsES4yY0PjRfVOwaGK0aN3iy36t940eA/UBZ9kg3
         y7UuSKVXbMzsrwDE/R//1ozbqfZuUd9tokMKyfWeYlKRDdEQBZeMEO+xoEhbUZJy9qPm
         phVr4oCmdzc5kYYC/WYEeyClU6ciTjwgOAB5G+7BT1KLUBrKOmpM7Y/DX/2M631xsdNB
         u9Whk2Yu6ZflP0+lfm92BL667m9Dd60DKLUyqIC4BfE/RwHrgNPhV2ny7O5AteiROHOH
         L8b8KeT1aybSX5mWnaOKvtN4ueK8rhfnI2U0oEAjbJKNTh2QiksucTEuWyrkt/G4rITn
         G5jg==
X-Forwarded-Encrypted: i=1; AL+hErFOKhScx9ulNBzv25mfV15OfP9P/tCuYfwQBK256eeH0m3q7BDXH8s/gJTKJTUSvfiR8eGPiM7PNQRd@vger.kernel.org
X-Gm-Message-State: AB4q+uEI1sWo0Hbwor8o9tG52lYDAMF+ZRPtAl959yV9whgLdVirlN4R
	oy4R5etx4B24Q7LxSjgwV2wFIz/rCLTHtYJyRYlE9gx8pc+/xHU0FPMS
X-Gm-Gg: AZFdTZcRDZpGcUTVfXiRcKJWiTEyBarPEQiu/wULWakFe9KII95fY2fEBJmXUBr5t2s
	Aa0NA+O8oObAKoe6aIfv7OxBVDLMpsBW2uIZBKhNV7LMxA6TE2uY83XHiJjnA0SldGewIJyqdGe
	OOTQDVgrBydyhtKsrn6KmnjBjbveTcyoKaD414qB+Afl6fwIUv8OV50HkMuL+rEpXmPKonQCFdw
	LqcH2gUX6nrD2rREvmIkgayDKNWIYvqovnfFrwY8ZYC1/dYoUgGMw+AO2wTsep+OUcr0k7H1jay
	wwNuSyihSvVPxrsaiNMkiuJHJ+Q4OBjOBaLBNJegSvgiES+uWW8O3RknGEVrkThwnI+c7WI7r+/
	yk9cQlHArLHCSVGncU9t8wTzQPipYGpeQAqIriO83YRPWcNCSMYX6xS95JZbZMBHAvUJVAWxv0n
	KcsGXhpQVUBiP/VYdBoMtXZGC31CEiR+CXgqs5Zs+YslWBho1cDufa7KDKpEtw6XZWahd5HFkeh
	0nlxRsrFCgFdj8eG3ND1kvyPhSoMLIqIUGSJfoiCemcHzVtZaPHL18cUREoVwNHl7QPkmgGJkZ4
	aGZBU/i5DaC4U7FPO2dO/5v6Wh7W+eIWBOin3HWOFCP/hdNbqJ6ZmBuoMf9OAqghraqQURbv3U1
	sGfNHeAx21qY3D+NT0/w76oCQ2rEfnSipTy5TuDxwdBQHR4yBJH2y5gnd5dgaQ2u9PQ9ciPNJTg
	==
X-Received: by 2002:adf:e004:0:20b0:4f1:8251:3c0b with SMTP id ffacd0b85a97d-4f182513c66mr3549244f8f.36.1798728522226;
        Thu, 31 Dec 2026 06:48:42 -0800 (PST)
Received: from blackwall.tailbdbaf1.ts.net (185-73-105-58.static.wolfnet.cz. [185.73.105.58])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm66897452f8f.54.2026.12.31.06.48.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:48:41 -0800 (PST)
From: Vladislav Lesnichenko <lesnichenko.study@gmail.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Subject: [PATCH v2 3/3] smb: client: drop setuid and setgid when creating files
Date: Thu, 31 Dec 2026 14:43:50 +0000
Message-ID: <20261231144350.1122267-4-lesnichenko.study@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231144350.1122267-1-lesnichenko.study@gmail.com>
References: <20261231144350.1122267-1-lesnichenko.study@gmail.com>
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

With modefromsid, and with the POSIX and Unix extensions, the mode given to
open() with O_CREAT or O_TMPFILE, or to mknod() for a regular file, is sent
to the server with the setuid and setgid bits. On a local filesystem the
caller owns the new file. Here the owner is up to the server and the mount
options, and without uid= it is usually the user who mounted, normally
root. So an ordinary user can create a setuid file that belongs to root,
while chmod() to the same mode fails with EPERM. This was seen with
modefromsid.

Apply at least what chmod() requires on a file of somebody else: on create,
drop both bits if the caller has no CAP_FOWNER in the initial user
namespace, and S_ISGID if it has no CAP_FSETID there. The owner isn't known
before the file exists, so this also applies if the caller turns out to be
the owner. open(O_CREAT, 04755) then needs a chmod() afterwards. With
dynperm the bits are dropped from the local mode as well. Nothing changes
for FIFOs, sockets and device nodes, where the bits have no effect, and
with noperm, which multiuser implies, as chmod() isn't checked there
either.

install, tar, cp and rsync use chmod() for these bits. POSIX leaves their
effect in open() unspecified.

Fixes: fdef665ba44a ("smb3: fix mode passed in on create for modetosid mount option")
Cc: stable@vger.kernel.org # needs adjustments for <= 7.0
Signed-off-by: Vladislav Lesnichenko <lesnichenko.study@gmail.com>
---
v2: CAP_FOWNER for both bits and CAP_FSETID for S_ISGID, in place of
CAP_FSETID alone.

I can send backports for the stable trees.

 fs/smb/client/dir.c |   12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/smb/client/dir.c b/fs/smb/client/dir.c
index 7633551c4efa..64966ae553c7 100644
--- a/fs/smb/client/dir.c
+++ b/fs/smb/client/dir.c
@@ -221,6 +221,18 @@ static int __cifs_do_create(struct inode *dir, struct dentry *direntry,
 	if (tcon->ses->server->oplocks)
 		*oplock = REQ_OPLOCK;
 
+	/*
+	 * The owner of the new file is up to the server and the mount options,
+	 * it need not be the caller. So ask for what chmod() requires for a
+	 * file of somebody else.
+	 */
+	if ((mode & (S_ISUID | S_ISGID)) && !(sbflags & CIFS_MOUNT_NO_PERM)) {
+		if (!capable(CAP_FOWNER))
+			mode &= ~(S_ISUID | S_ISGID);
+		else if ((mode & S_ISGID) && !capable(CAP_FSETID))
+			mode &= ~S_ISGID;
+	}
+
 	/* If we're caching, we need to be able to fill in around partial writes. */
 	if (cifs_fscache_enabled(dir) && (oflags & O_ACCMODE) == O_WRONLY)
 		rdwr_for_fscache = 1;
