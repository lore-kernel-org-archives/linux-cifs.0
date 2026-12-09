Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820816;
	b=ZGP/Ez33EtnEo/rYBKY0txIBu+EcFI5j6Cq7y5rz3isnm3o/Eh59AfBOqw1EqcFW+7oS
	 tULa+R5lpsnIqdTqA1dnhR3ilWeZMFRktEKCjfEVkkquQBfuFOKzkYGFjrmJ16EnUmUpk
	 3sx6joxQpIzDazRNkFjVr9nkuhOjDgSFjySN1/KJ9UiV0SMfAgfqvdi+oMc+3GdQywawq
	 5ZELW5n/JwozsZxOO8DwqARjYZEgm29XfVhZkNWfNwVNFk5wrDakejHTBt9l1QKb6X123
	 /kdeHlajTWunB/TMrgrYfjPYZuCnULHLC1A8pZ4wbKgkzKR2yy8sPoQGLP7GumuH3GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820816;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F7jDgn+gw4mgQeON3DcFLqYGUgpJMs+ZoDClPisOfdg=;
	b=3coaExs8yJbiyP/zg1NLlYjZUkPt+Sk7nbJP48nrIxFNNBKmEbcNQZzL1xE9WW3J2tZy
	 v42hTjauFFLEAW9JloVD3gPgCYwsTZCLgWc+bLO8qV3GD19CK/081kxJbK5EUXUMj2DWi
	 lEkzBnHvTi3SvABVXBZgl896kXbWkcqbbeQEJCycqp1g813tRfsIPLc01eRWwDO5Xql3b
	 ijAZdq9BSm0mfDH9AxUWTJczRAYQH/82gtSQxSZ2E0G5sIKtML/4GjaB7I7pJazVS1boo
	 AUt1d2llb793DLPnqOo/PVgazmKzlrbcIgWLf4gL2BFBmvt+m0wsWORn+fXzUorpsHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=V9nCiTVz;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD24D606A68C;
	Wed,  9 Dec 2026 12:53:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD24D606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key, unprotected) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=V9nCiTVz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=F7jDgn+gw4mgQeON3DcFLqYGUgpJMs+ZoDClPisOfdg=; b=V9nCiTVzOs0AOYjMXufeBbrdFA
	zRJ+Hn4vkJ81Uugxi8u6LheaoxjcZTNpp4SuVywdEXa9tT9htoVmsh4cry5unZG3Pe7K0NJJvQyZM
	qpwY+KEa6W/po9vMvF08HuBYgSBwWO4GH/QV7clmJmMkDoU4vcPu9srcZcoEuiQBhC1ZzIADsab5z
	D0GScNf0WEBAsROVftAEhwhpSkwX5+GhgaeBsM7ecDfpwhsF2pgtdNm0scDyUH/ibBP/6GlQZVVmR
	WhhzEueMi/8HF0YhpmPQf7Skw6Lppv45/C0mZr7jhBi4Qa5t47IYGepU/O6zT8uoZgMS+0G4+o/fr
	v1TBEcJy0B+PXjPh9HKV7fcj8Fa7MKK1t5amI/3IDhHMon7MfA+QiJ6RKlOe4JJkWMMDB8og6hOSW
	pU7kbWbOxowqCcudRT6aQcasu8NDD6KrDIJ3xB5BnscCLjoHuSoQsZATBJu8Rb/deD1eQ2m7E8U86
	ERlvun3lSsUw6ozlCFU7Rsmy;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xbHAq-00000001aEF-0uB8;
	Wed, 09 Dec 2026 12:53:32 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Eduard Zateev <hackerowskiy@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 02/14] smb: client: use kref for the TCP_Server_Info object references
Date: Wed,  9 Dec 2026 13:53:02 +0100
Message-ID: <008f4bb98db17d38574e2d8751b59c36e2d8607e.1796819475.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796819475.git.metze@samba.org>
References: <cover.1796819475.git.metze@samba.org>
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

The struct TCP_Server_Info lifetime references (obj_refs) currently
have exactly two holders, the session side and the cifsd thread, both
in connect.c.

Convert obj_refs to struct kref, move the free code into a release
function and add cifs_tcp_server_get() and cifs_tcp_server_put(), so
that the next commit can let in-flight requests hold a reference from
other files.

As the next commit lets every request and mid take a reference, move
obj_refs next to credits, in_flight and req_lock, which are written for
each request anyway, so the per-request get and put don't bounce the
cacheline with tcpStatus, ops and vals, which cifsd reads for every
received PDU. It fits into the hole after req_lock, so the size of the
struct doesn't change.

No functional change.

Fixes: 482c117c6dbe ("smb: client: hold server info until cifsd exits")
Cc: stable@vger.kernel.org
Cc: Eduard Zateev <hackerowskiy@gmail.com>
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
 fs/smb/client/cifsglob.h  |  9 ++++++++-
 fs/smb/client/cifsproto.h |  2 ++
 fs/smb/client/connect.c   | 27 ++++++++++++++++++++++-----
 3 files changed, 32 insertions(+), 6 deletions(-)

diff --git a/fs/smb/client/cifsglob.h b/fs/smb/client/cifsglob.h
index 3bfa9b1bacf5..9a6834f633cd 100644
--- a/fs/smb/client/cifsglob.h
+++ b/fs/smb/client/cifsglob.h
@@ -16,6 +16,7 @@
 #include <linux/scatterlist.h>
 #include <linux/mm.h>
 #include <linux/mempool.h>
+#include <linux/kref.h>
 #include <linux/refcount.h>
 #include <linux/workqueue.h>
 #include <linux/utsname.h>
@@ -682,7 +683,6 @@ struct TCP_Server_Info {
 	spinlock_t srv_lock;  /* protect anything here that is not protected */
 	__u64 conn_id; /* connection identifier (useful for debugging) */
 	int srv_count; /* reference counter */
-	refcount_t obj_refs; /* struct lifetime: srv_count users + cifsd */
 	int rfc1001_sessinit; /* whether to estasblish netbios session */
 	bool with_rfc1001; /* if netbios session is used */
 	/* 15 character server name + 0x20 16th byte indicating type = srv */
@@ -713,6 +713,13 @@ struct TCP_Server_Info {
 	unsigned int in_flight;  /* number of requests on the wire to server */
 	unsigned int max_in_flight; /* max number of requests that were on wire */
 	spinlock_t req_lock;  /* protect the two values above */
+	/*
+	 * struct lifetime, see cifs_tcp_server_get(), every request and
+	 * mid takes a reference, so it's next to the other fields written
+	 * for each request, not in the read-mostly cacheline with
+	 * tcpStatus, ops and vals
+	 */
+	struct kref obj_refs;
 	struct mutex _srv_mutex;
 	unsigned int nofs_flag;
 	struct task_struct *tsk;
diff --git a/fs/smb/client/cifsproto.h b/fs/smb/client/cifsproto.h
index 15123c7b9373..f6c95a47525b 100644
--- a/fs/smb/client/cifsproto.h
+++ b/fs/smb/client/cifsproto.h
@@ -278,6 +278,8 @@ void cifs_mark_open_handles_for_deleted_file(struct inode *inode,
 struct TCP_Server_Info *cifs_get_tcp_session(struct smb3_fs_context *ctx,
 					     struct TCP_Server_Info *primary_server);
 void cifs_put_tcp_session(struct TCP_Server_Info *server, int from_reconnect);
+void cifs_tcp_server_get(struct TCP_Server_Info *server);
+void cifs_tcp_server_put(struct TCP_Server_Info *server);
 void cifs_put_tcon(struct cifs_tcon *tcon, enum smb3_tcon_ref_trace trace);
 
 void cifs_release_automount_timer(void);
diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
index 064b70bf1fdf..3766f486727a 100644
--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -1084,10 +1084,10 @@ cifs_enable_signing(struct TCP_Server_Info *server, bool mnt_sign_required)
 	return 0;
 }
 
-static void cifs_tcp_server_put(struct TCP_Server_Info *server)
+static void cifs_tcp_server_release(struct kref *kref)
 {
-	if (!refcount_dec_and_test(&server->obj_refs))
-		return;
+	struct TCP_Server_Info *server =
+		container_of(kref, struct TCP_Server_Info, obj_refs);
 
 	cifs_crypto_secmech_release(server);
 	kfree_sensitive(server->session_key.response);
@@ -1097,6 +1097,23 @@ static void cifs_tcp_server_put(struct TCP_Server_Info *server)
 	kfree_sensitive(server);
 }
 
+/*
+ * References of the struct TCP_Server_Info memory, unlike srv_count,
+ * which controls the connection and the cifsd thread. Holders are the
+ * session side (dropped by cifs_put_tcp_session()), the cifsd thread
+ * (dropped at the end of clean_demultiplex_info()) and anything else
+ * that may still use the struct without holding srv_count.
+ */
+void cifs_tcp_server_get(struct TCP_Server_Info *server)
+{
+	kref_get(&server->obj_refs);
+}
+
+void cifs_tcp_server_put(struct TCP_Server_Info *server)
+{
+	kref_put(&server->obj_refs, cifs_tcp_server_release);
+}
+
 static noinline_for_stack void
 clean_demultiplex_info(struct TCP_Server_Info *server)
 {
@@ -1796,7 +1813,7 @@ cifs_get_tcp_session(struct smb3_fs_context *ctx,
 		rc = -ENOMEM;
 		goto out_err;
 	}
-	refcount_set(&tcp_ses->obj_refs, 1);
+	kref_init(&tcp_ses->obj_refs);
 
 	tcp_ses->hostname = kstrdup(ctx->server_hostname, GFP_KERNEL);
 	if (!tcp_ses->hostname) {
@@ -1939,7 +1956,7 @@ cifs_get_tcp_session(struct smb3_fs_context *ctx,
 		goto out_err_crypto_release;
 	}
 	/* Keep the server alive until the demultiplex thread has exited */
-	refcount_inc(&tcp_ses->obj_refs);
+	cifs_tcp_server_get(tcp_ses);
 	/* thread created, put it on the list */
 	spin_lock(&cifs_tcp_ses_lock);
 	list_add(&tcp_ses->tcp_ses_list, &cifs_tcp_ses_list);
-- 
2.43.0

