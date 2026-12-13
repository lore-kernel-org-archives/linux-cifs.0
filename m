Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178534;
	b=5NZrY5CDNrgEDCj476GEuP1BnUxCJgm9Uhh4WC5dbqHcMhjrKWIw9VvxgnZZ8kTotK3B
	 WWBKERpqcdn4adOkt3x7eJARyVg+obi1TUB3Zhp/H2FmW4QeQDqkJldcMqgNG6apy7ik8
	 oY6m9mZmqx6Cystg0Z7REz712grHxmj1HVw4FtpZ2xsggq/EV0qhlWl+Vv7+uGnbuLGih
	 xFPj014TRVKki3ao6S80ZOo9p3Bx9iP69Biuq76N9hkc79Nr38wYklaL8QSREgsmiRv/0
	 qO3nZLfGI0Mve1/PPbKrvLyAKW5STTnVrQw1HrdNiGjXSWkbiNAsx6+X/qbDp+xosLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178534;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9N1qXTFeUQYtQXA1ayA69WZ0pOn0dBQV/KqeabUwlP0=;
	b=1wRsjgLEm/ttIICQj2vLeUdi5f5GHtIMgDXmC+7naWkmhziOZGa3vhvG4VMqdc7kvnCq
	 uUnH8yqzrHFB0Fs+ac2hhoiEhueXwdfoaAUipDz3Auu/qJvEQeGvdgYr/ngmDGjai5bLR
	 xUIBmL0xuUuW/FBW2OGwlYOZwpUmU8L4kj8S421tHQFrlYVgRGY7TGUKcH7rdfPgwupjJ
	 wMBOLhWUD/v27Urs530J1SN9eJ37HB0TFRMLxLm1heXv+/dNthhY8LZnLmP7Gu5kOFJot
	 6PbsqErC5+GmKrw88aJcAX1SHGbL++sMSSGKqT/Ouko08jCKWQ1gZxXd3WTavm/lRMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b="OzD6xx/1";
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25F2260A2631;
	Sun, 13 Dec 2026 16:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25F2260A2631
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=OzD6xx/1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=9N1qXTFeUQYtQXA1ayA69WZ0pOn0dBQV/KqeabUwlP0=; b=OzD6xx/1GzDfubHezERvDXTMsC
	zWW12dJkJD5cJ3doX1SHa8YMcSA+fiHcyeGnOoH+PQCEdwC+wm0KIpMazWAw4QYlEtd4qBWjb7mSL
	byESVo8Vw46918QNcqmcBMsoYK3n7fP9yRS7O15mytEei3yOjG0X1sZQ3TYE0PtgTDg/03w3shA5z
	gDCw1Qzmx0i4UWX7YqfXPetyfGIexs2QUvnwCaoiXmtfZJBFTvDiKaSzP61HA4eEZAAjaTA69aFe9
	OcO4QP6m4b6BhDbIAdfbeXmD3kPUj94souGMP9UNsSi41PD5FJ/vnwYBn8efj13w+6FzDFzYzW6Co
	i5v23mCg==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xcmEM-00000000PQK-2myJ;
	Sun, 13 Dec 2026 13:15:22 -0300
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
Subject: [PATCH v5 05/12] netfs: Invalidate the pagecache after unbuffered writes too
Date: Sun, 13 Dec 2026 13:15:13 -0300
Message-ID: <20261213161520.1603884-6-pc@manguebit.org>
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

Only O_DIRECT writes discard the folios that mmap may have brought in
over the range while the write was in flight.  An unbuffered write
without O_DIRECT leaves them in place, and they keep showing the old
data.

Do it for every unbuffered write, and only when something was written,
as the range is otherwise bogus.

Fixes: 153a9961b551 ("netfs: Implement unbuffered/DIO write support")
Cc: stable@vger.kernel.org
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
---
 fs/netfs/direct_write.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/fs/netfs/direct_write.c b/fs/netfs/direct_write.c
index 61bbd0df78ec..d289fdc34fe5 100644
--- a/fs/netfs/direct_write.c
+++ b/fs/netfs/direct_write.c
@@ -24,8 +24,7 @@ static void netfs_unbuffered_write_done(struct netfs_io_request *wreq)
 	if (wreq->transferred)
 		netfs_update_i_size(ictx, &ictx->inode, wreq->start, wreq->transferred);
 
-	if (wreq->origin == NETFS_DIO_WRITE &&
-	    wreq->mapping->nrpages) {
+	if (wreq->transferred && wreq->mapping->nrpages) {
 		/* mmap may have got underfoot and we may now have folios
 		 * locally covering the region we just wrote.  Attempt to
 		 * discard the folios, but leave in place any modified locally.
-- 
2.56.1

