Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592750;
	b=HAvijq1oJgNJdXfBMA7exkdC46t/m9GW/Ohcqt0eZ19w1A1jYRcM4W0wqysnUOeEEyHi
	 /G17EYL9tC1zGNYP7M6d30m8crVGsCpR0w3ZZfbcfO3ILYFwbAHUru145LU2zOowN3DIc
	 UghKpr6Li0naB6UuFjcrOPCNHTuFQY7t9JKL9QURJk2f7qgRgJa3To5zk6FBhGSZHBbVS
	 BHayWPJly0Z4k3GnpCR4mF+Ub+PtTIRsXn7p3Szu4hP0VxR5W+ZvrYfid/+rhjOxMtM2o
	 Nzt3QnyR3cjdt64m43pHodphrCdX4NCNtQFf03RVU+3g0EvuC8Q7Ilvghc3ERPEtvOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592750;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AtWBhjyC/v4TgFozJzQhG2M3Jm7qVNqqS8pR9MH46o4=;
	b=Ye7W/s4EH9Rk3zSJ3GAucZDnIK91yxyXeTmyARguayGLzqDtKA4PHNRF6zPYp4sBXRZi
	 Qsw0NaDXqJgRi3bmhkPsWK80/lXK7wKBh/Kokm7P+QEK6yvEzq5eCGYNs+qm1DVesBuie
	 Qmn2K/6II61HWQViOabkU3EHxjo8nfT0KdVqIudo41Qn6gqMC3HOIthhmsL/22JcfcwtB
	 WStKgdkNAzeqB+SnmsdYzks1XSEHNov9pWl083JQ61TsKv8xNulDQ/UNbFPc0Q36pl2DH
	 npN5PTfiESfA95i2JNnCR0QNr2oMYY2NHdJ6YGv7UrFZ5mm5ufmpfzehO4mB2i8B9EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=LZ8P4azo;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A5E606A322;
	Sun,  6 Dec 2026 21:32:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56A5E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=LZ8P4azo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=AtWBhjyC/v4TgFozJzQhG2M3Jm7qVNqqS8pR9MH46o4=; b=LZ8P4azoNSTK7MWhtIlsLJyi66
	n2uejMTl7sIPBn0Xa59fmP8ZEuHkYqM1zqdEjqQ63UHvFdsljLEK1Ksnj81uj/dNk2b8PSU8CkRk/
	eRuLcTxf4U0hUfA1cNstPcdrghj+m/WmaNN7bIpsqXriSmmKjVJwLmTOItbYXlPmRVqqyNxJEKOcr
	WWqsPzp3KhXHkcOULkN2RS9XmI7+npTA9RrdYQ5lfkmRhawFn7ueb+Ve8Usc/jD97hcFgMQRnx/wN
	JCZECalTYDsbSxLNbJr8xJl6O5znVq68bZT5wnw8B+w0B6BcqgxHZsuePrFt/6OVs40FCApeoEFcG
	bV3kQf2HVm7uHN5amYpvtf6xrbpFOV52Wr1np93rqmxvc1BAvSTWZQOPQqUmMnf4FBIuVYOcOAkWM
	VXUPbfUK1Ek/ZVCJeKyqFz8O+zRNUX3yQXcklBeWAhtnit7vC4wxQ/IP7f4IsIznWovH5eNrqVa/d
	4AX/grfpdF0axfuH3BXiexF1;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xaJqK-00000000q8h-3hdS;
	Sun, 06 Dec 2026 21:32:25 +0000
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
Subject: [PATCH v3 07/14] smb: client: wait for pending mids instead of sleeping 46 seconds
Date: Sun,  6 Dec 2026 22:31:26 +0100
Message-ID: <b16db57d0a6cdf097c730b66f0158d1b0238334c.1796592506.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796592506.git.metze@samba.org>
References: <cover.1796592506.git.metze@samba.org>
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
 fs/smb/client/connect.c   |  4 +++-
 fs/smb/client/smb2ops.c   |  2 ++
 fs/smb/client/transport.c | 24 ++++++++++++++++++++++++
 4 files changed, 30 insertions(+), 1 deletion(-)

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
index a9531b487e82..ff26b1980bb7 100644
--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -1211,7 +1211,9 @@ clean_demultiplex_info(struct TCP_Server_Info *server)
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
index 3dbc70cb52ff..0ba6345ed656 100644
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
index 0fefb84fcd0e..04e1e0f668e8 100644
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
 
@@ -832,6 +855,7 @@ int cifs_sync_mid_result(struct mid_q_entry *mid, struct TCP_Server_Info *server
 		if (mid->deleted_from_q == false) {
 			list_del_init(&mid->qhead);
 			mid->deleted_from_q = true;
+			cifs_wake_up_mid_queue_empty_locked(server);
 		}
 		spin_unlock(&server->mid_queue_lock);
 		cifs_server_dbg(VFS, "%s: invalid mid state mid=%llu state=%d\n",
-- 
2.43.0

