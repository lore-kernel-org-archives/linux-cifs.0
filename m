Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087977;
	b=wbELi6c9qbS9Z/fSFZ/IGJY9XLBrONQdYFQtesFyBsoxBn4sCmkqYvJJ95qlMMaRQesa
	 5Ij+sdD4986nNFm3vfJ58lBcSEA81sKnKlFDeEx95ViFjwjFIzCKF53+Npb1iG5Eq2uE6
	 CV75LA4BWTfk7kM4wiqbpUcYgZaNq/gtgnnaR3+R8dbelhDvzNdVRwk4cTUH/rg0OYno8
	 nzP8TkrerligR/lbYufCY0AiXk2otBcjYrjTutFX33LRmo3CydQwYnDwTfFGNv1ohk7yf
	 69aT8y/TBHkgxscpC/OiD3ZfnuVd2LlOzuUgKilB/CzB7o4A2AZ0VnytVwjzdJWYS9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087977;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9N1qXTFeUQYtQXA1ayA69WZ0pOn0dBQV/KqeabUwlP0=;
	b=Hbywk+wQty2td7s7yIbxjOLPPIOWaR0XoGNF+jgPvHRg/ZQPvP0pzleJaQhLc9vtGB2s
	 w5ut+nAh8pYBtfVpAfSLz9nqP3vyCCXVzukRVueZ5Pt8ewAr4JWT/9oXmcDg2do0fHTax
	 XYhW9p3/lNwvT3WsLBe1NCg5whfDg9wdRgIp1lJQASILEIdC0UVLyluceQbQI+vJ3MUMm
	 lxrvV1zQYNSYCNM43advzVzzLM8ZDfihGtLXGr+yd1HXtOkJQnsTlUQwMy/mGmkWNyNpw
	 MCiiqRV7A+r3Ix5JzMbwCTbTrlgP6/1UYmvdKbyuY5IYE4kMhJQM1rXNalIT/SS2PIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=uQlKTzUD;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 100DF606A32D;
	Sat, 12 Dec 2026 15:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 100DF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=uQlKTzUD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=9N1qXTFeUQYtQXA1ayA69WZ0pOn0dBQV/KqeabUwlP0=; b=uQlKTzUDYltXSXmkRmeupRKjAH
	7JSPc4aHNVF9wRxXDFPC1z45Fi3nIdvGUlal6Ah/fycsSRBrzPOelBsJrgVb2oTYUUWi245BeQrWN
	uM6HWuZ0G+OmZxXTPD0tyJeDsL+nUZg/ddFdbMLe0YM0uveAdmdfiCyEJ8H0mRf4ZzLmqZIJ3rdad
	x6NRgoVliRXN6yJd3hLvXD/0YYhMtrLGwwE0EGg8G6reQWwvqRDTXHzDa/KIwWH6MbRBOdS8T3syc
	yCEuLpw9vDgUeziNrBTvTO9xVedIHeDMis0Kekr0l6esEX4zvz9VAtC1T8nXi8oTf+ZdYruxJ0oN6
	vdSFnwDw==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xcOfs-00000000Kwh-277b;
	Sat, 12 Dec 2026 12:06:12 -0300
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
Subject: [PATCH v4 05/12] netfs: Invalidate the pagecache after unbuffered writes too
Date: Sat, 12 Dec 2026 12:06:03 -0300
Message-ID: <20261212150610.1422288-6-pc@manguebit.org>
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

