Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087978;
	b=JeCgxIi+JbhE1YYFvY7TqJC3hTWEJYK3V/G2LAzeflwIFFGw9lAkT/wHi8IdbV5M7wty
	 0sqEnRyqw8/yEq2L4AovvI3UDjnZ5EkJORmZ821L+cGd1/fkhWu4Z8yDws6AAiufwrUhU
	 /HhBxTw3a2N9sZIgWdZG8ITVGFgoDVRtUNw31xfky07SJYNVlYWixN7HjDkGB/W8+vg7W
	 tsP67gO86fby0E5UzeRtaAKX5TTo2NohijXFtm0wdqkKIL5DT3RMb5OjWTgI+qn5WPc3W
	 QsDAaDMRN1gBvsfHpYd8H1sL+Ar/pvKHJWs6IUoY1SGV+Wl374p/2mb7lNJrgGMWIfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087978;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KInn96dgFvd5I9caqWYI2y/xBzKlYe8QZkPPLEMbfM8=;
	b=zeP3z35m/S22nXSP9bK6e1fTBAUFTwPnFhLfJOS/fM5NDuVGu+hE3FBaHCdDbNCedTrN
	 mm0TN9As+aG+UCPUHana7qpBWPnK8cWXsqWonORKqSc0RHG4dydumqXzNlX7z72KmjvBI
	 iTriGwpqDzJu5krMAedngts7VGngjkA0P3OjhZfFaV84x9Dps5r3tqkcidmzmAhC7pkdZ
	 vxDa4HaVfNqQ4RnIgoJ0n1OQKz64C08cplkjA1G40/iywkKo/BIU/wkA+9JK1j2eqgAHF
	 xuvaqKFy3nMNHbpPX+PcTker9aRgK0gJj1nlP1dB7zQRUZ7O7dVlbb1lopad7in2jkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=o4xDSXYn;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FF54606A325;
	Sat, 12 Dec 2026 15:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FF54606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=o4xDSXYn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=KInn96dgFvd5I9caqWYI2y/xBzKlYe8QZkPPLEMbfM8=; b=o4xDSXYnsGQUU4D7T0AeKjz12U
	urCDEBr6ltX7k3pHG4nTVzth2d8pfHKajv/QfPgXvNpa57z1QAZMXG04jQjYCR+7NXQQDbJwfGc4K
	ly0bauPeylpk0uTJsBhH/qt4Xqbeki6wqQwPYoJ83XOtEgXUkdYbNoaaBGvbvzH9lapgeIebinpFV
	JwmTHxkAUTbDmwzaY+oJ9UtnqTE/oCxWvtHWB3+zylZK3NtylvWskAElNRfOU9+qMYqEYLN1U4DZv
	pNZL9yhFUfawrJCsmsek1gIas0ALmf/BCREsG8ltajL1pbwWUDM2crr87xJsX1Jut2haKlUpn4kZn
	jvRRs9aQ==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xcOfr-00000000KwS-2215;
	Sat, 12 Dec 2026 12:06:11 -0300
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
Subject: [PATCH v4 02/12] netfs: Fix the range flushed and invalidated by unbuffered O_APPEND writes
Date: Sat, 12 Dec 2026 12:06:00 -0300
Message-ID: <20261212150610.1422288-3-pc@manguebit.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212150610.1422288-1-pc@manguebit.org>
References: <20261212150610.1422288-1-pc@manguebit.org>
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

