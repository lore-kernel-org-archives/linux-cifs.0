Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417086;
	b=tN2vQINACo8xWbj9ZQQsN0zeG3V8rPnQEITznAad7bmO8l+ffTcc+PhJngGhGI1zHLpa
	 2FID1LzDHYevkPyW3Qe91Kjbe6Ac68TpooYqI9xl06+xbxz+0+umoFYofTrCw0/QDrg0X
	 ZkcAafjMJioOrJKf4uw7IvKhcjpGwZypD/rmfuCVPLxFwgppVOrjtyvCdMG9KlAXLzZRp
	 5VS8jC+V1puFSAewUM4WdjlusSiW1tXG0vMY92x5iJhS/YTxenSPj3qaniEjfmbpbmMeX
	 QukrtIpgBM41Ysaw0Jfsl3P/D0q1mX2YVV98QhQ7zBWLSFSQgauh5/wHZdGBP2tMroQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417086;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yoAd7VWZzgJ4Ii2deq/S7IqQ4Evd5lqZkUTOJKxZXk8=;
	b=0CS+mjV8FUMgNQ6LxlRLLEfrQYjdk4yfhbHwpu12QEK+DefeJlyZVrmifSLphLe5QZ41
	 zujLA3ymkLW99iye7cVi4fstys4sjuJtedx6sFlewNU90JZwxMJJ9jNjmwpfabW6qk/UJ
	 qVTHZ+hIhJyym2MGLwzEsHrDsre5+n8CGshiqkGGPJ3rqYXhdNasSWhFqfhD+brp+F1Rv
	 YYiB8/4Q+7vCf7h3ZZxM9JuncOlQF267JoFQm5/Uxn3N7lZ0yovq8fk++7z95wHAMC8Ue
	 D+4nd9L7qJLtpxnQDZwktNDCFbh3xLkj/K9gtZIjRVuqBbylSUrvAfsVb/4il1r1X/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=QKaMWnxX;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04AC4606A320;
	Wed, 16 Dec 2026 10:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04AC4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=QKaMWnxX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=yoAd7VWZzgJ4Ii2deq/S7IqQ4Evd5lqZkUTOJKxZXk8=; b=QKaMWnxXO+0KsL1AXUqseptVow
	wY3drhQlKyRAadMf69DwRIQZBsRTAmdKvmkzaqyZo/oqL+NmFi6WrLWM+2x5iHmja96G+ovt9qLtI
	QihSqPsEsN37qDf7MYcnbgpAt2GCcT19qCHhnQqNJVfzUXwLch/eyD43fiGiDMSLTSlWC1penIOqk
	pi0ftTslpqek+vCsIPxbRwAnsHfx3nfZdLH20FDn+1nKNrVrKUKDbfw0IqAeXKRc9lfbnUfP0QHEX
	cTSnw7jfH3bIHk5RWmnrU0juB1ku54TjmPaFQz5PUbBW8O69NEQRoFOY7mKkzzCM0InFWY5LkeuIU
	k4a026aIaE8PgKF/vJd5u4IrfxfhCD72IPO3qR1zngN1vbQrfCMoVMqVQ1iZzTr9iOJKT+kV5GOHk
	mbd+yug4gT7BzyzvI1/cy/0X0hDbHDj5K5XPi3eNGDEkH1JIZ5/qGlxsdzpBXbVtRT5qWZXQz6jQ9
	knAjsmU11X8OJ9+seGyoQ+mN;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xdmI4-00000003WfC-174p;
	Wed, 16 Dec 2026 10:31:20 +0000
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
Subject: [PATCH v8 09/23] smb: client: wait for pending mids instead of sleeping 46 seconds
Date: Wed, 16 Dec 2026 11:29:28 +0100
Message-ID: <fa8a36607d6934f37e8fd3bbadd8fa287f3dcbd6.1797416283.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797416283.git.metze@samba.org>
References: <cover.1797416283.git.metze@samba.org>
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
still with 46 seconds as maximum. delete_mid(),
cifs_sync_mid_result() and the dequeue in __smb2_find_mid(), e.g.
from smb2_decrypt_offload(), wake it up once they removed the last mid
while the server is exiting.

The 125 ms sleep after calling the callbacks of the remaining mids is
not needed anymore either: they were all dequeued before, so the wait
is only entered for mids that were added meanwhile.

This relies on "smb: client: let in-flight requests hold a
TCP_Server_Info reference": the thread that removes the last mid wakes
cifsd while it still uses the server, which is only safe because its
mid and the request itself hold server references.

Fixes: 31ca3bc3c569 ("[PATCH] cifs: Do not init smb requests or block when sending requests")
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
 fs/smb/client/cifsproto.h |  1 +
 fs/smb/client/connect.c   |  6 +++---
 fs/smb/client/smb2ops.c   |  2 ++
 fs/smb/client/transport.c | 24 ++++++++++++++++++++++++
 4 files changed, 30 insertions(+), 3 deletions(-)

diff --git a/fs/smb/client/cifsproto.h b/fs/smb/client/cifsproto.h
index f6c95a47525b..402446435105 100644
--- a/fs/smb/client/cifsproto.h
+++ b/fs/smb/client/cifsproto.h
@@ -82,6 +82,7 @@ char *cifs_build_path_to_root(struct smb3_fs_context *ctx,
 			      struct cifs_tcon *tcon, int add_treename);
 char *cifs_build_devname(char *nodename, const char *prepath);
 void delete_mid(struct TCP_Server_Info *server, struct mid_q_entry *mid);
+void cifs_wake_up_mid_queue_empty_locked(struct TCP_Server_Info *server);
 void __release_mid(struct TCP_Server_Info *server,
 		   struct mid_q_entry *midEntry);
 void cifs_wake_up_task(struct TCP_Server_Info *server,
diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
index 22f4d256445d..5653644aa274 100644
--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -1197,8 +1197,6 @@ clean_demultiplex_info(struct TCP_Server_Info *server)
 			mid_execute_callback(server, mid_entry);
 			release_mid(server, mid_entry);
 		}
-		/* 1/8th of sec is more than enough time for them to exit */
-		msleep(125);
 	}
 
 	if (!list_empty(&server->pending_mid_q)) {
@@ -1211,7 +1209,9 @@ clean_demultiplex_info(struct TCP_Server_Info *server)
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
diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index a9c8f9974635..7120822bf6ff 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -426,6 +426,8 @@ __smb2_find_mid(struct TCP_Server_Info *server, char *buf, bool dequeue)
 			if (dequeue) {
 				list_del_init(&mid->qhead);
 				mid->deleted_from_q = true;
+				/* e.g. smb2_decrypt_offload() while exiting */
+				cifs_wake_up_mid_queue_empty_locked(server);
 			}
 			spin_unlock(&server->mid_queue_lock);
 			return mid;
diff --git a/fs/smb/client/transport.c b/fs/smb/client/transport.c
index 3c5d67e12499..558bb944cca8 100644
--- a/fs/smb/client/transport.c
+++ b/fs/smb/client/transport.c
@@ -120,6 +120,28 @@ void __release_mid(struct TCP_Server_Info *server, struct mid_q_entry *midEntry)
 	cifs_tcp_server_put(server);
 }
 
+/*
+ * clean_demultiplex_info() waits for the pending mids to
+ * be removed once the server is exiting.
+ */
+void
+cifs_wake_up_mid_queue_empty_locked(struct TCP_Server_Info *server)
+{
+	lockdep_assert_held(&server->mid_queue_lock);
+
+	/*
+	 * Order the removal of the mid before reading tcpStatus,
+	 * clean_demultiplex_info() sets CifsExiting before it checks
+	 * pending_mid_q in wait_event_timeout(), which has the barrier
+	 * on its side, otherwise both may see the old values and it
+	 * would wait the full time.
+	 */
+	smp_mb();
+	if (READ_ONCE(server->tcpStatus) == CifsExiting &&
+	    list_empty(&server->pending_mid_q))
+		wake_up_all(&server->response_q);
+}
+
 void
 delete_mid(struct TCP_Server_Info *server, struct mid_q_entry *mid)
 {
@@ -128,6 +150,7 @@ delete_mid(struct TCP_Server_Info *server, struct mid_q_entry *mid)
 	if (!mid->deleted_from_q) {
 		list_del_init(&mid->qhead);
 		mid->deleted_from_q = true;
+		cifs_wake_up_mid_queue_empty_locked(server);
 	}
 	spin_unlock(&server->mid_queue_lock);
 
@@ -826,6 +849,7 @@ int cifs_sync_mid_result(struct mid_q_entry *mid, struct TCP_Server_Info *server
 		if (mid->deleted_from_q == false) {
 			list_del_init(&mid->qhead);
 			mid->deleted_from_q = true;
+			cifs_wake_up_mid_queue_empty_locked(server);
 		}
 		spin_unlock(&server->mid_queue_lock);
 		cifs_server_dbg(VFS, "%s: invalid mid state mid=%llu state=%d\n",
-- 
2.43.0

