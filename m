Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006470;
	b=NS89d1sPYcmr28MUOGoweUVC9Q2Psl6XyXHNrqNkP4zCYoMwOJBU/vmgsy2pYQclFutL
	 3Bjxu9S6MAt4uL1k62tbLh0KN1+yxPgrCxprgYVtBlOJew9Abx15ZxDda5Spnml4LgA3v
	 m4hYiAFXkHXAkDDdS4rogQqR/WkXzETQ51iJXdqgE3ia6XGEyGCAML07gtZCYcCPBKMqe
	 dAEz3OIz/j7AOZ18NqAikD1k6N+YKty2hEdBhVoZCzpsG0kOdSxW/qJtO8ZAY3xK0JCnM
	 97TkGfgLhSnOJy1+xoQCcBxRw69wDEtAFYkz6rHm/dUhPx2VlW/tROmyG3cgiceEYwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006470;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SRuOSVz0Nf5Qlxtulq2oHAzSeg13HKooABR03dC9rBI=;
	b=aGLGaiOaKgFF1q03AjFEzea+Zt45posJye9a/SP8itWdomTyLMpWKBRO8AlVvs+KEiVM
	 8Nm6u64WHgfok8ynXopeubdZOnRztQHhhSaQzr4piXPDHVzAhkJR/U3aOEqbM8O3iD/of
	 Wew+k0JHnLBxsak3F9bYytdkbpIUeaw8c5Ein25quDgQIV0ObjOko9/UjxgzEdAvNZ+nk
	 Lcw1p/r4xjbj9Zc/LDvi9XNXZtp2S+WVQRGKzXjLijti2c8ODddtC/wpJe6Ie+k7ZnjCg
	 XaiL71Cs56JXPma8Y7HPjgni/28DBPgn1upX5FLkdQGRRzktnU/wYgFjwLi2R0/S2aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=s9Yx1ORc;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAAF3606A330;
	Fri, 11 Dec 2026 16:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAAF3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=s9Yx1ORc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=SRuOSVz0Nf5Qlxtulq2oHAzSeg13HKooABR03dC9rBI=; b=s9Yx1ORcKlho96ULk1y/UzYgqI
	qwtSYPm/zZpCs07ST4w5LsHtgzu0l+JsbXKKqphB9e+L2RJgEhvR24w9mR2UzjzVb8Z7vFm7fRW9l
	RBkPCAm0ZMphZh+dLKH0T5ksrKEOOnYN67PjEwmi5fXvZO/8lSb8Pi4M9Vp+TuHNwYztIcthxNvIE
	h7ZhRXjqmKdmLYbKO3tolh2Sj0gl1xp1xr1d5EgeEik/k83bORL4L4B81RHQiuUX6UFU0MFhjIDzv
	iVRiiLKr4qz3au/PQ64uasQXGQXQnZ0lH0EPJ6iH3ECXF+Ly0S/ekfIf0I22DApYiO8gy85Za2gyH
	sVzgW03Q==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xc3TF-00000000GKs-1yfS;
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
Subject: [PATCH v3 05/10] smb: client: send non-cached strict writes directly to the server
Date: Fri, 11 Dec 2026 13:27:38 -0300
Message-ID: <20261211162743.1077989-6-pc@manguebit.org>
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

Since the switch to netfslib, cifs_strict_writev() writes through the
page cache when the inode has no write oplock or lease, although the
comment above it still says the data must go to the server exactly as
written.  Writes to different parts of a folio then get merged or force
a flush of other dirty data, and writeback sends that data through any
open handle.  With mandatory byte-range locks held through other
handles, the server rejects those writes, so pwrite() and fsync() fail
with EIO or EACCES, and the dirty data is lost.

Use netfs_unbuffered_write_iter(), as before the switch, and keep
syncing O_SYNC and O_DSYNC writes.  When the write must be synced or the
cache invalidated, issue it on a synchronous copy of the kiocb, so that
aio and io_uring writes complete first.

Fixes: 3ee1a1fc3981 ("cifs: Cut over to using netfslib")
Reported-by: Rob Swindell <rob@synchro.net>
Closes: https://lore.kernel.org/linux-cifs/7a4fe014-a4c8-469c-83bf-17f3b8669920@synchro.net/
Cc: stable@vger.kernel.org
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
---
 fs/smb/client/file.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index e7ed1ad58f37..593c70dd4dc2 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -3608,7 +3608,9 @@ cifs_strict_writev(struct kiocb *iocb, struct iov_iter *from)
 	struct cifsFileInfo *cfile = (struct cifsFileInfo *)
 						iocb->ki_filp->private_data;
 	struct cifs_tcon *tcon = tlink_tcon(cfile->tlink);
+	struct kiocb sync_iocb;
 	ssize_t written;
+	bool cache_read;
 
 	written = cifs_get_writer(cinode);
 	if (written)
@@ -3631,9 +3633,19 @@ cifs_strict_writev(struct kiocb *iocb, struct iov_iter *from)
 	 * affected pages because it may cause a error with mandatory locks on
 	 * these pages but not on the region from pos to ppos+len-1.
 	 */
-	written = netfs_file_write_iter(iocb, from);
-	cifs_update_i_blocks_after_write(iocb, written);
-	if (CIFS_CACHE_READ(cinode)) {
+	cache_read = CIFS_CACHE_READ(cinode);
+	if (iocb_is_dsync(iocb) || cache_read) {
+		kiocb_clone(&sync_iocb, iocb, iocb->ki_filp);
+		written = netfs_unbuffered_write_iter(&sync_iocb, from);
+		iocb->ki_pos = sync_iocb.ki_pos;
+	} else {
+		written = netfs_unbuffered_write_iter(iocb, from);
+	}
+	if (written > 0) {
+		cifs_update_i_blocks_after_write(iocb, written);
+		written = generic_write_sync(iocb, written);
+	}
+	if (cache_read) {
 		/*
 		 * We have read level caching and we have just sent a write
 		 * request to the server thus making data in the cache stale.
-- 
2.56.1

