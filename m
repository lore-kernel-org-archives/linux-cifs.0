Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178533;
	b=vxXQNGRPZrXKEIX/5zLOW/sLoos8z9tT63+w5QjQvbYN9dR+EwTrvhl1mWrTmNsyxvBL
	 Xv6hd10SgeUYIbWQR1BqTO+6lYzXOykrhO+19xL5AO9NDbNYMBwegEvRhMGpypX9THYUj
	 OSBXSqxeuJM/7KY+Gg3d1fr1MzwPDbAFxvw/PG6fChex+JVvqOwmI4yVFbET6Ost99Qkt
	 k//u77DjMwuxgZeEvp1seC83ixa0VG1IqFlzkV/jfCYN461/daATtH5+xjuYn9cSZxRYT
	 ZdyE3mBJiZJwD6Qoid1kIka/FWc/QZltTdbCG5REr5PwWMn80jO4mBDJTIx0DSD/7sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178533;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KInn96dgFvd5I9caqWYI2y/xBzKlYe8QZkPPLEMbfM8=;
	b=qYx9jD8svj0wceDYqT0K5rbmb2IUaJExnE23PRyUZIgDDrmM6Qle0jlnhlgMsfK5IuPu
	 pCuHWKepIp6+oXmMUHA3hkx+hOqjAKJMwrtdDWbJXqkOcA/vCEmD4EEQmUCBvSGpIIGtu
	 8sTkfzL/2q9k1JgS082Q5z66JKs37brbr5rQEPq+e2ESUVTlI42pe1JZJyzr1xMG7B+Ls
	 Sa+cmgAQgxEr/DQJu3V1KyDgw0H5N6t3HnTmsknpP+Lj3/P0Wx3I1RTsZMPFFcQvB/Gip
	 BLGj8kLajNtBdFG5R1E2TIsOsO6E22kJWBwwug38r5G0ZBvhwg/9vqoCld3F+V6SyKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=hRE7Tw6g;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E53606A6A1;
	Sun, 13 Dec 2026 16:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25E53606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=hRE7Tw6g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=KInn96dgFvd5I9caqWYI2y/xBzKlYe8QZkPPLEMbfM8=; b=hRE7Tw6gjbEvAR0EqANoXwOlg4
	+77r+R+AFuOf3+K7fkWE73BArU4gZR3Lf1KWYkZ1xIDXJDM/747D9SVRHmysNrRvpwygP312CwP25
	qbmXXjdji9IBM0kC5PLfbGmBdVXhEgxTWnJc68uM+LxLCPRiy11aGyUI23Td3wVNOgfw7VbwUyIiL
	S0Mi4kRxZOItI5wYohGyYIMlwV0PMJJVDkDsCp+3ESLZV3mHCwgbQWsKq+93LR771ySetLZeFX9y0
	Bl23Jzq2Eeki7AfHKFNHDdyShxCkJ1eF6ECMAnkmRSXtZf1rTEDxaKZvjV2alVP8Bivb2haNDMxfu
	5SSFIrGw==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xcmEL-00000000PQ5-2cCx;
	Sun, 13 Dec 2026 13:15:21 -0300
From: Paulo Alcantara <pc@manguebit.org>
To: linux-cifs@vger.kernel.org,
	netfs@lists.linux.dev
Cc: David Howells <dhowells@redhat.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Rob Swindell <rob@synchro.net>,
	stable@vger.kernel.org
Subject: [PATCH v5 02/12] netfs: Fix the range flushed and invalidated by unbuffered O_APPEND writes
Date: Sun, 13 Dec 2026 13:15:10 -0300
Message-ID: <20261213161520.1603884-3-pc@manguebit.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213161520.1603884-1-pc@manguebit.org>
References: <20261213161520.1603884-1-pc@manguebit.org>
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

netfs_unbuffered_write_iter() samples the write position before
generic_write_checks() moves it to the end of the file for O_APPEND, so
it flushes and invalidates the pagecache at the caller's stale position
rather than where the data lands.

Sample the position again after the checks.

Fixes: 74e797d79cf1 ("mm: Provide a means of invalidation without using launder_folio")
Cc: stable@vger.kernel.org
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
---
 fs/netfs/direct_write.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/netfs/direct_write.c b/fs/netfs/direct_write.c
index 67e6a4ebc2fc..6e696b55d12c 100644
--- a/fs/netfs/direct_write.c
+++ b/fs/netfs/direct_write.c
@@ -343,7 +343,7 @@ ssize_t netfs_unbuffered_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	struct netfs_inode *ictx = netfs_inode(inode);
 	ssize_t ret;
 	uoff_t pos = iocb->ki_pos;
-	uoff_t end = pos + iov_iter_count(from) - 1;
+	uoff_t end;
 
 	_enter("%llx,%zx,%llx", pos, iov_iter_count(from), i_size_read(inode));
 
@@ -359,6 +359,8 @@ ssize_t netfs_unbuffered_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	ret = generic_write_checks(iocb, from);
 	if (ret <= 0)
 		goto out;
+	pos = iocb->ki_pos;
+	end = pos + iov_iter_count(from) - 1;
 	ret = file_remove_privs(file);
 	if (ret < 0)
 		goto out;
-- 
2.56.1

