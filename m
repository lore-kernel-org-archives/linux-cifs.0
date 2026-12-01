Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143873;
	b=2Vg039QaKZS6kFqcqnt+mG/pkTbUcSMUNK0k4zzJfHUG0XwINkyqbIEPeDd8GjKFQmXE
	 z9PaAOkU8fRGQnNIhwcTn3Nw6/Bz3IN8wGnOVSLUSYRahdoD4uxPLrciaDzJ6PBAZDELR
	 foBIWK1eKPtU8C0acpJ/N94k+hxwj+j9zzmBCRKqBXx2HTIZAlvYOme2bBF66X/CzfWav
	 VsgOoQxT+dZ1tNWxGtf2FjzLIibTjsch5v+uC0xcp4OIHa67jzjyc2wfOvNXNzDpbPX8q
	 DxZxes913ENn14g1FPWuUaFLu2B0Y71d2JorMRmoEJSigc3ImuOVQdi0/YBJaWoOO0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143873;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mXsWg1TRI76EkiomLQ4mgVws/LcoeTfbgpZaZwxfuVA=;
	b=VO8meelO6Qqhy49RVFzovznRU1w9MwxatGf4pIuhnXGYLVnlSQJqND+yqCLFeUaDo0Oz
	 IN95wBtp8OH/lEPVnPEQbLvJSyObG8t8NZQTfUd6acpjQUBaIOBIRnSPrUukWly0MoMgU
	 LcaGgMu0z8dnIkrN8gG5U0m4jrnaz6rHhF7qnXDj0jKVz83vdqbu9nnmmisAy9qKSG72W
	 y7I4wgT+Ib2QGwT5THjFvQuEDCQ1lpjBnhuEfSH20yeQXKbvcUdjugqEm1BizpTalem2U
	 +l3L6PT1OKmK9U3n3/U20oFVlyXS7EqAKQfKXjIY2QqOLCZDZiqcndkkd3ksQrHO2Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=mSiqpjSk;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D30BC606A322;
	Tue,  1 Dec 2026 16:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D30BC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=mSiqpjSk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=mXsWg1TRI76EkiomLQ4mgVws/LcoeTfbgpZaZwxfuVA=; b=mSiqpjSkx8VNP3FmzDmBOfNs8I
	QkUIifGnbas5ahfEPsYqIU+twZVgd/hNnz+Qc4LFvLWzdcU9ptvks2X3OMITj6j2sLvSpKCDkkdT1
	GixvSpaL5KtxP3KIoLBMwy9LVxMOSpqzUV57i31Dycw4Wy3ZT0OccBpSF3MoCPS7XDRl/VY3EZZZ8
	D0bY1FsEfjTv/GKos8PsvRX5raxLYoNsYFZaw+KxTnVFo/8S4RJU48tpEmHpfzoBJbjVG9BnJc5rd
	5Z2LUqgwAn2GlOZ4gz6NmEAGCR799ju3mAJ7J7Ml3godrPfFQLLhrDTfdUhD5yFFsF938oGMAd5tu
	7m1ZjmF4VAtBGEFUf9CzeTYiZWhr6o9NSvlhYtKeyvZ8j3elXhAF7XP+Gi2f5xGLTF+NUbvOZff71
	GEZlnHXWbJ8wdjfeutAccPoS39c1ZA7WeLBjqAvkJB5juwEMik5h4EVn58lEsYowjpH+DMUL6lu93
	M5EtCP2j2/TMlXRJYqfB6tWN;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xYR4P-00000000Mdn-0WfK;
	Tue, 01 Dec 2026 16:51:09 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/5] smb: client: wait for pending mids instead of sleeping 46 seconds
Date: Tue,  1 Dec 2026 17:50:43 +0100
Message-ID: <e339c8cb35afd070271bed3b47f323beb9f1078f.1796142565.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796142565.git.metze@samba.org>
References: <cover.1796142565.git.metze@samba.org>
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

If there are still mids on pending_mid_q after the demultiplex thread
shut down the others, clean_demultiplex_info() did msleep(46000) in
order to give the waiting threads time to exit, even if they removed
their mids much earlier.

Wait on server->response_q for pending_mid_q to become empty instead,
still with 46 seconds as maximum. delete_mid() and
cifs_sync_mid_result() wake it up once they removed the last mid
while the server is exiting.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>
Cc: Shyam Prasad N <sprasad@microsoft.com>
Cc: Tom Talpey <tom@talpey.com>
Cc: Bharath SM <bharathsm@microsoft.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
 fs/smb/client/connect.c   |  4 +++-
 fs/smb/client/transport.c | 16 ++++++++++++++++
 2 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
index fa2bfab5e77b..c2999f12af4a 100644
--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -1187,7 +1187,9 @@ clean_demultiplex_info(struct TCP_Server_Info *server)
 		 * response and going ahead and killing cifsd.
 		 */
 		cifs_dbg(FYI, "Wait for exit from demultiplex thread\n");
-		msleep(46000);
+		wait_event_timeout(server->response_q,
+				   list_empty_careful(&server->pending_mid_q),
+				   46 * HZ);
 		/*
 		 * If threads still have not exited they are probably never
 		 * coming home not much else we can do but free the memory.
diff --git a/fs/smb/client/transport.c b/fs/smb/client/transport.c
index ea1f4fe42ee5..621acb2a47fe 100644
--- a/fs/smb/client/transport.c
+++ b/fs/smb/client/transport.c
@@ -113,6 +113,20 @@ void __release_mid(struct TCP_Server_Info *server, struct mid_q_entry *midEntry)
 	mempool_free(midEntry, &cifs_mid_pool);
 }
 
+/*
+ * clean_demultiplex_info() waits for the pending mids to
+ * be removed once the server is exiting.
+ */
+static void
+cifs_wake_up_mid_queue_empty_locked(struct TCP_Server_Info *server)
+{
+	lockdep_assert_held(&server->mid_queue_lock);
+
+	if (READ_ONCE(server->tcpStatus) == CifsExiting &&
+	    list_empty(&server->pending_mid_q))
+		wake_up_all(&server->response_q);
+}
+
 void
 delete_mid(struct TCP_Server_Info *server, struct mid_q_entry *mid)
 {
@@ -121,6 +135,7 @@ delete_mid(struct TCP_Server_Info *server, struct mid_q_entry *mid)
 	if (!mid->deleted_from_q) {
 		list_del_init(&mid->qhead);
 		mid->deleted_from_q = true;
+		cifs_wake_up_mid_queue_empty_locked(server);
 	}
 	spin_unlock(&server->mid_queue_lock);
 
@@ -804,6 +819,7 @@ int cifs_sync_mid_result(struct mid_q_entry *mid, struct TCP_Server_Info *server
 		if (mid->deleted_from_q == false) {
 			list_del_init(&mid->qhead);
 			mid->deleted_from_q = true;
+			cifs_wake_up_mid_queue_empty_locked(server);
 		}
 		spin_unlock(&server->mid_queue_lock);
 		cifs_server_dbg(VFS, "%s: invalid mid state mid=%llu state=%d\n",
-- 
2.43.0

