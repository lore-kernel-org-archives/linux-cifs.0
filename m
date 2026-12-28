Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798480802;
	b=0Qv0uD+UZMPDDEH7xi05ln5SDvp2SFkbWQzW8rXO8hJ7tIKogRwWlsvwLTeQV0QDg6yU
	 rY4855jT1aR34pkKgPPynFm98K2vOmW6FWao2VrKwyrXtY8ewtvAdemRDJ+yfMhFGVzW3
	 FPxVvD8bB4NdYMq1MSqrHuIW2efWqaW3MDJskUpHd46SejA+Ccv2rUel2RkIxVJ1HGN+3
	 liN7Cea9to9JxK2VgE2+G24B7hW4Bf9vsaJChdrA4Ji49Au+al8Ji3YRG6oN0O5+6Sdx+
	 Btbreq+riH2pIEIWqKjePDNqMdgJzW/foYeFDVFUNMxxKn8xPE/h17EaRxOMkoa/eeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NX3u0KEadQfgsgdz6zJcHccx6I4Qzg1Paa8AO4m2gcM=;
	b=VtiqzvPO01IQZrhBqtrcbB/GzmPOGZ0VAWAQDIaDZxzlHeHdJ9kx7MIRkjZ2exhApj1l
	 ZMG2z3q4+j1bxoMvGCXU5XYyApqdcOLTBGc5ZhvpRVnU8x9rimNmY8jM+N/Mw/LpHsRtx
	 H5lVGnZt2wfF/2jaX5UQvI0TX6gnE84VfOTcw2qgWbrrnjx/Z09TcQjCdbde0z4jAwRZO
	 iMwZa+nvdgvCqfio0GF++/bIKJJMH+dj9lxmgQ4wOwz44MbHGmvm1nyznEOi5qnw3Uj1p
	 hSwLl6XoGZi1kUpS9Rpvj0DcgdvE69XJ2maC8K2WOahMltch9yN4d4QJgoBEhuSNavw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PoqMJrfV;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2429B606A335
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 18:00:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2429B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PoqMJrfV
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so51229905e9.2
        for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 10:00:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798480800; x=1799085600; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NX3u0KEadQfgsgdz6zJcHccx6I4Qzg1Paa8AO4m2gcM=;
        b=PoqMJrfVlkjJyjLTzC/lUGo6v5Webf3usnIKHr0roHs3p5H6000K9NlwPMuJ6uIHWe
         fkhW5KstrWHhNYC54pSjRn0P6xzI/o3RAIfAaHWanIb4AotcPr4GVXgph7S5OlAz/HUd
         5TpfMOMRyYIfouvRLcTMk7K0zlhn3OelG+4OUfTXAJ4sd6Q0/kvVwHa5F0eNzf1T7HDt
         Ak+6dmwLn7rDCAhBfrI794a5v6+0s/Q/8X+4clN0NUsOOzqypfhAhnWMvA0kgV80fx2f
         EYoyMXeN28EBLlQ1Aslm5Ho4fAhG6iHVwMBnlJaUbGyzPoOYRMCKwKeM0pDtHJmuDXD9
         TAwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798480800; x=1799085600;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NX3u0KEadQfgsgdz6zJcHccx6I4Qzg1Paa8AO4m2gcM=;
        b=a/lW7Z8iWnlMgG7Z6Ukp07f5Swc3HuXCjDQvvH4+EhcmsYeIuo1uPvN/toZKNXBBq6
         /XBapsAfgPVnQSkJi0LYFdsdUkAfEZ1g4yBP86KIrOxvSHqbaNoz4/lio0+sUF6rnfmX
         0qygax7bJrRIKZT1sHL63HeJ7SbvMhpg/D/7TS/Y2gBN/1Gxdub49m3qvluzVe/RtkSL
         DCxxFTTAGrJriRCciySGeojvdGOul3cwIjbdQT575u84LOXS989Xa3GWPE7e7r8MSnFY
         Dd6d4tnGN5sxrCnwgzwVz7L9ON9GULJ091fvLLewsLev7dg2AS3mzibQQNPLlqavnVqq
         CQng==
X-Forwarded-Encrypted: i=1; AL+hErEqr8rHmVB/rucv4UGNHGLW8TEednfrOqqGK0azQT1Oy9Na/0tuT0jKXhlH9i31OajXUlObmrYbAi+I@vger.kernel.org
X-Gm-Message-State: AB4q+uHGKrs9lyCRaX32Eb8d7iiYbyfA7wXymfoc1+x00fA6LZKNiY2b
	OEWiJsXaH3QOVq8mPKbHMOTz+jx1XC7kuEXIS4wePtnVnB39E8nl3U3p
X-Gm-Gg: AZFdTZfHfmP51hpSLoyK5T7xi2pu8iZ11O3QJ8BCbgClTTFw1k2+Od1Ke/XWouNptkf
	Vl1iT47NKKJdSh7q4bl8A8NuvkySOm26CArPQsBm2/O2FdJceD2+TTQKYVMGw2ihTXmaMlubQ26
	9rkyC2/wGI6oo9D6wOSkEOPCJGfU+rWZZ91Z5dsDKTjGT/6mf1OXPd/cp1x3SqQgQhHnoDwHrKx
	OmYdh2+6YyJ/ikRFQYQhwra0b/9FXbOpGfVE9DVkyVKftrC+0wQXwWcwMv8Lvq9X3lpiy/fY5/d
	uUZVcrbu33H7RixC4qukrHzPXTfo8EtoQ9ghwJ7klIdd/VxS47grSkkiuJH3zllL5nvNAQfC9NQ
	O2JE4DIb3B5vg9E3v4bk9RfNhogm4IJqoutzTVTZshBgCCn87q/c3zj9u9RX3pVei5xtYXgPdej
	ecQrlW2NNmgHw1WhJ/08WWSD8u2xYxbHZcp3nvU2YQjpqWoAAUltCGavlXxHGZJ0t7XIh09t5Xl
	Y7ddfU+Ckw5NPMnFdI0jYxr+IWRV6uoq/66vXa5aTATnnWk6E5ZpOUgRsyApB8PJdVdr2eDKieN
	IDFH441UzqDWcdaGayUg0QhkSDb0oEMpS+vvCULXcVLDpcNfi2GLgYHIkqVZEB8ViXjn3zwWKz8
	2y0PVdb09fgc/HZVHEiQ3Ajr1Q8ZP0MX6QXZLVnQm+BgO3Si0tCLIV44exZHOHZhYD9+Tz17OQQ
	==
X-Received: by 2002:a05:600c:4688:b0:4bd:b775:74f7 with SMTP id 5b1f17b1804b1-4bdcf8b94ecmr337744765e9.5.1798480800465;
        Mon, 28 Dec 2026 10:00:00 -0800 (PST)
Received: from blackwall.tailbdbaf1.ts.net (185-73-105-58.static.wolfnet.cz. [185.73.105.58])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46af74bsm494122595e9.2.2026.12.28.09.59.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 10:00:00 -0800 (PST)
From: Vladislav Lesnichenko <lesnichenko.study@gmail.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Subject: [PATCH 3/3] smb: client: drop setuid and setgid when creating files
Date: Mon, 28 Dec 2026 17:59:08 +0000
Message-ID: <20261228175908.462730-4-lesnichenko.study@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228175908.462730-1-lesnichenko.study@gmail.com>
References: <20261228175908.462730-1-lesnichenko.study@gmail.com>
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
open(O_CREAT) or mknod() is sent to the server with the setuid and setgid
bits. On a local filesystem the caller owns the new file. Here the owner is
up to the server and the mount options, and without uid= it is usually the
user who mounted, normally root. So an ordinary user can create a setuid
file that belongs to root, while chmod() to the same mode fails with EPERM.
This was seen with modefromsid.

Drop the bits at create, unless the caller has CAP_FSETID. The owner isn't
known before the file exists, so this also applies if the caller turns out
to be the owner, who can still set the bits with chmod(). Nothing changes
with noperm, which multiuser implies, as chmod() isn't checked there
either.

install, tar, cp and rsync use chmod() for these bits. POSIX leaves their
effect in open() unspecified.

Fixes: fdef665ba44a ("smb3: fix mode passed in on create for modetosid mount option")
Cc: stable@vger.kernel.org # needs adjustments for <= 6.18
Signed-off-by: Vladislav Lesnichenko <lesnichenko.study@gmail.com>
---
 fs/smb/client/dir.c |    9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/fs/smb/client/dir.c b/fs/smb/client/dir.c
index 7633551c4efa..02e2aa166d72 100644
--- a/fs/smb/client/dir.c
+++ b/fs/smb/client/dir.c
@@ -221,6 +221,15 @@ static int __cifs_do_create(struct inode *dir, struct dentry *direntry,
 	if (tcon->ses->server->oplocks)
 		*oplock = REQ_OPLOCK;
 
+	/*
+	 * The owner of the new file is up to the server and the mount options,
+	 * it need not be the caller. Don't let the caller create a setuid or
+	 * setgid file for somebody else. An owner can still use chmod().
+	 */
+	if (!(sbflags & CIFS_MOUNT_NO_PERM) &&
+	    (mode & (S_ISUID | S_ISGID)) && !capable(CAP_FSETID))
+		mode &= ~(S_ISUID | S_ISGID);
+
 	/* If we're caching, we need to be able to fill in around partial writes. */
 	if (cifs_fscache_enabled(dir) && (oflags & O_ACCMODE) == O_WRONLY)
 		rdwr_for_fscache = 1;
