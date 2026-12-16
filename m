Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446300;
	b=rRwXyJ3Mt0Q6Xs3YPHnqyFSi+Xv4Pej6YRdyFsoxLvPEIz2ihYMm7Oq6UdwJ8nVuDvAx
	 6l5B7q8YLlIDzL039rvg5q3Q/3ZAn0wdC+qWyd+QRVCT8qEniaXi5OkXmpnyuzui4UljV
	 dxSrNQKp8Om0TJlE4EMcz3MmpYI84iRSLShkV5mY8Cyc0Ju3I8HVIEKSmTP/i+Pta1ern
	 +qUH0bp1PoWvsMXXEjCyGge7g2qEvM36JlQR0LuLH2xLuJCWlhhascAxucelFiwrjS4hq
	 z6IPQS+9tEn104dVHch6cSOJgVJ7fbZvLBGAt10lspMpHeq797RfpoeBbibMbParHig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xhUD+ThKo0xEEhLRaamUUyR/kIrzae5pNvUf5qWvy9Q=;
	b=XlFvN1j9kAQ+bp8scZ7kGjAKiO+Vq/MeyhVhzhjASb7a44zlyXA/gKkpphaiDiTt5Vir
	 k/51X1TgXUAzotv6NUNXgGhN1qOjjMrB0eHCn1KBRbos220ympRNWWLrTWfo3iWhzfvXk
	 Deq4gZYebnVmtFdlcfDc8N/ByCKxt63oHO/xeyHVjmii/JYoSPauBil384ayu4pi18Mky
	 m0EMVDvQCBAtljJYxVDH2JjWP04MLPIH8XOg91CL4yi4Wa8lxvrWHiy5GBGvP+KceG/5H
	 xqwlgg4RAx6bwhL31gDkwBavsfK3MZol4R0Xhzzgnze6PI53AuOhvfjqpriNAnfg+Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B010JLFj;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24B01606A320
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 18:38:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24B01606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B010JLFj
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-5604077255bso10204441cf.0
        for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 10:38:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797446299; x=1798051099; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xhUD+ThKo0xEEhLRaamUUyR/kIrzae5pNvUf5qWvy9Q=;
        b=B010JLFj3cXzt4rrGaNGgzmo55E5YspOZxsyyxOB5AWmD5/Kg2sBJxkpBN2cHS8ILT
         Rc92F/qEBtTKohHzmpeo+6beIbREama4u+2gCBBfRc+RrLaEy0wX3dNEPYrzODqBHPw4
         upwOsMtSnUTPZ/XP1T3NxVC5ftqiKP99JTKo1MmAuan74FFLmt7ET6NZNQsnltoVrujn
         5XgQQsUsZTtyPJrO37FC1cF1Y+BeliSK6cL0/S1/XV4nTqhDD/rbCkX0XAgqi5lxH+tm
         QyBxRbCGtGHY5l8p50EntfStm+ovPJhknero4xmaSQSvspfHtiTEddXmihgBvCm/QlQV
         zZKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446299; x=1798051099;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xhUD+ThKo0xEEhLRaamUUyR/kIrzae5pNvUf5qWvy9Q=;
        b=27TLl5u4gGBK8NFo76yIiNI+rIHdUPQL7l4AvIDD2rWurJk+n33j+9g8qa9rL99CQC
         Efem9lTpB2suODwIjcwukWUtHXLMnRMik3QCg+0pBeBlR4eyusR6OCIuxa2PBpXyFRUn
         c0tbfs/XGXnY7h7R/tSrUcnyNu1T4nFakaQLT20gwB1B/BtdwAEThHwUts5ajbHmS7i3
         DIXisuU8tmrUDHRSb0F2zdiwWdL2PeE2BEw133xRf7tHYKpGEdUTnLsSicTP+6t5oJTv
         6QWArYHdOhYIFOSpTCTCXqwBVhBqe/VbisvhgwO+H+VVArIoPi/lKHOXAxbp2Q4wZetH
         q6CA==
X-Forwarded-Encrypted: i=1; AL+hErHRFiSGxD3gzuDjfu6FUOVEKLkAcjt6bnzilxIcjnvmfLT7AfnjwQ78/dnQ/XlrgEWBEiPAqwhH/zy7@vger.kernel.org
X-Gm-Message-State: AB4q+uFFC6bdI6qJOosiNBxWXc21NHxFIXV13gJgnNjNc43a1CothdMX
	KJ9LvT3EzKei0++qclrH+NerbkKz9+X3hlZuY31IdRoqu7aJIfEJuk4+
X-Gm-Gg: AZFdTZetnZammRF1+wFZyjvs2iHkCYRib4gYksVme42xWCq8HG12R174xnJR741XQ/Y
	wAn7FR1+9EZovepyViw0uVGUMpex1MxV5gB+BohQ4nuqWj6418kE3Cfl8jew0DZ6R9Sg6XboCPM
	qVQfh224aeDD7/Ek/AK6zz9mvbNRTzqawS3yZKN749pU0UjGjrhbq64mY7ao3ZAFZ14CBv8k49U
	0GTyEaBN+pkBZdC5ir4m5pcjiGZIpWaUy6BIOFq57849e0Z5k8Y9uDLDhTlkZMIUwAoANkOEF3b
	9PQIuZIeaiMWgzFiJ4JGn+oJauLLTfOuaQry+5fTmENJEZXr705gj2d2qj+SSU3vHE2cbQz6HOz
	W6Na+z0xRN9b47wib5lS6fxqMtrT38T/pdBhPQpoJbzvf12D9McU3YUyN9zmTsP0e72TRUVEsAP
	GKpu98tTw7l0e5PnHh+f+b1BKgL3v7O78rqKC7pP6FqM4cxslR73aSpK0ZcSwA0afsz3mYfCJ/P
	FRS1HCMa2sRx0lyPHBoLpb9OROqHBnhaYQZin37qj09Xh65qsmqABW+qQCUBtf4uLBuVP31yxuS
	tvdaIBOqYlVOyVH9uedmZvvNZY6ajbFZBUGDDITEGQuZPmRnMQvR18w0
X-Received: by 2002:ac8:4f53:0:b0:55e:b00b:5cd5 with SMTP id d75a77b69052e-5604004bc1fmr35683321cf.75.1797446299046;
        Wed, 16 Dec 2026 10:38:19 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id d75a77b69052e-5603e09dd98sm25133811cf.10.2026.12.16.10.38.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 10:38:18 -0800 (PST)
From: <petegeeg@gmail.com>
To: "Paulo Alcantara" <pc@manguebit.org>,
 "Namjae Jeon" <linkinjeon@kernel.org>
Cc: "Ronnie Sahlberg" <ronniesahlberg@gmail.com>,
 "Shyam Prasad N" <sprasad@microsoft.com>, "Tom Talpey" <tom@talpey.com>,
 "Bharath SM" <bharathsm@microsoft.com>, <linux-cifs@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: [PATCH v5 0/2] smb: client: fix stale splice reads and dropped batch oplocks
Date: Wed, 16 Dec 2026 12:46:01 -0500
Message-ID: <20261216174601.c6c1e20446e2757b@gmail.com>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On SMB2.1+ mounts with forcemandatorylock, batch oplocks and NOCHANGE
reopens are misclassified as read-only, so I/O goes uncached. Patch 1
fixes this. On strict-cache mounts, splice(2) on a file with no read
lease or oplock returns stale data or stops at a stale file size. With
forcemandatorylock, it also ignores other owners' byte-range locks.
Patch 2 adds a strict splice_read.

This replaces v1-v4 [1][2][3][4]. Please do not apply them, especially
v4 1/3. It flushed dirty MAP_SHARED pages when releasing a writable
handle. Calling filemap_flush() in cifs_close() can stall
delayed_fput_work and exiting tasks or hang disconnected SMB1 hard
mounts.

Dirty MAP_SHARED writes can still be lost on close. Later writeback
finds no writable handle and fails with -EBADF. If a follow-up offloads
close-time writeback, should a plain umount on a dead hard mount keep
the strict hard-mount wait, as cifs_kill_sb() and NFS do, or abort
after a bounded per-superblock window?

Changes since v4 [4]:
- Drop v4 1/3. Patch 1 (was 2/3) is unchanged.
- Patch 2 (was 3/3): re-check CIFS_CACHE_READ() after taking
  netfs_start_io_read() and cinode->lock_sem. Document the zero-copy
  trade-off of copy_splice_read() and limit Cc: stable to 6.10+.

This is based on cifs-next commit 46468e30a3c0 ("smb: client: apply
traditional oplock breaks on SMB3 connections"). Patch 2 does not depend
on the cifs-fixes patch "smb: client: compare lock owners in byte-range
lock conflict checks". If that patch lands first, the new
cifs_find_lock_conflict() call needs a NULL owner, matching
cifs_strict_readv() in cifs-fixes.

I build-tested each patch on arm64 allmodconfig with W=1 (no new
warnings). Before dropping v4 1/3, I build-tested these patches on
x86_64 and m68k and runtime-tested them on arm64 with lockdep enabled.
Runtime tests used ksmbd only, not Samba or Windows. A reproducer is
available on request.

Found, written, and tested with AI assistance.

[1] https://lore.kernel.org/linux-cifs/20261213022640.22ab5b4477977644@gmail.com/
[2] https://lore.kernel.org/linux-cifs/20261213210826.8512c0d642c0a504@gmail.com/
[3] https://lore.kernel.org/linux-cifs/20261214012955.5b695b3a296140d3@gmail.com/
[4] https://lore.kernel.org/linux-cifs/20261216061041.be6eb077c79257af@gmail.com/

Peter Graham (2):
  smb: client: do not treat batch oplock or NOCHANGE as read-only
  smb: client: check read caching and mandatory locks in strict
    splice_read

 fs/smb/client/cifsfs.c  |  4 ++--
 fs/smb/client/cifsfs.h  |  3 +++
 fs/smb/client/file.c    | 46 +++++++++++++++++++++++++++++++++++++++++
 fs/smb/client/smb2ops.c |  5 +++++
 4 files changed, 56 insertions(+), 2 deletions(-)


base-commit: 46468e30a3c0346d29e11f4967bdb0273ac4c6c3
-- 
2.53.0
