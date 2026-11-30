Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036458;
	b=jmQJNkzh33E0DPgenRBHL59hfbMuj2CQhaRfQso/BrKHVzf5mwL3Z6LLtDFGDTTNuTVJ
	 yvgsDMvxHl8J4dVWAKAxBUkR8VDLuW/6KTX+b0OXycUvsf9DReWoVDD2HzvdPVLr3gwIU
	 FlYPIw4MRpAUqzBzU+RNU5Z08Y32qUQjmr0TETD5n53j//p43DAeXwLgh4Sgy6ohELkv7
	 LoOywsd4GpW076RAKD+7oUw87S9YABhEyc6N053Jf1LS/yUmvxFsR3pxp+UeTlttJGpDx
	 fqZFOSU60p7VsBuhJtQ77BZ4tn6d3w0sErwUDomwwouCOP13H20UW+tAM3wxfEMtFsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036458;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vkCbmeDY3OCoNftf4u98/Adq4BZKcOWvxW2kTvxz2Ag=;
	b=i8E+M5IhpgxHm2NCq/hRJktSmc1GcBRUmzxvTNgxJZnnh6iibnNkWpsaUAzWSyXAl3Ul
	 sU7ujXLL+Nr4Osx9Y2WHz5SHyhdWZ3tSICIP9b4UhC3vuDvDESBq3V22OrJRDSD7485yS
	 nZ2CA8w091qSCiCzGBxYNZ/2Sk2fA28imGaapgB8xJq68QYVfFeqOBUf9skaBfH4LU/DY
	 DE9qJynFixiwg+7sUlQM38xqQJECgpzX883IF7Ark6H14eLcwTJTewGFgtFcLecPrUtgo
	 ZRlgQ5tp8ZV7Spnz3zAnEVvJZ7mPQjcZtiw7DWySM6NBQVDnse+6ASw4rrX+68M83tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=iGXvnVgO;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7078606A33B;
	Mon, 30 Nov 2026 11:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7078606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=iGXvnVgO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=vkCbmeDY3OCoNftf4u98/Adq4BZKcOWvxW2kTvxz2Ag=; b=iGXvnVgO96c7mdyR1Xr+7G8byp
	UG+YUBCliYzy4TQ0p1bdg1xYUC2gPmO25bkIB8fQlS4KeJsHw4LGGlbF5RQtvBPz/uhx/p/x7n/9g
	gAIf7cZ7d85MrEIszPYDFnbfd2ayHE5IngP8brl4WrdWS3qbn4LjuTtPVh8mjfjTahX1QH6BtX/ur
	KSL2Ny/8FZ6Hu+xAA5em+n/0VlG1HEQmOlscCzMyNmGzE/3Cgcnss169Yk8OkkDsCZAdIcVi5o9fN
	IwTzG/4bkUBn92cZNu17FkJRLJRsIwgkiZB5zNhHPxYiwY7kiLgdol6lKSG8rF0hioZL5oiBSkzET
	3PM4gMjnnvmnDRHjU1KWdSUmW1wwTWd6je9pxw2LbBg2QO+WC75Rq3IulENgsXwKjIBA/gQ4R0euy
	Kih0wyNgwo9mtXKxA7S+oSJbA70V3hCJFvl7Y12bIHtzn2ZhpCYUD86YaqcGiEWFhzTgjjwWM3bpj
	D1rDpWyJQDTGMT3j7dQrx4Xu;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xXz6H-000000026Ux-47Hu;
	Mon, 30 Nov 2026 10:59:14 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v4 18/19] smb: smbdirect: set the listen backlog before calling rdma_listen()
Date: Mon, 30 Nov 2026 11:56:05 +0100
Message-ID: <ea292966bb4a26d33f9025ae977d06e40f387c8c.1796036054.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796036054.git.metze@samba.org>
References: <cover.1796036054.git.metze@samba.org>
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

smbdirect_socket_listen() only set sc->listen.backlog after
rdma_listen() returned, but rdma_listen() already delivers connect
requests to smbdirect_listen_connect_request(). There a backlog of -1
becomes SIZE_MAX, so the backlog limit is not enforced.

For a wildcard address rdma_listen() listens on each device and can
fail for a later device after a connect request on an earlier one was
already queued. Then sc->listen.backlog stays at -1, so the cleanup
skips the pending and ready child sockets and
smbdirect_socket_release_destroy() frees the listener with kfree()
instead of kfree_rcu(), while smbdirect_listen_orphan_socket() of a
child may still dereference it under rcu_read_lock().

Set sc->listen.backlog before calling rdma_listen().

Fixes: dc691b91ad16 ("smb: smbdirect: introduce smbdirect_socket_{listen,accept}()")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-2d69ea06-22d7-411a-9dd0-04928cfb513e
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
 fs/smb/smbdirect/listen.c | 26 ++++++++++++++++----------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/fs/smb/smbdirect/listen.c b/fs/smb/smbdirect/listen.c
index e9c857edb4c5..30b730540e5f 100644
--- a/fs/smb/smbdirect/listen.c
+++ b/fs/smb/smbdirect/listen.c
@@ -122,6 +122,18 @@ int smbdirect_socket_listen(struct smbdirect_socket *sc, int backlog)
 	INIT_WORK(&sc->listen.purge_orphaned_work,
 		  smbdirect_listen_purge_orphaned_work);
 
+	/*
+	 * This is a value > 0, checked above,
+	 * so we are able to use sc->listen.backlog == -1,
+	 * as indication that the socket was never
+	 * a listener.
+	 *
+	 * It needs to be set before rdma_listen(),
+	 * which may already deliver connect requests,
+	 * even if it fails later for another device.
+	 */
+	sc->listen.backlog = backlog;
+
 	ret = rdma_listen(sc->rdma.cm_id, backlog);
 	if (ret) {
 		/*
@@ -137,8 +149,10 @@ int smbdirect_socket_listen(struct smbdirect_socket *sc, int backlog)
 		 * smbdirect_socket_destroy() calls rdma_destroy_id(),
 		 * via smbdirect_socket_release() of our caller,
 		 * which can't run while we are still here.
-		 * listen.backlog is still -1, so there are no
-		 * pending or ready child sockets to clean up either.
+		 * As listen.backlog is already set, this also
+		 * cleans up the pending and ready child sockets of
+		 * connect requests that arrived before rdma_listen()
+		 * failed.
 		 */
 		smbdirect_socket_schedule_cleanup_lvl(sc, SMBDIRECT_LOG_INFO, ret);
 		if (sc->rdma.cm_id->device)
@@ -156,14 +170,6 @@ int smbdirect_socket_listen(struct smbdirect_socket *sc, int backlog)
 		return ret;
 	}
 
-	/*
-	 * This is a value > 0, checked above,
-	 * so we are able to use sc->listen.backlog == -1,
-	 * as indication that the socket was never
-	 * a listener.
-	 */
-	sc->listen.backlog = backlog;
-
 	if (sc->rdma.cm_id->device)
 		smbdirect_log_rdma_event(sc, SMBDIRECT_LOG_INFO,
 			"listening on addr: %pISpsfc dev: %.*s\n",
-- 
2.43.0

