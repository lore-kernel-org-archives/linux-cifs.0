Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006469;
	b=5MfUcmjcS6ZTLrIRUMLE4JEjhPuvKznFNt5O/Uj3857DQAKJcK3B3LqbZIOfqU7QPyLT
	 cKKcpD08Nx5vFp2TrVBe3BkjWL7pqNfRnrTN/hySRcDvFk/DstZatqNR2gu0VYmlWtm6G
	 CbeW4YSynxU1VI873lYgLtDW/N46zYHuWIxoF0wcu9nSkMSUa5DcRPMbSZN8tWDLoeL+r
	 f8J8+V+2T3t6BeVoRD+8vU0RJ5MdMXWuO4h9K15TDny7/NEvgKFhV2yY6iDt6VrGO4pT/
	 y06PCeWNg5gtWpcBmeK565tAm1vqspcfVFmCSCRIS/P0B4BT3r2LUk0MV4sn96ovI7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006469;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s1m3LpUf3VeSh6KpWtzUtwCAD80NK2E2Bz5jP7hQx18=;
	b=X/aCWJbwGpb6CdPQgIwztdPP/m8ESMv5xn8v1oX39jklIZ78URPD94Kh9GUkL95Df1wa
	 2lUQYyGJWey8xBP3joQiTa9p2v06x4f7WCaOK2DOgDVp+HRZH4XQxh/OOPJJV5h0HpmAS
	 cAR+32mWfRjzgtR4kbUF+Wc2pdyKzVAbS1SgQexJfBZfOqEIWHFPPAbprKPgBqLz45SRy
	 Vzf7eW6IK28I72i16AfPBL/UPc/Ry5ELyp2oFUgXDOkedem+Kf0DrG9PHm79LdspmxeLM
	 rE/8YBcPKW2n3j/pkLbpBNwtGvTZd6VdKYeEkDq5+ol+xTZb9G2S/QBUN4cMLRxwheg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=JoXsNljN;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAAA2606A32E;
	Fri, 11 Dec 2026 16:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAAA2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=JoXsNljN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=s1m3LpUf3VeSh6KpWtzUtwCAD80NK2E2Bz5jP7hQx18=; b=JoXsNljNBlC4qW2XQYod5Z5vGi
	yNvY1DKF1LeN1XM/GM9Z4fsHYCXcZb2WuBti/pjSiF1heeB5NkNm3gBs8GbiFW8gD0Q8x/F7Bqeww
	y7ODcrNCGW6M8Dgw/u++hry0EXxQHXCCOd7VrodzuPYp7bmgXcICdjwoImw75kNos/x7fIbX/t5AG
	12wTSC8Ws1wdaXnVOvh1FG6cW5yfQGTn2v8vvwOk33C3c1a6nqrJVb9ifM/r4is4cKXoGPzOY8A2p
	gbDp962Y0lhInqshStAOxnfD/0F9iSAiIsMSb9547BA+9t7PvelMvQyDxlGSZbcScfoSv5Hi0HtCI
	pKDfeURg==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xc3TE-00000000GKd-1pnt;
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
Subject: [PATCH v3 02/10] netfs: Fix the range flushed and invalidated by unbuffered O_APPEND writes
Date: Fri, 11 Dec 2026 13:27:35 -0300
Message-ID: <20261211162743.1077989-3-pc@manguebit.org>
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

netfs_unbuffered_write_iter() samples the write position before
generic_write_checks() moves it to the end of the file for O_APPEND, so
it flushes and invalidates the pagecache at the caller's stale position
rather than where the data lands.

Sample the position again after the checks.

Fixes: 74e797d79cf1 ("mm: Provide a means of invalidation without using launder_folio")
Cc: stable@vger.kernel.org
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
---
 fs/netfs/direct_write.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/netfs/direct_write.c b/fs/netfs/direct_write.c
index 67e6a4ebc2fc..c980a473948c 100644
--- a/fs/netfs/direct_write.c
+++ b/fs/netfs/direct_write.c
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

