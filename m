Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453692;
	b=hoEdH8nGcJu4sPEWDdRHP4pz9pKqrPV34mko1VSaIaccAC3wjfxeobLA73HCr4txCCjH
	 +KNgUoJafY9HA36FZIpLNqoAjvloftx5nK8GSsHk11n9l09zn6klFntYbev9wmtcwvsFh
	 p/YFUnUS1RJgTio3UFXgU0iK7pVc1Qqx9oSjy1dfUxhYbkMlgO4g4xK5fu/pivPSnRMzy
	 20S2x42iRo46XrfQzgWVNY9bGGvblMerkgLXulDnOnshI1cNeUrXsGoNROVUqBT0evjjR
	 uQk75I8ATdfrhaxz86C4wzjmv7fQaBfIAzTu1sYw0r5c4PpxG84zmdZwIFqWGVOL5BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453692;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8Ba6F7xTRVzdKIJ04fqBsRucz4495gUKt02ML65b/jg=;
	b=tH77veWGps7tgLyIceFiWtLtRqHrJ3HGduFpSTiqSfxkOoloCKInkHvvuVTFZnifXJJi
	 0Gr6qBxBH8csKiA4dTjXmSiEWDDLqi7F8lY+ncliRdS8GkPT8LHlYE68x7uVaZepx0rVO
	 6V5ybZaJf40wSy7xmqaMJ0Rkf9XgGRWGLkVKL5a9PRwAfpNsIjhJ8Ji6CwiEIjzuPm/n4
	 EpiRSB5tfuyXopq9SzQgLks5kQOrLOU1R5v4Y719iFxl9per6751mhQLJRNDBV/+7i0ss
	 plE4YO8wvNI3Eu2MjrcJSNGeQwigff3edp0dEROHIzbeWMhymhXeaOyV9O0hPKz9djw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=3Ww1ouHI;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8BC0606A334;
	Wed, 16 Dec 2026 20:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8BC0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=3Ww1ouHI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=8Ba6F7xTRVzdKIJ04fqBsRucz4495gUKt02ML65b/jg=; b=3Ww1ouHIFT3ZKONCPDTMBbI1mQ
	S2If2me0mFawCmPpxl2zhTU1HuFjpe+pqqwlzC8lPtzbOv2CtBCDncFvX5XYExtr9jIdKTj5u7gy/
	hmu+3sR71HOJZdkSn4yte0FHqp2mjLKKLfwhSsurZhgHeoVMscC3rPPz74Czrc8fkBlZpDKN6t8f5
	tq9XJg3dF+DHSdrD/LcvlwNxV9aI4TwL5DpJVGZ1CTYnr4noTEcz9bE8nKJ06sqIIK5z8y5BPvLGI
	j3talDDUaJJLqB7IS3v2DhEYd/Qkqf3j2ltuMBZ7uU2XKOtXqk8t9klTTyQWhiF1yK+slfq8U4uWA
	OGBkMsshtrKYQDOcCusWFSKrYgCtynBllnuKa3l/wMinZFqGlZdIZVyMTCCHSe3Jd2NyvtFEopBPM
	sJlM2uNmmrvkSOaoXGx0Ynfz0O6mgxe8Z6lJ2/3uGDKCUBR5Kio73fC7Q1nKkyAFr365sWKD99igE
	Z3aVaO0Y6NjMVjoS5eVWLcxs;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xdvoP-00000003olS-16BY;
	Wed, 16 Dec 2026 20:41:21 +0000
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
Subject: [PATCH v9 10/24] smb: client: wait for pending mids instead of sleeping 46 seconds
Date: Wed, 16 Dec 2026 21:39:41 +0100
Message-ID: <d95b266b2fae89cb1a61dae5abdf53f8659bd885.1797453368.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797453367.git.metze@samba.org>
References: <cover.1797453367.git.metze@samba.org>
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
while the server is exiting. The wait checks pending_mid_q under
mid_queue_lock, as requests may still add or remove mids, which also
orders it with the removal of the last mid and the check for
CifsExiting there.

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
 fs/smb/client/cifsproto.h |  2 ++
 fs/smb/client/connect.c   |  6 +++---
 fs/smb/client/smb2ops.c   |  2 ++
 fs/smb/client/transport.c | 38 ++++++++++++++++++++++++++++++++++++++
 4 files changed, 45 insertions(+), 3 deletions(-)

diff --git a/fs/smb/client/cifsproto.h b/fs/smb/client/cifsproto.h
index f6c95a47525b..71dda44336e2 100644
--- a/fs/smb/client/cifsproto.h
+++ b/fs/smb/client/cifsproto.h
@@ -82,6 +82,8 @@ char *cifs_build_path_to_root(struct smb3_fs_context *ctx,
 			      struct cifs_tcon *tcon, int add_treename);
 char *cifs_build_devname(char *nodename, const char *prepath);
 void delete_mid(struct TCP_Server_Info *server, struct mid_q_entry *mid);
+bool cifs_pending_mids_empty(struct TCP_Server_Info *server);
+void cifs_wake_up_mid_queue_empty_locked(struct TCP_Server_Info *server);
 void __release_mid(struct TCP_Server_Info *server,
 		   struct mid_q_entry *midEntry);
 void cifs_wake_up_task(struct TCP_Server_Info *server,
diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
index 22f4d256445d..e1e738a9f0bd 100644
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
+				   cifs_pending_mids_empty(server),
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
index ec8d43c26d08..f680d634e7c0 100644
--- a/fs/smb/client/transport.c
+++ b/fs/smb/client/transport.c
@@ -120,6 +120,42 @@ void __release_mid(struct TCP_Server_Info *server, struct mid_q_entry *midEntry)
 	cifs_tcp_server_put(server);
 }
 
+/*
+ * Whether all pending mids are removed, checked under mid_queue_lock,
+ * as requests may still queue or remove mids concurrently.
+ */
+bool
+cifs_pending_mids_empty(struct TCP_Server_Info *server)
+{
+	bool empty;
+
+	spin_lock(&server->mid_queue_lock);
+	empty = list_empty(&server->pending_mid_q);
+	spin_unlock(&server->mid_queue_lock);
+
+	return empty;
+}
+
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
+	 * clean_demultiplex_info() sets CifsExiting before it checks
+	 * pending_mid_q under mid_queue_lock, see
+	 * cifs_pending_mids_empty(), so either it sees the removal of
+	 * the mid, or we see CifsExiting here.
+	 */
+	if (READ_ONCE(server->tcpStatus) == CifsExiting &&
+	    list_empty(&server->pending_mid_q))
+		wake_up_all(&server->response_q);
+}
+
 void
 delete_mid(struct TCP_Server_Info *server, struct mid_q_entry *mid)
 {
@@ -128,6 +164,7 @@ delete_mid(struct TCP_Server_Info *server, struct mid_q_entry *mid)
 	if (!mid->deleted_from_q) {
 		list_del_init(&mid->qhead);
 		mid->deleted_from_q = true;
+		cifs_wake_up_mid_queue_empty_locked(server);
 	}
 	spin_unlock(&server->mid_queue_lock);
 
@@ -826,6 +863,7 @@ int cifs_sync_mid_result(struct mid_q_entry *mid, struct TCP_Server_Info *server
 		if (mid->deleted_from_q == false) {
 			list_del_init(&mid->qhead);
 			mid->deleted_from_q = true;
+			cifs_wake_up_mid_queue_empty_locked(server);
 		}
 		spin_unlock(&server->mid_queue_lock);
 		cifs_server_dbg(VFS, "%s: invalid mid state mid=%llu state=%d\n",
-- 
2.43.0

