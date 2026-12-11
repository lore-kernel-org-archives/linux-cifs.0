Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017953;
	b=FafFMQGl6zoZ/YjiKNdUVnv2hUfARSbaiDIqNwq3hcBafTTTRBc1qV5csM8o4UTiSKKL
	 NvJyOkNqEKb71gDyZyd14O54H4Cnn7JuzV7/A09Rzd7YUk8gbTIsnuKrPKsM+WFXvEERj
	 eumcMjwDOugLLsCt8q0LaOdmBbiGb/dP9uwTtd+7mUX6ABR8JtQiAWhZxFyQl7554K61l
	 78TlDE+Pee6e7zPuJ25ebXzTp/IKUnvnq/FUD2+Cb8RkQhIw5lSNnpV/7EAMREb30+NMd
	 DKhEWeIQ3kTBVO1ejOut8MG341ZHUX9Nvx1kFACNwov8F5v6JgxryHihZDcsAzWbcHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017953;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UieQS7CyCf1qLzPYfASRRN9PTfzQC0jynilIsmgQB60=;
	b=pzTrgt6VMxZnat7Mktv8SiOC2iT+j8Dr2KyyuH1dLI2mDXSL0fks8OUDXR0FeDREZiAa
	 l6Z25NGulf+xELKpIq3CWriI32AunlRMbTklPgXrPzXgQfoUEcF8P4ZEc7+Dgwo7gWgrm
	 DRn8BCYSTftzqS98paq11JMYf40XwNa9RBXj/eNaKQRqHhXG2mMbAK7pVZxOO0JnTb1tN
	 mrxaeTBtwtdJ4QiipC3PJZMHca6UZYXnxhDIvPIJBnW1tdsOOETYO+iCI90aYEIPw5QYc
	 SXppB7CTSjGTcYweX1WHb3/i3Goe1uU6U1wZLR4ku3M1LXt9FsazCvGhhuzV3XlJIow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=x07xQ3y8;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7783C606A31A;
	Fri, 11 Dec 2026 19:39:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7783C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=x07xQ3y8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=UieQS7CyCf1qLzPYfASRRN9PTfzQC0jynilIsmgQB60=; b=x07xQ3y8G6eLsCoYS3quyrOs20
	ySnu12vnNFgg5QqH4r/T7RfXFJrg0xd63Y09C4D7S0xxUDPosmV8AX9QLB2gBtK59SVzct2hzstZ7
	ICwZG6ftHDiFucaOKHZpCCEfl6lJjYOO92ECFiSe5TUglEFCf2GCO3JBtw+YsPu53bb9JiokwWfhm
	P49PTsDUYcgsouMty3wmmuU4Zi27ti/JxRILcA2Rvd4WkyMAnn3Q2iWylb+f36uJLdXXPsyXZamu1
	knYTjo3s8WW7F7zuqSvd0Bhm2pP0s18LGo+qYyJwDcajAXU50txAGMW4JMuTMp0uxNocb6g+Yhoqn
	mSrmjRd6F0VweXvm7Fwg3IJvUnPDRNsCtv6q4pGvhLQOibn5fYM29q9ruA/48Wn2Vx66frwEsct/Z
	EtvR9eabdvT+uCeO/vwotGCFsdEsjvQtjCTqPkmT+q6dod3SXQobnCuN5Pgs/Ng2qIDlUmZc0zLnC
	TD8IaX7ler4ex5MOVyC05SWX;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xc6SP-00000002Hir-1TDZ;
	Fri, 11 Dec 2026 19:39:07 +0000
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
Subject: [PATCH v7 07/19] smb: client: wait for pending mids instead of sleeping 46 seconds
Date: Fri, 11 Dec 2026 20:38:05 +0100
Message-ID: <eeb2ea941ce67551586c1432496393901d170d66.1797017646.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797017646.git.metze@samba.org>
References: <cover.1797017646.git.metze@samba.org>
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
index a9531b487e82..0f57ca74c249 100644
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

