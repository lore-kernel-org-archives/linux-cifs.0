Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798147426;
	b=tqI7A9A4QhKE0+lWRdLxVuC0zdf/zBDi/PoPBaV3o5mFTqnBGWb/L+DaVeRP9pyI9ylr
	 crQGTryoHMma544yNKdPskYetxjdWNavSBPd+xc/Y6gR3x1wpAPNg0zZRhQQr3xCbftwU
	 AHg6WbykiYPMOXbv5E1Hn3I6xSJK6HOcz7vx8ETZonq86jrXP/T7NC4rj64yfgB/rr1Hk
	 r/2gjapitbffrIIdxYjqkKHgI2BP19UULEj2NWsZ7jO4lXxDC7YRm6YYZ3/NYMyZVSW0P
	 n43n9ZsxRk5AJcOqblOHor5siAiukNYI4geW8EQL7OHM7SqrueFjE6vGuFzjY7QroCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798147426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ct6+KWQgd21wgjzhd2zClbqCGn/UPrq8SzMLR6jloCE=;
	b=xQ13OCoVPfwGiRlPTHFxGvOBaQj435N5GwJQzI4ZX2wtn2BTSIV3PaRpWzrQ+ceUgXK1
	 gD5cTNXwVZMkZ49T2+5TYO7Gp/Os6AF8WmVNUexi4iHUCQHPNdLY+lXnRrl22BUWx+eLc
	 37nAzixIP+Nd57UqGkLlukkztwuY+rl8OX8e0gvM38c7C+EcJjJDA5Q7ExuBuK2Sn3ZRg
	 f5AfrmKai6gTcsamAGNjFMC0D7yA91Aoo5ajQDQCjXRonM9pFcQQImP3jGbwfvYeoTcYw
	 cuq+w0JeT6lBaIyR99pDaV4e+j+VuCNs6PqmfI7FgN2qS3+DPfo8sMRp8+pM5EBaLaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jl7bnpvD;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DB96606A68C
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 21:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DB96606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jl7bnpvD
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso1820593f8f.2
        for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 13:23:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798147423; x=1798752223; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ct6+KWQgd21wgjzhd2zClbqCGn/UPrq8SzMLR6jloCE=;
        b=jl7bnpvDa8xp8mWNKxPbJTOUPokz562rYu1SitHXyzQKUvN+DpM04rgbZjBirTPFom
         5stZEF6KuvAYTNB1rKhSiIdoZOlvK9TySFQW8VgMaj2C+FzJYniyWNprUea0qI5wZxeJ
         g9n9kPaVJNFSU8T+8w818DbCHr2CJUvmqWNJc3+syPp2zr1LY3YGFRc1z+28SL8yakoy
         Gsy4ORD+xFuWhvegd0XHvotVqhT8ucJrDdTRlso8iXDxbtalLwgm8kmxsJ/B3FnIl5hw
         7KBLkVORhDrLGDhoP9UJB/ZJ9LUVzcVfs4BF0UYuAKtRIuoiX9LoXCt1+m6N6CWWheg1
         sXlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798147423; x=1798752223;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ct6+KWQgd21wgjzhd2zClbqCGn/UPrq8SzMLR6jloCE=;
        b=cKLXx82sw4zv1nGoOphbjo3tdqZeOt8yL+Sp/FmBhg/tt3nqCqbtrU+4Dtp08Y/Rp9
         xPPwdop7FfhFzXOEkGBzOu2SCSkEnl1FEkLTkDoJVwht/QPmk1RlsbdKpwBzVQkn02ud
         NkKqCURj1tk/RniVN3Nn68NESlk9bJwEXZmph0RKJVmGa0HRVb2hcIVNHT4ga9w1MVON
         8TsUy7GlKZvhf3Y+xtROf2HX3SXxTLJOnupLpAH5R/RCp21cy3XzuZxqP97MAjwGiUW1
         yKf0E8P9Qm7peN+MWMRuEM4wnu2B+K3nn8++fIa+Ejfbaks486SgzbVnUrYuZXmZRuHq
         Zggw==
X-Forwarded-Encrypted: i=1; AL+hErHnudmv9uo0Vidq1GLARjqfS8S4JgT0HRtRwLCE9PiS4XPbpAkecRm+5+FdcVcHql36mo1/4+0yXIHU@vger.kernel.org
X-Gm-Message-State: AB4q+uFK/CCatyqgiI4vIFTbskHoqOPndcKFhbLAbxaY0V/UhKgr1p1l
	37jbuEmAPSZ63VnoM8Hmey8tIGByUyUv30DqF5KOkCCc3VZxf0uegXjO
X-Gm-Gg: AZFdTZemZkMFK+28zIihKlYh6Tpzn9O3mJ7rd6BXNM7J8GC1RrftWRHQPKh7cRfiRbj
	NNGmzgdeMR1NJzWxPzPXA0ho4pXgJc9jO0TDjaZwxh1KfjjpHRLWgzmG5dMLjeestklEFBbFVr8
	Pp1QSmRw8ub46080YVLf3n32woz14xtCXfSuJIkXbrJarWXlAGRbTdL3JywbBIOh2EJZpWiJxGl
	O3tjO/Cg0VYakQzgBGNz2EVWLkP2D+3tvoEFzZnOxwKsHxD/Jv2+tlxSLwkefCcCsDRpQauP55j
	DxJEo0eOt1S8ByWhIppXZGE8huTy20HpBNcIpq7Q/2OgVR2RR8a8YXjqPOouznRANhgat5Bx7c0
	vMpFAeQBnKY8i0SfEoZ6X4YV3g7xvPX2DNV58Po/AxlG9PNzpnnODUKR1Cb3IbDz36HOaC2iiDW
	captXZPe+kaOvs+ykthoQS8e0DxbBqW+RQzG6nrGGdqW9+pzw0CJOFU71vkvJashBWTpBIGwA2s
	kFZW9YRtbpp+RyW+naNT6nI9OdOSk40NnEX4KAD31LkcXFBrSyvxVKsXs3Zja1MQgIuOJmNefW7
	5L72sWCnFJPPqEm+k00aECfWUS/uE571G9bTePs9w4hWjaZczgCTChOfNbY+fJ+8CN/uN+g0fFc
	khvtMJB8mLYUqPXJdQ9FxIOfggqqluyprbjT93JtdvfCqJoA=
X-Received: by 2002:a5d:5f48:0:b0:4f1:4be1:887d with SMTP id ffacd0b85a97d-4f14be18a46mr7954797f8f.57.1798147423002;
        Thu, 24 Dec 2026 13:23:43 -0800 (PST)
Received: from localhost.localdomain ([2a02:587:9813:6900:7410:d523:29f4:53a5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm12525228f8f.29.2026.12.24.13.23.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 13:23:42 -0800 (PST)
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
To: pc@manguebit.org,
	linkinjeon@kernel.org
Cc: ronniesahlberg@gmail.com,
	sprasad@microsoft.com,
	tom@talpey.com,
	bharathsm@microsoft.com,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	stable@vger.kernel.org
Subject: [PATCH] smb: client: do not reuse another user's handle for a read-only open
Date: Thu, 24 Dec 2026 23:23:40 +0200
Message-ID: <20261224212340.66995-1-mike.michalo@gmail.com>
X-Mailer: git-send-email 2.56.0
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

cifs_open() first looks for an open handle of the inode that it can
reuse. For a writable open it passes FIND_FSUID_ONLY, so that on a
multiuser mount only a handle of the same user is taken. For a read-only
open it does not, and any user's handle matches.

On a multiuser mount the server checks access when a file is opened,
with the credentials of the user who opens it. Reusing a handle skips
that check. While one user has a file open, or its close is still
deferred, another user can open it for reading and read it through the
first user's handle, even if the server denies them access.

Pass FIND_FSUID_ONLY for read-only opens too. __find_readable_file()
ignores the flag on mounts that are not multiuser, so nothing changes
there.

Fixes: c3f207ab29f7 ("cifs: Deferred close for files")
Cc: stable@vger.kernel.org
Signed-off-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
---
 fs/smb/client/file.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 15183235154..0b23395d625 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -1615,6 +1615,7 @@ int cifs_open(struct inode *inode, struct file *file)
 					      file->f_flags, &cfile);
 	} else {
 		cfile = __find_readable_file(CIFS_I(inode),
+					     FIND_FSUID_ONLY |
 					     FIND_NO_PENDING_DELETE |
 					     FIND_OPEN_FLAGS,
 					     file->f_flags);

base-commit: a7d0bbf322f05eff5c875cec15387adad2821fcd
-- 
2.43.0

