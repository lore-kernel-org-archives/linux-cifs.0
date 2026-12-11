Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006469;
	b=OVnNQylXJ7+Ac7PwycMAZiXpoPihf0xHsDwnQOwjnQuj9qW7/o0c4AbyfUdVwQyqaSe6
	 seLpPGWrZ4Y5bhiigQPMuM8KvCaObN8vHjaBA7e4QRvDCLHNDlNWH4YEZfTfZ/tgyJMWg
	 8JG7caXhkFtR8pubZ+2mBbXUSoW0iWyPJq2kqzAyVhV2+GMQAFLbAaOVujdhkUK2b0Ft0
	 zP3rGFOy1IspxRs/5DZTG0e22XWfhl4EFGVVXD7IsgI+X8q89qRp7oWImbgFylyXKC3xL
	 x9Y+N2sJAjhaDj5b8JlmqTu6O4ftgMAqiRLFdK1G4gawwo0EfIOKocL95t17613x+/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006469;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sfXMieY2rNle9YfUyCmJQNwcwDKMd07idusCuN96lYs=;
	b=rqWnSReTXkhSbVyTA0TOkikqs9K3nSPk3MpYmbzeCqVQbfP6e1phdSdA1vpn/UqBkY3J
	 l8s5uM7uNG52WcqlkAMCiQEwmDzN5NRMaJAHaduFbeceY9HCIXMHuaF/zWBM4UOuPglCs
	 wCNBE+pE+o7AnB4ewc5kQZLov2RtKqsJSaNLJO+I+JvMGLoLujmvTOVLYZ0fYyVVKly+D
	 1h0kPZT3kX+/IvBO2zSGx/xhvBYNKdhJJGvvwaKncUIpRtbrQoDlrhQv3AJ9J98tuv0Da
	 4P9zsAS7uVp+yazJMMQuYxTWo8uzGJj9IEG6+qW3Ye4nf6h2QGJbUdVgLaZDxIhdy7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=E264R7je;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AABB7606A336;
	Fri, 11 Dec 2026 16:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AABB7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=E264R7je
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=sfXMieY2rNle9YfUyCmJQNwcwDKMd07idusCuN96lYs=; b=E264R7jegB5hym8zRumxDwYqmR
	SDtzpoQgCg1KEAylHe6Yy0+651k0ELr3SS7lhc5i1NX1VYPudWzSnRzPyJS6gGeq4bfxYWSd2sPme
	hvY0stTCNLhzj2WfYFoeD3spK+ee9HiNtzTA/Bqbym+TEatFiZ/auNIaTKyVSRkCGHEtOphSM2oqk
	JRz75PHZLWXAxio98EbqSklFUqzyYUBqOdMMY6J/IH/aQKIoKT3oxgv3WsBoDvaMV9CffoBarqqW6
	9xDEBPt0h8Gwjz2or1C9QtBharRI7E3Wg3MVlQgLFjCqWbx5EaGNUDiq+29ATSFIxSlGxgDY+NcPL
	PUEbSI5w==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xc3TF-00000000GKn-0ZD3;
	Fri, 11 Dec 2026 13:27:45 -0300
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
Subject: [PATCH v3 04/10] netfs: Invalidate the pagecache after unbuffered writes too
Date: Fri, 11 Dec 2026 13:27:37 -0300
Message-ID: <20261211162743.1077989-5-pc@manguebit.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211162743.1077989-1-pc@manguebit.org>
References: <20261211162743.1077989-1-pc@manguebit.org>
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
 fs/netfs/direct_write.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/fs/netfs/direct_write.c b/fs/netfs/direct_write.c
index 861e1c33b5b7..f27e34b3248a 100644
--- a/fs/netfs/direct_write.c
+++ b/fs/netfs/direct_write.c
@@ -24,13 +24,12 @@ static void netfs_unbuffered_write_done(struct netfs_io_request *wreq)
 	if (wreq->transferred)
 		netfs_update_i_size(ictx, &ictx->inode, wreq->start, wreq->transferred);
 
-	if (wreq->origin == NETFS_DIO_WRITE &&
-	    wreq->mapping->nrpages) {
+	if (wreq->transferred && wreq->mapping->nrpages) {
 		/* mmap may have got underfoot and we may now have folios
 		 * locally covering the region we just wrote.  Attempt to
 		 * discard the folios, but leave in place any modified locally.
-		 * ->write_iter() is prevented from interfering by the DIO
-		 * counter.
+		 * For DIO, ->write_iter() is prevented from interfering by the
+		 * DIO counter.
 		 */
 		pgoff_t first = wreq->start >> PAGE_SHIFT;
 		pgoff_t last = (wreq->start + wreq->transferred - 1) >> PAGE_SHIFT;
-- 
2.56.1

