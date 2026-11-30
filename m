Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077914;
	b=w7O3Yf6bmQCz7h/dlQuKw+U0mySMcXUmx2wxA/YodhHxlI5ru/4GK3A8M0cywPLExHmN
	 Sb6CpWKYwOH4rEjKLn2NRoem0eg3RTJkQ6BIeijSizmgPE3/NVoteMwt7Awbhydwql5rt
	 AJSDJ0cIvqMKS+DlqbR0iuZJlfF+Mp6+C477ITEFyg8waEkrfrkZmV1RiqW7rXJ5FU66R
	 UEcStRBkoeNJQML7P5a49SzZf22/jFIDQKQW9KtZLYrf3Ha8M4fHWr9AtaFyURZqU8uSs
	 6IFkoqIz0CEGHD7F9k9GPPypTDQ9LG65O+JjSt0h4iOdeBgJpH776HGTf6qmluA7j0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077914;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vkCbmeDY3OCoNftf4u98/Adq4BZKcOWvxW2kTvxz2Ag=;
	b=mSEbiG2XPdlcbhh2vOVoM30lShoKVdggC+BZy3l3OvY7bjC6LANsfe1KJRqmGe+d+ejL
	 0+Qicydk/+xHW1Omj3mQTqPbz4B+40LvF/UnjYL7/jutu8RhrxGWhQroUPWUF3v10bTOk
	 HBLhzY8+jIra+NELD5QY95E/4xyTtkhFlM5EvX8NvEan+pw/s2kyjloNyEUWCTp6Bw5Fk
	 mFPFTj0SAP51R7e713qopPMWRZd2ucfu3/kKawH0F5pzw6bxeF3iqru4y5jFAz+39fGLp
	 mtiWgUkKD5eBX7QeANUL5n3+ZSXvXckXLZLnO6fhXOb+MWtyI4VY95wq/b6iP2EoBQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=3Thzk6dK;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5388606A31A;
	Mon, 30 Nov 2026 22:31:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5388606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=3Thzk6dK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=vkCbmeDY3OCoNftf4u98/Adq4BZKcOWvxW2kTvxz2Ag=; b=3Thzk6dKrknwN59exAQl8WIYKT
	oB/E5BajwbALfvDlzzizOU+cIk2KA7VgSWjitLV+/ELX+PFFa9ICHnQUlzZzCUkvQTp+O09BMN7QW
	yuw+rSasa+EIFyWceGaRVdqIRyVrIK87mB1lUX7z/EGKsZihCfEdHluiIgz2dx/Da30OsqszaWa0W
	KaMjrfGuV9CoQIHXkQV6Sp+/z+lEglRw3wDrA2/nEC/Dki3bq0vx950UdfUm+EGhpS3tMQCA7qBqE
	SSK3msmDIk08axLC6pKx43aGBAsZLjOimPk2v/tnpuN5qapA4XYS+q8pBYNC2HmdWNkstAxL2vXts
	+9Ea32joKGfSPE6VZ52fqTWU3eLEfVczRGfKWXOWt8Uwzj9lkUOQ4jJ5EfS31p8pU5JOUoxPEm+lG
	+8xqZ7sq7EZAxgC/5bIVx2do5O4JzAyznMAeNky1tI/0i9kI6Zl5nPkFdHKi6CxacgE6fYLMa8TUj
	C9nWkn5s4r/BdInhv2J4pi1A;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xY9uU-000000006ch-0Rm4;
	Mon, 30 Nov 2026 22:31:46 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v5 18/20] smb: smbdirect: set the listen backlog before calling rdma_listen()
Date: Mon, 30 Nov 2026 23:29:15 +0100
Message-ID: <10a17196302fba3198f2d2e3b2647ce63776177e.1796077472.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796077472.git.metze@samba.org>
References: <cover.1796077472.git.metze@samba.org>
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

