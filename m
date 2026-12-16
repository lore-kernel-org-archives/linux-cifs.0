Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417061;
	b=wcM/4Q9RASqe6iUbayLW6slDwH92lPQZpcENEV0HJneBEUZE0Crf7/4xQNoCb1hOLsvh
	 mqp2IpEjZfra3uhhH8aUL+m436e6iVYj87VgtRx75xPxlrNllcGs4Q95Lvp4cb+MpVFPw
	 FOiJmhH7DwwKVTMJ0cr65R9d6x59xF+nNHyySP9b6EQhgt23plB223DKU+UzUPCV8iJv/
	 oQiFvVEBSBJHsDWIXtlpoaSk0KnFo5vO1YmeWGZ3QiBjE6UlgX/o4MHvcBB8tejBp3ee8
	 N2IXRXXfsha6H972Lz7rDdTUN5hLoXgis5DXaS0r6ki3yRvQxX/AS7m0zT2fiQ7sVOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417061;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=o0AVdDqfhuw7mJ+Xs9FG5N7Rj5RsRNgNARLY4xgxoFY=;
	b=yrbBAGEU5hcqkiwzIbbrPJ3yzGPlfGxqS8xU0Ru2g+OCGA39Qpcsxl/qlHPX1HQFAI2N
	 IOX++cjcuQ+4ZmhWi1xXqDsw0lfPf6RdITA42RIkdYMAixEACwK9xWCiXoZbgj4iWp8DL
	 m+3qNn8Haq7TVBylWKk0GCw5sOYBpQ7M59fBD+OCLRiWf6ltQ9IVqUEeyMyKxXP8iZNjW
	 DazFYXnTJCBU9qkv+ozwOi1Ut73881ZsIewqR1QgTwl9O3uQ8XP82f+xyy0MtR1AW0DOL
	 GvEs1Ol3OAiiOT4WN8piXnCmoPs+Gr85z1bjyUda0T2jPfg+lbGOrv0JJXuw5RmzIdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=EFiU9FLK;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82849606A31F;
	Wed, 16 Dec 2026 10:31:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82849606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=EFiU9FLK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=o0AVdDqfhuw7mJ+Xs9FG5N7Rj5RsRNgNARLY4xgxoFY=; b=EFiU9FLKOsp19b/8AsPadifYkF
	VZUSa/7Gwk+LSVvsMB7vaJWbjqX3xCKgEYK5nk/e59bJiygTxW1AWWUYBHfI3rY4t43EZ/ntRlxkl
	e8bf2kWzOt7uowVuT9kd2Y6v6iKpOGMt3TK1VG/0BVe7e5MXn+C7oICE113iq2qEzB6VzPLK5CrcZ
	L+paRF/jxHXxoW+jvna7OH+aAAHjxbtKeaNBsn6gizg5zlMfS09/zfoc2tHMV4nxkN72Fnlp7HcVO
	ZZqyMpocP5h5qodCIimoSZjNrBIe32mHpu7hE3UN4VKawPH9EFMYDqty9VpQIkRu8Y3g1atcO+P1O
	id8DI9DuIsBVj+BJoFQb9K7Hpn4RdxAPktWW+WJm6RFQvQSWUyzenq837eN6voAJKAr5uRtgBCgL9
	8ReH2G0512mZKVj9nwP55XJB+eqKJp6RLmPYtCm6QBXlTHcbXndmMUl1nb8QPXSftMuyeDaBOHy3n
	CJBzOKdVgTj1V4otY5Ncmsor;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xdmHV-00000003Wbz-3tPu;
	Wed, 16 Dec 2026 10:30:47 +0000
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
	Enzo Matsumiya <ematsumiya@suse.de>,
	David Howells <dhowells@redhat.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 06/23] smb: client: stop polling the socket with sleeps for noblocksend
Date: Wed, 16 Dec 2026 11:29:25 +0100
Message-ID: <62d20a4944ab7b7177cfdd3e3d1a101a41cc884b.1797416283.git.metze@samba.org>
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

With the noblocksend mount option, which root file system mounts
always set, smb_send_kvec() sent with MSG_DONTWAIT and retried after
-EAGAIN with msleep(1 << retries), up to 14 times, so it slept up to
about 16 seconds in steps of up to 8 seconds, while holding
cifs_server_lock(). smb_recv_kvec(), which reads the response to the
NetBIOS session request, polled in the same way. These sleeps are
uninterruptible and nothing ends them early: neither a shutdown of the
socket for a reconnect or umount, nor buffer space or data becoming
available, so a sender noticed that only after its next sleep and a
umount or reconnect waited for the remaining sleeps of all senders
under the server mutex.

A blocking send waits for the same events, bounded by sk_sndtimeo
(5 seconds), and is woken up as soon as there is buffer space or the
socket is shut down, which the reconnect and the umount can use once
they shut it down before taking cifs_server_lock(), a later change
does that. Without noblocksend smb_send_kvec() already tries 3 times,
so the overall limit of about 15 seconds stays the same. The wait for
the response to the NetBIOS session request becomes 3 blocking
receives bounded by sk_rcvtimeo (7 seconds), at most about 21 seconds
instead of about 16 seconds of polling, but it ends as soon as the
response arrives.

So always send and receive blocking, the noblocksend mount option is
only accepted for compatibility like the other ignored options and isn't
shown anymore, as it has no effect.

This also fixes the reconnect of a root file system mount with a
NetBIOS session (port 139 or nbsessinit). Its connect is non-blocking,
so the session request is sent while the TCP handshake is still in
progress. With MSG_DONTWAIT that fails with -EAGAIN, which the polling
retried until the connection was established. Since commit
80f49404968d ("smb: client: fast fail sends if need to reconnect")
smb_send_kvec() turns any error during CifsNeedReconnect into
-ECONNRESET without retrying, so every reconnect attempt of such a
mount fails, only the initial mount still works. A blocking send waits
for the connection to be established, bounded by sk_sndtimeo, instead.

Fixes: 80f49404968d ("smb: client: fast fail sends if need to reconnect")
Fixes: edf1ae403896 ("[CIFS] Reduce number of socket retries in large write path")
Fixes: b26df4f57b6c ("cifs: Improve establishing SMB connection with NetBIOS session")
Fixes: 8eecd1c2e5bc ("cifs: Add support for root file systems")
Cc: stable@vger.kernel.org
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>
Cc: Shyam Prasad N <sprasad@microsoft.com>
Cc: Tom Talpey <tom@talpey.com>
Cc: Bharath SM <bharathsm@microsoft.com>
Cc: Enzo Matsumiya <ematsumiya@suse.de>
Cc: David Howells <dhowells@redhat.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
 fs/smb/client/cifsfs.c     |  2 --
 fs/smb/client/cifsglob.h   |  1 -
 fs/smb/client/connect.c    | 14 +++++++-------
 fs/smb/client/fs_context.c |  6 ++----
 fs/smb/client/fs_context.h |  2 --
 fs/smb/client/sess.c       |  1 -
 fs/smb/client/transport.c  | 18 ++++++------------
 7 files changed, 15 insertions(+), 29 deletions(-)

diff --git a/fs/smb/client/cifsfs.c b/fs/smb/client/cifsfs.c
index 9faba158f8b6..c27fd106a523 100644
--- a/fs/smb/client/cifsfs.c
+++ b/fs/smb/client/cifsfs.c
@@ -902,8 +902,6 @@ cifs_show_options(struct seq_file *s, struct dentry *root)
 		seq_puts(s, ",tcpnodelay");
 	if (tcon->ses->server->noautotune)
 		seq_puts(s, ",noautotune");
-	if (tcon->ses->server->noblocksnd)
-		seq_puts(s, ",noblocksend");
 	if (tcon->ses->server->nosharesock)
 		seq_puts(s, ",nosharesock");
 
diff --git a/fs/smb/client/cifsglob.h b/fs/smb/client/cifsglob.h
index 9a6834f633cd..03271da88513 100644
--- a/fs/smb/client/cifsglob.h
+++ b/fs/smb/client/cifsglob.h
@@ -703,7 +703,6 @@ struct TCP_Server_Info {
 	spinlock_t mid_queue_lock;  /* protect mid queue */
 	spinlock_t mid_counter_lock;
 	struct list_head pending_mid_q;
-	bool noblocksnd;		/* use blocking sendmsg */
 	bool noautotune;		/* do not autotune send buf sizes */
 	bool nosharesock;
 	bool tcp_nodelay;
diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
index 97b06d24dfa5..94575dc8077a 100644
--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -1845,7 +1845,6 @@ cifs_get_tcp_session(struct smb3_fs_context *ctx,
 	tcp_ses->sign = ctx->sign;
 	tcp_ses->conn_id = atomic_inc_return(&tcpSesNextId);
 	tcp_ses->noblockcnt = ctx->rootfs;
-	tcp_ses->noblocksnd = ctx->noblocksnd || ctx->rootfs;
 	tcp_ses->noautotune = ctx->noautotune;
 	tcp_ses->tcp_nodelay = ctx->sockopt_tcp_nodelay;
 	tcp_ses->rdma = ctx->rdma;
@@ -3256,21 +3255,22 @@ smb_recv_kvec(struct TCP_Server_Info *server, struct msghdr *msg, size_t *recv)
 {
 	int rc = 0;
 	int retries = 0;
-	int msg_flags = server->noblocksnd ? MSG_DONTWAIT : 0;
 
 	*recv = 0;
 
 	while (msg_data_left(msg)) {
-		rc = sock_recvmsg(server->ssocket, msg, msg_flags);
+		/*
+		 * The receive blocks until data arrives or sk_rcvtimeo
+		 * (7 seconds) passed, we try 3 times.
+		 */
+		rc = sock_recvmsg(server->ssocket, msg, 0);
 		if (rc == -EAGAIN) {
 			retries++;
-			if (retries >= 14 ||
-			    (!server->noblocksnd && (retries > 2))) {
-				cifs_server_dbg(VFS, "sends on sock %p stuck for 15 seconds\n",
+			if (retries > 2) {
+				cifs_server_dbg(VFS, "receives on sock %p stuck for 21 seconds\n",
 						server->ssocket);
 				return -EAGAIN;
 			}
-			msleep(1 << retries);
 			continue;
 		}
 
diff --git a/fs/smb/client/fs_context.c b/fs/smb/client/fs_context.c
index abc29500a664..cec9828b05b9 100644
--- a/fs/smb/client/fs_context.c
+++ b/fs/smb/client/fs_context.c
@@ -78,7 +78,6 @@ const struct fs_parameter_spec smb3_fs_parameters[] = {
 	fsparam_flag_no("forceuid", Opt_forceuid),
 	fsparam_flag_no("multichannel", Opt_multichannel),
 	fsparam_flag_no("forcegid", Opt_forcegid),
-	fsparam_flag("noblocksend", Opt_noblocksend),
 	fsparam_flag("noautotune", Opt_noautotune),
 	fsparam_flag_no("lease", Opt_lease),
 	fsparam_flag_no("hard", Opt_hard),
@@ -196,6 +195,8 @@ const struct fs_parameter_spec smb3_fs_parameters[] = {
 	fsparam_flag("noatime", Opt_ignore),
 	fsparam_flag("relatime", Opt_ignore),
 	fsparam_flag("_netdev", Opt_ignore),
+	/* sends always block, bounded by the send timeout of the socket */
+	fsparam_flag("noblocksend", Opt_ignore),
 	fsparam_flag_no("suid", Opt_ignore),
 	fsparam_flag_no("exec", Opt_ignore),
 	fsparam_flag_no("dev", Opt_ignore),
@@ -1366,9 +1367,6 @@ static int smb3_fs_context_parse_param(struct fs_context *fc,
 		else
 			ctx->sfu_emul = 1;
 		break;
-	case Opt_noblocksend:
-		ctx->noblocksnd = 1;
-		break;
 	case Opt_noautotune:
 		ctx->noautotune = 1;
 		break;
diff --git a/fs/smb/client/fs_context.h b/fs/smb/client/fs_context.h
index a80a5caff23c..d3bd6a358943 100644
--- a/fs/smb/client/fs_context.h
+++ b/fs/smb/client/fs_context.h
@@ -100,7 +100,6 @@ enum cifs_param {
 	Opt_user_xattr,
 	Opt_forceuid,
 	Opt_forcegid,
-	Opt_noblocksend,
 	Opt_noautotune,
 	Opt_lease,
 	Opt_nosparse,
@@ -278,7 +277,6 @@ struct smb3_fs_context {
 	bool seal:1;       /* request transport encryption on share */
 	bool nodfs:1;      /* Do not request DFS, even if available */
 	bool local_lease:1; /* check leases only on local system, not remote */
-	bool noblocksnd:1;
 	bool noautotune:1;
 	bool nostrictsync:1; /* do not force expensive SMBflush on every sync */
 	bool no_lease:1;     /* disable requesting leases */
diff --git a/fs/smb/client/sess.c b/fs/smb/client/sess.c
index 468bdeae2de6..5b5f32964d85 100644
--- a/fs/smb/client/sess.c
+++ b/fs/smb/client/sess.c
@@ -568,7 +568,6 @@ cifs_ses_add_channel(struct cifs_ses *ses,
 	ctx->vals = ses->server->vals;
 	ctx->ops = ses->server->ops;
 
-	ctx->noblocksnd = ses->server->noblocksnd;
 	ctx->noautotune = ses->server->noautotune;
 	ctx->sockopt_tcp_nodelay = ses->server->tcp_nodelay;
 	ctx->echo_interval = ses->server->echo_interval / HZ;
diff --git a/fs/smb/client/transport.c b/fs/smb/client/transport.c
index 0fefb84fcd0e..3c5d67e12499 100644
--- a/fs/smb/client/transport.c
+++ b/fs/smb/client/transport.c
@@ -153,18 +153,14 @@ smb_send_kvec(struct TCP_Server_Info *server, struct msghdr *smb_msg,
 
 	*sent = 0;
 
-	if (server->noblocksnd)
-		smb_msg->msg_flags = MSG_DONTWAIT + MSG_NOSIGNAL;
-	else
-		smb_msg->msg_flags = MSG_NOSIGNAL;
+	smb_msg->msg_flags = MSG_NOSIGNAL;
 
 	while (msg_data_left(smb_msg)) {
 		/*
-		 * If blocking send, we try 3 times, since each can block
-		 * for 5 seconds. For nonblocking  we have to try more
-		 * but wait increasing amounts of time allowing time for
-		 * socket to clear.  The overall time we wait in either
-		 * case to send on the socket is about 15 seconds.
+		 * The send blocks until there's room in the socket or
+		 * sk_sndtimeo (5 seconds) passed, we try 3 times, so the
+		 * overall time we wait to send on the socket is about 15
+		 * seconds. A shutdown of the socket wakes it up.
 		 * Similarly we wait for 15 seconds for a response from
 		 * the server in SendReceive[2] for the server to send
 		 * a response back for most types of requests (except
@@ -194,13 +190,11 @@ smb_send_kvec(struct TCP_Server_Info *server, struct msghdr *smb_msg,
 
 		if (rc == -EAGAIN) {
 			retries++;
-			if (retries >= 14 ||
-			    (!server->noblocksnd && (retries > 2))) {
+			if (retries > 2) {
 				cifs_server_dbg(VFS, "sends on sock %p stuck for 15 seconds\n",
 					 ssocket);
 				return -EAGAIN;
 			}
-			msleep(1 << retries);
 			continue;
 		}
 
-- 
2.43.0

