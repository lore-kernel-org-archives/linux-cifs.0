Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174644;
	b=Qs5TeMbZVK62u57QQxws9Hkhwp3l+g3qv1T4/BsCDqsNZDqm/rlz9Z+XKfwZjxDxTbKy
	 1lg4fvUqE8YQCx59uJU2a6nJGj4gN6MR9Xmrssf/fNl0Cz4JL6iN7P48YVMZdHrYTzpQ/
	 x/GsvfUthiHCDAfCDlj0LFx29BV3N2v0uK1bT4lQW5KJRE98zAZLYVoEwf0BB8/oB6IKC
	 cm1K1ki7VDAm3KrJd2m4hX1hNg1K2nugxo9uHCxPj70htmkRHl8y4FIh2jl3c4mSr0DCq
	 ItJmeqX9SiElimwpHVcOZDBvlbu1XS9WvzOZ4GBReoZ527bB8z4F4wSv1yIePrMkq2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DIFJgxMUha/HliZ1OmgU/eJnZdkp5p6d4U7a9LFIXaA=;
	b=HRvvbK/kQdxHTVHTXVTxMFmuxuatvpYFmwue2XNExNHo5GtlUTyiaiyMtAxinskKIm9r
	 YU48MtTxBbDQL6EI+Ptsil8nov8ntMUYQqdtj7UI9HciEO3fgYbbTQp9KibOg7IHoj88I
	 QJ9pFMY+ilW1V9RTQJvL3E1tnVhP8H2GqXKpZ8lMW2ivf38W+xBqC3a1itq9QG3/XwEVA
	 GSmA1mWCXhPgqWSiUmsyw2qud7eA+3JzrkYQ9ZPlZcA++LJvTIJpqAh/p4CxVDQV/gLVt
	 vsrZWiYRirB24bS9lQXkhikO0KozNMhGN7E0nUQ9YBGrf44hu4JSc77ELBgY5oAobng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AA6LE1iI;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F33606A31D
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 15:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85F33606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AA6LE1iI
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3874cf7625cso2678207eec.0
        for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 07:10:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797174644; x=1797779444; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DIFJgxMUha/HliZ1OmgU/eJnZdkp5p6d4U7a9LFIXaA=;
        b=AA6LE1iIfB+ylev46YnjJj6pZ0ZJielfLeXIuhsdHU0Cj3ztq2AUuVyzKi6NdTldN9
         JuCKjFtjv0eDA8gvQOVW/EsWa0DS0Fd02nAz1GFwewAAljp0s2RgUC/SG1TkpSMpAIIH
         rsl2KW1bA1wpzo6EfQu37kdDIDwgH29fA0yyYhOq0jRKeQqFWEkopZIAW3Ey4Tkgmj37
         Xll86//gMRyJsd0iQSqTZDHpVQTWPxjmV6aDi5T4FdfhYlR3HR7UlCo3UbV3j23FLdvO
         v6gYiGBhsm5w1vEoIx5xZEW/Z7ZMNPd3zCDaElySvvOE83b2z//9c6xnl7wJ5Sy00voV
         b7CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174644; x=1797779444;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DIFJgxMUha/HliZ1OmgU/eJnZdkp5p6d4U7a9LFIXaA=;
        b=uYz0idfr2IGRmb1MnD9PGXGVcGAq4KKL68ZB3DhCp5Qbwe6GmTH/ntRx0InsNoTi0m
         3eGQnIn+VosFwrLmYAK52AVn1ofyGV4yfuVJrnnGekKDMfecO+d+o3fUv57GSzsep9Ql
         wqBZDfSfqC9HMiKZJD8ppprnliS5ECXWPLVQ9/9ifCCCvfK2lSDn2Zrzq3+iIV9jy5TR
         fpIbRIdPWtBVnFD1vFS81ZqkrMymrfigsTfePARY7aXDGKrLqCC58zJartmPc3Z8z5h/
         7eNtPjDZLi9jtBFc79yfCSnFSL6lp2tsFsXFCe3WrEsDVLGaE3lM5YTNxEv3xlwL53HL
         5aOw==
X-Forwarded-Encrypted: i=1; AL+hErFpM7STwxNrxJRTmcpKe48YBcCb8uxAzNH0BDwkDWiCZRJAGWPG3ML1CzusH6hOHW20cjAE97am9ZAm@vger.kernel.org
X-Gm-Message-State: AB4q+uFNzdxHjFWSHRfywKl8ffguOV9Wg93flMmciUOHLidyh0CbNANb
	k3Srey/L+1SUasegyJE5UMYUvyR3JxCrPXWj98wvazJ3jadyLI6iw4zgIS9lVvpAczYJjNs=
X-Gm-Gg: AZFdTZeA3951QNXPk6oLZAxHSVXM/HnPPkvQyh6Hs6+iKff3FkC5wQOQXjGzdnxv6iG
	RDD+/qlTrDaqCKMCSRa18fy3+Zuz5f/TG9tz3AoCUw7JG/aMRbB2tZtRusar/RfQ4wlUEqaODOK
	GtiKCutGYX419//fZCyLu/Qy7hJbAs0yA8f6m5lU8fKp6UKs2MRuK/P6amih4yEw68v16A3JiS+
	hwrLPa3omVKBTlUnn0ShmfZYBT1dh8374to+0ig0f7rkcaeyv+gefUUo/b1oXwg3KHyf/VP3m1s
	YxtdZsRupY3LxNw6B20kr4WCXHFNQpfgywwjFmO6G/HrddnwKMAV1vJtnBQ8VVzmfK/lxSNlZAx
	Nv7i9T7DDWySbkfSbffV0uIr+cWrM3/l0oXyupoNxrm2kAH6olRWolhXfuRN91PLXz92+NBiAr9
	2kiksmkTpcfsfRRSUOLZ7G/u7ld8xCxSSMLQBWDvNfduuYvBn46wmd9mOs+/O6mGjcgGbHO+tps
	GJeXBn/FmqRe04skXCkPT5ks0rDIB5pJar9SB5fCv/j/Fq2xxL3J34uJd6CaHqeLu2+4l8s97Q5
	0tTBj+4qzg4lFVNJfRDk+u6azm7rnZGOCR9mnmfEiruoj1SiAFY=
X-Received: by 2002:a05:7300:72cf:b0:385:fa10:ee3d with SMTP id 5a478bee46e88-389fc9450eamr4217823eec.19.1797174643533;
        Sun, 13 Dec 2026 07:10:43 -0800 (PST)
Received: from noppe-desktop-g.flets-east.jp ([2400:2411:be21:7a00:c53f:7df:49c0:e58e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d76efsm20880263eec.17.2026.12.13.07.10.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:10:43 -0800 (PST)
From: Taigo Nakajima <noppe18@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Ian Bridges <icb@fastmail.org>,
	linux-cifs@vger.kernel.org
Subject: [PATCH 2/2] ksmbd: validate negotiate info on SMB 2.1 connections
Date: Mon, 14 Dec 2026 00:09:20 +0900
Message-ID: <20261213150920.4180971-3-noppe18@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213150920.4180971-1-noppe18@gmail.com>
References: <20261213150920.4180971-1-noppe18@gmail.com>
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

On an SMB 2.1 connection, ksmbd answers FSCTL_VALIDATE_NEGOTIATE_INFO
with a signed STATUS_NOT_SUPPORTED without looking at the request. A
server that does not know the request may answer in the same way, so
libsmb in Samba accepts it. smbclient then does not notice that the
connection was downgraded to SMB 2.1, which has no encryption.

MS-SMB2 3.3.5.15.12 applies to servers that implement SMB 3.x, whatever
dialect the connection uses. Samba also validates the request on SMB 2.1
connections. cifs.ko does not send it on SMB 2.1, so nothing changes for
cifs.ko.

Remove the dialect check. SMB 2.1 is the oldest dialect that ksmbd
supports, and ksmbd stores the values of the NEGOTIATE request for every
dialect. When "server max protocol" is SMB2_10, a client that offers
later dialects still passes the validation, because SMB 2.1 is then the
greatest common dialect.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Link: https://lore.kernel.org/linux-cifs/CA+wkgVBwKfDNz1fC=wsX12f5aXqwsLO0h0OUuGEzFHhZeEwMmg@mail.gmail.com/
Signed-off-by: Taigo Nakajima <noppe18@gmail.com>
---
 fs/smb/server/smb2pdu.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index b0d3bc2255..da42fab68f 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -12520,11 +12520,6 @@ int smb2_ioctl(struct ksmbd_work *work)
 			goto out;
 		return 0;
 	case FSCTL_VALIDATE_NEGOTIATE_INFO:
-		if (conn->dialect < SMB30_PROT_ID) {
-			ret = -EOPNOTSUPP;
-			goto out;
-		}
-
 		/* MS-SMB2 3.3.5.15.12 ends the connection in these cases. */
 		if (conn->dialect == SMB311_PROT_ID ||
 		    le32_to_cpu(req->MaxOutputResponse) <
-- 
2.43.0

