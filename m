Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935936;
	b=pyYHY/JbSSlkrXQNVcQCwz5tJNScdNXAPnGWc/Z5ECdtuFsscOYJQC71c3O7KJjySLft
	 uSAodbVkngmCG/VGmqGz5R6D2KB4o8q5QcJe7KrezmqZOOM6fTYJjsv+9ws4fIQui9drF
	 9H8PxGnv95aiSBTroKG5lJWxtlI34byJLPOfbJqd5l01tS60XAJMBr/3F7K6i+XISYnnP
	 QljbNDPy9LUZeuBtMkhEryX4HiIfV27F7LPNzeHV7MC7RxLLZVAgux1tvm//yu6ewDDN7
	 5DRmuvSAOhuntfKQOe9fBNKSYkS4R8bl4/v1uUuRyUArnc8l2tA6LbtuR6Ya7RT2fVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935936;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YqKdbnIYpQZd+FvA8Ow5wuIPpUufKf/1ZI6juFYbRb4=;
	b=ECJ2OTjx9zDWwQje6c41WmmmSW+z4UBWIcWEROwv1BKIwu2GPwSQSEvVgqFYjfj2vdv8
	 zY/CvgZPuyUcM+p8iHM+sTXPkyBBrV/kterXLnss4C953b+KQTPisnMa7JSiQnLPMrDoL
	 E8YvlwoIJrT6/HhsUYlx/SFbVdv3cH1+AoXBOjSyO1lsa5veqSYNE1LsVqQuZvf747ytf
	 oiXi8uyyLijZM/dWc4B+Aku2wMUvsQQPp4DHTuG19bncPOqB++C62ZfpNLccIJAf8fA7J
	 0j+YajKtJLRWYrHBlN+gzTofPCHJJy3QjHRSlOsPzMEO56Pmx0VGHtpxHAtQbNx+csQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=YBmQPsSl;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A90C9606A327;
	Thu, 10 Dec 2026 20:52:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A90C9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=YBmQPsSl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=YqKdbnIYpQZd+FvA8Ow5wuIPpUufKf/1ZI6juFYbRb4=; b=YBmQPsSlj8UP9EXm2ej4hTTrhk
	gkzK4rqx4f7/SKKwXa2JvGGinIATVZ5TL2yGs9p15NFO3MCXn+uqxTiLmK6R06vsfaUkZCuefWWTY
	ae05fUPfv7MJ+iD15p+JicsGSAbk6ESRoKGtWFS64PQxLZ4fvMjkuYTt8YK880d2+GLYpBmcntJdl
	fc2jyECrHd+poFmxfiZDVQiKGBR/TSNt8tsY+qWTa++rbb+t/HEtkGs4mKP7CLXKtwgi3DeUOepbN
	swMjUJXZ9fKRPqbS1gyqfSx0WMK7fnRpSn7Gf/P7Rl52gN1ryVpBQEAHaPZNMXQFrv5fdMje3mdGl
	5ZgAZonw==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xbl7V-00000000BET-04qk;
	Thu, 10 Dec 2026 17:52:05 -0300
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
Subject: [PATCH v2 1/5] smb: client: send non-cached strict writes directly to the server
Date: Thu, 10 Dec 2026 17:52:00 -0300
Message-ID: <20261210205204.811155-2-pc@manguebit.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210205204.811155-1-pc@manguebit.org>
References: <20261210205204.811155-1-pc@manguebit.org>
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
syncing O_SYNC and O_DSYNC writes.  Issue it on a synchronous copy of
the kiocb, so that aio and io_uring writes also complete before the sync
and the cache invalidation.

Fixes: 3ee1a1fc3981 ("cifs: Cut over to using netfslib")
Reported-by: Rob Swindell <rob@synchro.net>
Closes: https://lore.kernel.org/linux-cifs/7a4fe014-a4c8-469c-83bf-17f3b8669920@synchro.net/
Cc: stable@vger.kernel.org
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
---
 fs/smb/client/file.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index e7ed1ad58f37..3ccf7716eec4 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -3608,6 +3608,7 @@ cifs_strict_writev(struct kiocb *iocb, struct iov_iter *from)
 	struct cifsFileInfo *cfile = (struct cifsFileInfo *)
 						iocb->ki_filp->private_data;
 	struct cifs_tcon *tcon = tlink_tcon(cfile->tlink);
+	struct kiocb sync_iocb;
 	ssize_t written;
 
 	written = cifs_get_writer(cinode);
@@ -3631,8 +3632,12 @@ cifs_strict_writev(struct kiocb *iocb, struct iov_iter *from)
 	 * affected pages because it may cause a error with mandatory locks on
 	 * these pages but not on the region from pos to ppos+len-1.
 	 */
-	written = netfs_file_write_iter(iocb, from);
+	kiocb_clone(&sync_iocb, iocb, iocb->ki_filp);
+	written = netfs_unbuffered_write_iter(&sync_iocb, from);
+	iocb->ki_pos = sync_iocb.ki_pos;
 	cifs_update_i_blocks_after_write(iocb, written);
+	if (written > 0)
+		written = generic_write_sync(iocb, written);
 	if (CIFS_CACHE_READ(cinode)) {
 		/*
 		 * We have read level caching and we have just sent a write
-- 
2.56.1

