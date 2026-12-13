Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178533;
	b=hU8DOChvgJ2UmrlShu5ME61z46kJVP479Q9FsOT4HJhlAeZDjqwrlxyK3HOXZVFggR2b
	 pRvd4MM8N9yHyuqjaJoDnamWZZDWh67yWouOeCGrX2i9g+IpRSM4HNoRYq7pPHA7NuDr6
	 FyrQzopKjtUxGu9Xt7A47TqWHWe/wNC806Z/WP76r3mkvwPe7K1OjVIMDhpsAFeAQ9p3o
	 7KSxfYVXeiHbYfHvMnlOuy1240JwiHaIci5Otfmed4erfEUljiL/ZzE/pa9EZmPLDF7S9
	 6ZPvBA2oUutPn5SI+IbPZbwLPZ1oHDP7Wdt+WEx/COV9AwK3IYGoeFPs+iPHisDIWCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178533;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bWcUlmGb5h6qLh0vy3sWXUC4HT073mudg9PHprm1wnY=;
	b=gLrMSFS9n52+2AKRkjIB1ue5RGT/jk8rBxhj1F2qqId2lv/q661R/tIpFdG9dMrz+Zfy
	 0irsj3opCQMxFXxel6QCbahKedubcWapGM5Q4xfSysRQmwPJDtbbBYTOt7FpUyukfFf5D
	 oTQcDY7S52oHFVxMqkOBpEizL9G5NmXx9DnKGXBrYcfBr8oQpE24qINwbP7rZzJhNJF27
	 w1YvhwFOK6cSOscn6odR9vkZuKX5UEyRQI29Cjn3Cdth96zg7zEgNi9gpygB1OJN1jkSF
	 9cknxz1QH+9/lEmPoYQ8N2c9gjP/4Zg6zwsWdSVPwZoza4iQ4F+tM3nyHMuhnm5xE7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=md8GYSlV;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25EDF60A262B;
	Sun, 13 Dec 2026 16:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25EDF60A262B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=md8GYSlV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=bWcUlmGb5h6qLh0vy3sWXUC4HT073mudg9PHprm1wnY=; b=md8GYSlVppilDoMHoodPTSMS9H
	s7oBFt0K6vTxLA5QnNSvvOaRKUsWJvM/dY9TLHnpu6/RJzcEOrJoXMgJ4T88squJ5ASWRpUUhNFsj
	QmQXiWKi25w7wuGUy8jD3hvQUMw4at4eDENBjClD4mIIwQ87mrCfvaHy/iqLxQXqnxLfBCz8DjwMu
	HCn516gK1YL2dLx4m4KYL34EiW1O+5qB73foCL+K8s6UpCmL1mn7qJfKsE02wCa6lW1IRIZ2EjHdi
	YQEwb0CJ7tdPEvceBJMPrj361OT6q96mqxew7LtUeUy9iM2+Sh6+plqtqVCwwb1FWKO8ls5q1fCGI
	Irn7ZSKg==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xcmEL-00000000PQ0-19u1;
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
Subject: [PATCH v5 01/12] netfs: Advance the iterator by what a synchronous unbuffered write sent
Date: Sun, 13 Dec 2026 13:15:09 -0300
Message-ID: <20261213161520.1603884-2-pc@manguebit.org>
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

