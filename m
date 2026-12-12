Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087977;
	b=Q7HtZE0lXYXjghvO5Gw6STLj5KTg0UQ11gwhCThIUaZA72B53hRI9xOosN8OXy/MT3aB
	 Y4ezipm4soyfprP0w/uCylslLgNtxfIDLfZR9AznT+yjZZpy8dAWZWrE/deRRyi218k0P
	 9ziTg15XneMl2L177j7mRoWUaoSLGieLIZ6CVdYeaqdlGot9+8DhTKvEip56ypYiwKzEu
	 pP/8QZYQKeMUCm1d0g5vXTZ8qtw5f7A67HRLt+XBlRzC5jRgMKOU6KwyKfrNLJO37mn3B
	 cuX7NZqnnZwc+hU2lIFUiSYj8OXuZKxvnbYqJ9hx3j47K0RXJQEt6hMVlTo34+n2gRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087977;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bWcUlmGb5h6qLh0vy3sWXUC4HT073mudg9PHprm1wnY=;
	b=EDAnGoqywCXMetXnQp45OYEVcvmjRjrEuEqzfKkhfv11xGMYv9+puSxQTCiFIHxV/bDj
	 UwSpTVH4Yi8Ga8CgGXmn51GEqsnsZCfsezxArfnRVHr0weLsI55dXjEoG4p9XxADv0ckB
	 JnLj5yEF0sKdr4+upffzvRO5/6lJlDCO8GWX4W9qYUnfXNYXgwFKXs+uC0DTU66GZ6pif
	 TNydp4IGdshso7p39LcOQgKo/7F5ZQHDlZlJHLcydVd4TfUl6rY+B0drRtKgJBprZ54U6
	 V2tZWHgUnvfIj1K3LeprsQpjtCkE5PyRr9D6mTojYCLr/BTg+MoWrRudbf/1p4v3o5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=edbCdPWU;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 100BB606A32C;
	Sat, 12 Dec 2026 15:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 100BB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=edbCdPWU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=bWcUlmGb5h6qLh0vy3sWXUC4HT073mudg9PHprm1wnY=; b=edbCdPWUZ4wU4dNnkosmKGUkJq
	WwNYIHPBIXLaDe5L9Iw9pUpVt5qsVwwJUeELwuJPIoLe8m8yxeWlzNI220IgNaI7PPJu7GKYfJNB2
	6jAewVvwLSSqkjMEjNR2JaJzLLbGb+zMKkgd079HkQ4ofXMIq9JUHAaQOAdxIVgNwiFdZq5/8rfOr
	UYoRbXKfLzPgihDefi9VlsZeVSSFu5wW1e02iUOCyBoM+kff/EUu/IRqhYixkxI8a/0gZVa2FKwHu
	m318V5Ub22TjRrrUWZVfTjoVDpxFSusZDf+9TrzvNLdAbIaf1Q/L6cgzeMNiP5gtQz5Sq5VhxTfbC
	H7FBk0JQ==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xcOfr-00000000KwN-0alC;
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
Subject: [PATCH v4 01/12] netfs: Advance the iterator by what a synchronous unbuffered write sent
Date: Sat, 12 Dec 2026 12:05:59 -0300
Message-ID: <20261212150610.1422288-2-pc@manguebit.org>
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

netfs_unbuffered_write_iter_locked() consumes the whole of a user
iterator up front and never advances a kernel one, so a short
synchronous write leaves the iterator out of step with the file
position.  No caller retries the remainder of such a write today, but
the following patches issue O_APPEND and cifs strict writes from aio and
io_uring synchronously, and io_uring would then resend the wrong data or
nothing at all.

Leave the iterator advanced by the amount written.

Fixes: 153a9961b551 ("netfs: Implement unbuffered/DIO write support")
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

