Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453681;
	b=rexebsqFhYD11dpMGyeMFF871iDQxSJx9vMTXREQxgAHrzKkq0UVK3vUvdqHe+YpxIod
	 vyzTSA3l7+CfG3KerikAj5SulahhI8gktcaL6NBLToDiaWPE+ok07yY4/b4K++qlKxUe1
	 KxX6SYhAIeXOfQ1C0AmWA0R3VX2mth7kl5OLCwnH+06GabjnvpezfE/BcsXZHc5Z9IauA
	 tdiThtWYjUU6veTPtLMb3Vx39xXkRLHSLQtqpvSufmXijiklJBY0wRYS3rkMVFqBO1Ykq
	 Akj50M9aNSNMNVH3MrfHnq2PszKTmCvSmiwOLduecTlh1iT1f7lJl/QOwLLR/n9xE5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453681;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DmvSZ8wNkFaI8sDSOnKApwUSEL7UP4JGDm14Rvh2IcM=;
	b=0htznfYdHapeGGGft8K92c47Y6x/kKcy8tAV5flmnCvxySKeK8VyizOG0jytroE1qXRS
	 QL6Jh6tQEjaot/Hsm0xZszL5JMBveF3NvDOluwFBJd3j2QLScxXEDQQvqE39xUWblSwYW
	 5OaezAcPhuv4jUCYqg6Bm5EsXPy51mUBAmEAB1foRU9NGITHY6NbH2lsfJKxCNWs0n3NO
	 WVm3+jl4wZeKYqI5t1zjKSGeZU48Rvqs2it63XTE8kYWK/8rXDn+ntCLadXY5yQH19cuL
	 jsCHpyzkbTALL28AGy4BkWD8xvJU4+o0AaOGkdcZRF7Ibin2E3jm3N18SVrxfC9yp6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=y40Ow86o;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89CF2606A33E;
	Wed, 16 Dec 2026 20:41:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89CF2606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=y40Ow86o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=DmvSZ8wNkFaI8sDSOnKApwUSEL7UP4JGDm14Rvh2IcM=; b=y40Ow86ohTGZV6YlyLZf3aCmV2
	aq2ww4joDgdIc+v7dqC8xe/5Hz97jbBzqc+kiVbmx4RCLmYbWuu78zFIgGLc4U5sbcbVGbQZhXUVS
	cu1B2BpHg/IShAHGvbHxoKm4occYYQXsUeInpVNHMH4b9OMTeDooBTrKxs1w627Etp7EGiRj7AIRd
	6bPB+sMgEhxLJV90r/IcS6bxG7sCVg7Lap3Wrdp/fUd1OPnhcAL+5yHWezk7e1HYS6eVhE887dUpn
	HyrSG0/jWHM/NDxcRIO77X4yLyM6i7QkBr/txp1oxzzcP7ARwnR870xMOvNu1jWWZTLjwXf3ngZlq
	uYZp7SdEXKVfIfwrqxuBRuqoZM4ljI+1n4cC2OGYXHXXXmZurSvOjYEvxAa8aCw16baDxGZz3UT/z
	oALhh7A7Fi1va/MqQXstKi/qA16aeF32y+NrlVPehXhtAY3/7NLvLr2bHBquJBeMPABePv2CzTQJg
	AjP7yoU5iLhtBIn/8wUpdXOa;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xdvoD-00000003ojd-1cCY;
	Wed, 16 Dec 2026 20:41:09 +0000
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
	Aurelien Aptel <aaptel@nvidia.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v9 08/24] smb: client: use a blocking connect for root file systems too
Date: Wed, 16 Dec 2026 21:39:39 +0100
Message-ID: <450a5db0a05bddc1fde5905b15452edd6815ee0f.1797453368.git.metze@samba.org>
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

Root file system mounts (the rootfs mount option, used by cifsroot)
connected with O_NONBLOCK and treated -EINPROGRESS as success, see
commit 8eecd1c2e5bc ("cifs: Add support for root file systems") and
commit d532cc7efdfd ("cifs: Handle -EINPROGRESS only when noblockcnt
is set"), in order not to block in the connect.

But that only moves the wait for the TCP handshake from
kernel_connect() to the first send, which has to wait for it anyway,
in the context of the reconnect or of a request, while holding
cifs_server_lock(). A blocking connect is already bounded:
generic_ip_connect() sets sk_sndtimeo to 5 seconds before
kernel_connect(), and inet_stream_connect() uses it as timeout.
Nothing above it is non-blocking either, cifs_mount() runs
synchronously and mount_cifs_root() retries a failed mount with a
back-off.

As the non-blocking connect reports success at once, a refused or
unreachable server only showed up at the first send: the reconnect
loop didn't wait between the attempts, a DFS root file system stayed
on its first target instead of failing over, ip_connect() didn't fall
back from port 445 to 139, and the error of the connect itself was
never seen by the reconnect. The NetBIOS session request was also sent
while the connect was still in progress, which only worked with the
noblocksend polling.

So connect blocking for root file systems as well and remove
noblockcnt, they now behave like all other mounts: a connect that
doesn't complete within the 5 seconds fails with -EINPROGRESS and goes
through the normal error handling of a failed connect, the port
fallback and the back-off of the reconnect, while before the first
send waited up to about 15 seconds for the handshake. The rootfs mount
option is still accepted and still requires CONFIG_CIFS_ROOT, the now
unused rootfs flag of the mount context is removed.

Fixes: 8eecd1c2e5bc ("cifs: Add support for root file systems")
Cc: stable@vger.kernel.org
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>
Cc: Shyam Prasad N <sprasad@microsoft.com>
Cc: Tom Talpey <tom@talpey.com>
Cc: Bharath SM <bharathsm@microsoft.com>
Cc: Aurelien Aptel <aaptel@nvidia.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
Paulo, was there a reason for the non-blocking connect that isn't in
the commit messages, e.g. a specific boot setup where a blocking
connect was a problem? If so, please let me know and I'll handle that
case instead.
---
 fs/smb/client/cifsglob.h   |  1 -
 fs/smb/client/connect.c    | 12 ++----------
 fs/smb/client/fs_context.c |  5 ++++-
 fs/smb/client/fs_context.h |  1 -
 fs/smb/client/sess.c       |  1 -
 5 files changed, 6 insertions(+), 14 deletions(-)

diff --git a/fs/smb/client/cifsglob.h b/fs/smb/client/cifsglob.h
index 03271da88513..fdd643b03f8d 100644
--- a/fs/smb/client/cifsglob.h
+++ b/fs/smb/client/cifsglob.h
@@ -816,7 +816,6 @@ struct TCP_Server_Info {
 	 * reconnect.
 	 */
 	int nr_targets;
-	bool noblockcnt; /* use non-blocking connect() */
 
 	/*
 	 * If this is a session channel,
diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
index 94575dc8077a..fdbd89855f4a 100644
--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -1844,7 +1844,6 @@ cifs_get_tcp_session(struct smb3_fs_context *ctx,
 
 	tcp_ses->sign = ctx->sign;
 	tcp_ses->conn_id = atomic_inc_return(&tcpSesNextId);
-	tcp_ses->noblockcnt = ctx->rootfs;
 	tcp_ses->noautotune = ctx->noautotune;
 	tcp_ses->tcp_nodelay = ctx->sockopt_tcp_nodelay;
 	tcp_ses->rdma = ctx->rdma;
@@ -3532,15 +3531,8 @@ generic_ip_connect(struct TCP_Server_Info *server)
 		 socket->sk->sk_sndbuf,
 		 socket->sk->sk_rcvbuf, socket->sk->sk_rcvtimeo);
 
-	rc = kernel_connect(socket, (struct sockaddr_unsized *)saddr, slen,
-			    server->noblockcnt ? O_NONBLOCK : 0);
-	/*
-	 * When mounting SMB root file systems, we do not want to block in
-	 * connect. Otherwise bail out and then let cifs_reconnect() perform
-	 * reconnect failover - if possible.
-	 */
-	if (server->noblockcnt && rc == -EINPROGRESS)
-		rc = 0;
+	/* bounded by sk_sndtimeo */
+	rc = kernel_connect(socket, (struct sockaddr_unsized *)saddr, slen, 0);
 	if (rc < 0) {
 		cifs_dbg(FYI, "Error %d connecting to server\n", rc);
 		trace_smb3_connect_err(server->hostname, server->conn_id, &server->dstaddr, rc);
diff --git a/fs/smb/client/fs_context.c b/fs/smb/client/fs_context.c
index cec9828b05b9..9fb5e0735887 100644
--- a/fs/smb/client/fs_context.c
+++ b/fs/smb/client/fs_context.c
@@ -1757,7 +1757,10 @@ static int smb3_fs_context_parse_param(struct fs_context *fc,
 		cifs_dbg(VFS, "rootfs support requires CONFIG_CIFS_ROOT config option\n");
 		goto cifs_parse_mount_err;
 #endif
-		ctx->rootfs = true;
+		/*
+		 * Only accepted for root file systems, which
+		 * need nothing special anymore.
+		 */
 		break;
 	case Opt_posixpaths:
 		if (result.negated)
diff --git a/fs/smb/client/fs_context.h b/fs/smb/client/fs_context.h
index d3bd6a358943..fa66b6279c72 100644
--- a/fs/smb/client/fs_context.h
+++ b/fs/smb/client/fs_context.h
@@ -325,7 +325,6 @@ struct smb3_fs_context {
 	unsigned int max_channels;
 	unsigned int max_cached_dirs;
 	bool compress; /* enable SMB2 messages (READ/WRITE) de/compression */
-	bool rootfs:1; /* if it's a SMB root file system */
 	bool witness:1; /* use witness protocol */
 	int unicode;
 	char *leaf_fullpath;
diff --git a/fs/smb/client/sess.c b/fs/smb/client/sess.c
index 5b5f32964d85..447fe6fafccf 100644
--- a/fs/smb/client/sess.c
+++ b/fs/smb/client/sess.c
@@ -577,7 +577,6 @@ cifs_ses_add_channel(struct cifs_ses *ses,
 	ctx->dfs_conn = ses->server->dfs_conn;
 	ctx->ignore_signature = ses->server->ignore_signature;
 	ctx->leaf_fullpath = ses->server->leaf_fullpath;
-	ctx->rootfs = ses->server->noblockcnt;
 	ctx->retrans = ses->server->retrans;
 
 	/*
-- 
2.43.0

