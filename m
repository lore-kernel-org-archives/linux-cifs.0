Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912695;
	b=VGbO/EdEsGSe6k5tVbZHr0jArEfiBWVOpXWxJNIIylHlLkQcwuLmKrzooJDAtiVVehIC
	 27E5kdCqDSs8dVGs5iUoFfMb65cgsX4KlvCK6eN/pZnek3nTo+YQSSd+PVaXZdAlk8C2X
	 wl9aoQwen66oiJFvQFUTNfw3KqRfotwPa0LEQ9UrHFqaZTTgpwcevSPUTMq/LB+jBFoKu
	 +QcRffGgtqZd2wmbst+/cMkPWCt2XadoERn7ZzNRoL/1+5rX0XbRYH8eDWMYQ7uCy137t
	 /Ir5mveHTahdlUkjjGipAp9ThTEU87cg5AMdyI1EmbFff5ZlJFzl1V5iObTvWU9zilA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912695;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i4kHxltWkoWxVd9uVq2QZTRo16PAVuNEcP72jWMcoYM=;
	b=K76Nv7oLCiglmbTpdUQlW0F34KJISdjVWS21PU6F02aRrKd2ImwyatP/Lp4J5ptQfVrt
	 jncDxzJHFkmyhIIE8Xf7MBH1TQvY6KS93RPd+bJYT0+2PhG++pHM/CsJe/e5V7tHzl9hn
	 mdGtEUjo8Nj9VBVndf5yeJFNXrr5p/AQe+B22LMZ13TjNUD0qLpvIBHTSRsKJ5OHs0Txh
	 QSvnPYvHXH4Fw5D2NFuCDogWvTG0ZmkgmG09fBahrIR3cODkx64CPsDQJe+PtslKovNfv
	 5JCdD8XSCViBsvgD/7paClKcXbSaP5qKmQm8z+u1J8rTtdddowBA0LnBny+UdlZ9fbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=phfJ+Cos;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D33C606A327;
	Thu, 10 Dec 2026 14:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D33C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=phfJ+Cos
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=i4kHxltWkoWxVd9uVq2QZTRo16PAVuNEcP72jWMcoYM=; b=phfJ+CosEEgYX3B7YLRjEp5rkW
	Vsz6rHAarFXzGOj7unFPgvuh/QIR6T7gQ/hfLwhlOyQ/BYhmWOEkxs/4KdUu2Z5j6wNKQrzUrOC6H
	SnFz4fMqGIWtzoiZJw5kcTGVFHX8Na86+0UhMbwFxYfLJ6tfZikG3mR2NWb+UA1HN3iIdTmL79WyX
	/UC1svb5Atsk/PxUxIZeq3BmT6oGNsHYz3+PTbAjSFtkvSUWSyp6TQmh/iCE7RW4kPtElKLUPBBBX
	neJJNFArD2ePqDMpmm+z8xG54Iy739XAkSeNL7E/lhsuV1pp7YbhkWO8M6xX4UgKj3Ih8KiPpHSp1
	jzGePeQQ==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xbf4j-000000009Wq-1Sxf;
	Thu, 10 Dec 2026 11:24:49 -0300
From: Paulo Alcantara <pc@manguebit.org>
To: linux-cifs@vger.kernel.org
Cc: David Howells <dhowells@redhat.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Rob Swindell <rob@synchro.net>,
	stable@vger.kernel.org
Subject: [PATCH 1/5] smb: client: send non-cached strict writes directly to the server
Date: Thu, 10 Dec 2026 11:24:44 -0300
Message-ID: <20261210142448.733335-2-pc@manguebit.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210142448.733335-1-pc@manguebit.org>
References: <20261210142448.733335-1-pc@manguebit.org>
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

Since the switch to netfslib, cifs_strict_writev() writes through the
page cache when the inode has no write oplock or lease, although the
comment above it still says the data must go to the server exactly as
written.  Writes to different parts of a folio then get merged or force
a flush of other dirty data, and writeback sends that data through any
open handle.  With mandatory byte-range locks held through other
handles, the server rejects those writes, so pwrite() and fsync() fail
with EIO or EACCES, and the dirty data is lost.

Use netfs_unbuffered_write_iter(), as before the switch, and keep
syncing O_SYNC and O_DSYNC writes.

Fixes: 3ee1a1fc3981 ("cifs: Cut over to using netfslib")
Reported-by: Rob Swindell <rob@synchro.net>
Closes: https://lore.kernel.org/linux-cifs/7a4fe014-a4c8-469c-83bf-17f3b8669920@synchro.net/
Cc: stable@vger.kernel.org
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
---
 fs/smb/client/file.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index e7ed1ad58f37..3ca9d976d5a1 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -3631,8 +3631,10 @@ cifs_strict_writev(struct kiocb *iocb, struct iov_iter *from)
 	 * affected pages because it may cause a error with mandatory locks on
 	 * these pages but not on the region from pos to ppos+len-1.
 	 */
-	written = netfs_file_write_iter(iocb, from);
+	written = netfs_unbuffered_write_iter(iocb, from);
 	cifs_update_i_blocks_after_write(iocb, written);
+	if (written > 0)
+		written = generic_write_sync(iocb, written);
 	if (CIFS_CACHE_READ(cinode)) {
 		/*
 		 * We have read level caching and we have just sent a write
-- 
2.56.1

