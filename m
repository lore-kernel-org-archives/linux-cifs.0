Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006469;
	b=Jvo+49LBfw8zjdT9pVCwIEZfn53/OD7TqVHmUa8m7Blt/ly8CJ3wBSRWtoTLCC1OSHb3
	 i8/2tiT8HdBAZyHP7ekCXthiJEWC5qjMIhuRSQbiPRw2SKsBtsYEqBenC+TgrfUj1AGOP
	 dOf7EPeFGydOmDFyZQ1u0jVBUFucnYwutrrRm2ypOTEys+bgRu3f3KCE0XVpW7KwfpJ2Z
	 3Qk8xN7d6RhY9Og7tR4eokog2ERMWP7lsB86ZdcbvnAs2W8jEfQNr4XFmcRByMQ9IV/sY
	 l+jeovm0+xEltBlPKj7fXhM/K5UpJaky0ewVW3vL8owOg/LXdnm6WdYpy6xUL5T3LZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006469;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3yuk3GidwNeLk/iZUU+GR/FJ+k/h2tr4qUDv4/TcrEA=;
	b=lUQgIb+FipVBgujFTetQhlbvaZe/Akd61r+tzfFQ1lS5ufSqj5+P5/UYbmf1UbKe8uBe
	 rdX2JbE6nNKvuRzfdr+UtnDX65upiqGve0mLz4aTzkE69YeXJSP2S1wGdMNHz5M3JY2eb
	 MF5u/H/y6sYTXcC72JMMubMaFLWOzrtyDlnShyqFePNRPR3XjOwYOsTC2KX1sCuoQZRK9
	 LqoIo0ic3RJPS0WHjK3WUjguRSJRhwSFmQoLvyOwRGB2Ul0eZPn7lxrSpaTbpThPvmqFZ
	 SiiCvqtNTrwP5hlxVxRDulwPaeXwdCc7eJwJ8h/H62X/l/HKwohKqHbZtuxcAzcpChA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b="WpOT6A/R";
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AABCA606A338;
	Fri, 11 Dec 2026 16:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AABCA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=WpOT6A/R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=3yuk3GidwNeLk/iZUU+GR/FJ+k/h2tr4qUDv4/TcrEA=; b=WpOT6A/Ry33upoHEwocAsqA324
	TOcCRHbbzmxr02zy4STMvcpI5q4uNgVO6t1C7DN9tKVgu1au7ffVPe4xIE9avoyjMl29qmlPNjnoM
	+fZFmoAt0e9FGQl0uprh/4X8LDe9nA94x4TTmY/sEXLVVjO+qF8Z5PAkVvi07oXmeXXEY4aEM6dS4
	Z9WhOGLHmV+sAadBMionXw1KpjxWRtvuIUsL3wSgvMAfyfOPT4Bf2b2W0YPFoa4Z4RnnoQleVQFWK
	+rFdgqXfOv4SVlHiG/5vhSQNfZQwOQPHN4dSQLxtacTHGVtQcdaV2/qhr1+JUokSjACGqv3+zxD5M
	IrACRNog==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xc3TE-00000000GKY-0Q1u;
	Fri, 11 Dec 2026 13:27:44 -0300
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
Subject: [PATCH v3 01/10] netfs: Advance the iterator by what a synchronous unbuffered write sent
Date: Fri, 11 Dec 2026 13:27:34 -0300
Message-ID: <20261211162743.1077989-2-pc@manguebit.org>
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

netfs_unbuffered_write_iter_locked() consumes the whole of a user
iterator up front and never advances a kernel one, so a short
synchronous write leaves the iterator out of step with the file
position.  No caller retries the remainder of such a write today, but
the following patches issue O_APPEND and cifs strict writes from aio and
io_uring synchronously, and io_uring would then resend the wrong data or
nothing at all.

Leave the iterator advanced by the amount written.

Cc: stable@vger.kernel.org
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
---
 fs/netfs/direct_write.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/netfs/direct_write.c b/fs/netfs/direct_write.c
index cc46b7d9321f..67e6a4ebc2fc 100644
--- a/fs/netfs/direct_write.c
+++ b/fs/netfs/direct_write.c
@@ -304,6 +304,12 @@ ssize_t netfs_unbuffered_write_iter_locked(struct kiocb *iocb, struct iov_iter *
 			ret = wreq->error;
 		}
 
+		n = umin(wreq->transferred, wreq->len);
+		if (user_backed_iter(iter))
+			iov_iter_revert(iter, wreq->len - n);
+		else
+			iov_iter_advance(iter, n);
+
 		netfs_put_request(wreq, netfs_rreq_trace_put_complete);
 	}
 
-- 
2.56.1

