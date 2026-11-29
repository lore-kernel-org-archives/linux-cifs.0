Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795943449;
	b=iBQbpb0wqnpK8aDwlLpxWFjgUd33BdmF3DZMnlW81Nxwi0gfAku4GatGQLhMAa5FoDdo
	 zCh+ycU5whllxLoHk4aF5k+JXxKg+OyQoxOF+5qK9rDfMH3M7ux70veeyd3VkncQ/8nTI
	 cF09oROSVpVOC6T88NQXoeZYUYoh0c1xS/BObrPKQ+PeUlVrs3km7DZyDeYHrLozOMd3f
	 xeohTQKgGLO8xu7hDPBtF8hQBE16xwSOBqqaHMUw6Ki+oMgypUqnqzyejk0QPJNH8nhOi
	 14GL7P7Sb+nWdbe92yFlV0HecLSt96RHiGaijAceGpZXgpx7jaL9Mpkl2PGx0Kb8aIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943449;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Im9+pQwfynC74ar6V6eXNx468CCo/gAX6krNo9s/mcY=;
	b=pz643WB3Ijxr1F18XAUY7gpiRNCiSe5b44/DNvf85riyomOkNUw4nNxbNFa0oJxi/sW9
	 uh+UKavSMRuxBFMSzWSeVDfTwBAukBpUyPnNybospEumMJcKkJNnuloUgWuAyTo4oMjvI
	 RHwiLog37wBnsJl/SJMrSm3hpsgS9xpgDCOk1I0dm5IXy/Mf7Q9Gq2bw0Lw/YKsgJNNHJ
	 DtaMFm90Dmmmqr8/whx/1BcAbr2HsNLifiLtK4LHUhaplaa9J/wZP7Be4KJvWylJ6Ovgi
	 kGvDSM2QuzZU+dAPlM3KlNuqKMGs4QXQZCMgPEfhGRtS3LdoaxQzs3KdeuUIpsgrK/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=j9Rdf3Wf;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 947DC606A31C;
	Sun, 29 Nov 2026 09:10:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 947DC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=j9Rdf3Wf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=Im9+pQwfynC74ar6V6eXNx468CCo/gAX6krNo9s/mcY=; b=j9Rdf3Wfh/j3AuCTfaMXuoo2N5
	sHwO9uuId+GZyqhPTDXzSRrDHBfu6qh4iZMKY+z8zjAUIvFYfmPFCOjVQA9OAxtfBW58DS0iqSa/l
	K6KA3PquMRPc9cNP+HDC4bfQLM/TrAMelDqfqtOsbx26XT6ZBjkS+f2myIjfGaVhZcjsIDg9q/EhE
	BF7GX1dVf9m07h2oVg2a8GRJp9EYoULrKPwlbZZzkSd/p2oweMcwju5kmNF70OLaEPH4Mr+zJgelu
	cP69xtr8IzHiyDR70ev1mrlGqanBy9oP58wrrLL0bokblby29FYZKAvRjzDXpb6ZEXhSuyvz1w5Tl
	DDaAAclg93J9RrrZIM6w3aODEtbsCJxOWK/3pyRPjvkHM2dy5IfrI2EQsMdk7ZEc7CWDYNDz8CKv9
	ewUIsiwDFmfRkg4zsonrUdS8fvdJWKObYPviBoBaRqv1zWGbPfHBAE6kZqSJcCkI+qK19kE3bVzEm
	k6srpU7CKsfV2W9DzEaG/1n1;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xXasY-00000001mm7-20t0;
	Sun, 29 Nov 2026 09:07:36 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v3 16/16] smb: smbdirect: don't accept new connections on a listener being torn down
Date: Sun, 29 Nov 2026 10:04:33 +0100
Message-ID: <d8218094073b5e9efefc6015d957d37d556b106f.1795891083.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1795891083.git.metze@samba.org>
References: <cover.1795891083.git.metze@samba.org>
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

smbdirect_listen_rdma_event_handler() checks first_error of the
listener and then warns if the status is not
SMBDIRECT_SOCKET_LISTENING, but a concurrent teardown of the listener
can change the status in between, so the warning is not unexpected.

The teardown also walks the pending list of the listener under
listen.lock without the handler lock of the listener, which is held
while smbdirect_listen_connect_request() adds a new socket to that
list. A socket added after the walk was still accepted with
rdma_accept(), although the listener was already shut down.

Use SMBDIRECT_CHECK_STATUS_WARN() for the status check, which handles
a concurrent teardown without a warning, and check first_error of the
listener under listen.lock before adding the new socket to the pending
list. The teardown sets first_error before it walks the list under the
same lock, so either it finds the new socket and cleans it up, or the
new socket is not added and the connect request is rejected.

A socket on the pending list that is cleaned up while
smbdirect_accept_connect_request() is still running is handled by
"smb: smbdirect: don't let the connection setup overwrite a teardown
status".

Fixes: dc691b91ad16 ("smb: smbdirect: introduce smbdirect_socket_{listen,accept}()")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-c32e9d93-62f2-4b1e-9c3a-5c3325ce1081
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
 fs/smb/smbdirect/listen.c | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/fs/smb/smbdirect/listen.c b/fs/smb/smbdirect/listen.c
index 56929202041f..e9c857edb4c5 100644
--- a/fs/smb/smbdirect/listen.c
+++ b/fs/smb/smbdirect/listen.c
@@ -271,7 +271,12 @@ static int smbdirect_listen_rdma_event_handler(struct rdma_cm_id *new_id,
 
 	switch (event->event) {
 	case RDMA_CM_EVENT_CONNECT_REQUEST:
-		WARN_ON_ONCE(lsc->status != SMBDIRECT_SOCKET_LISTENING);
+		/*
+		 * A concurrent teardown of the listener may have
+		 * changed the status since the first_error check above.
+		 */
+		if (SMBDIRECT_CHECK_STATUS_WARN(lsc, SMBDIRECT_SOCKET_LISTENING))
+			return -ECONNABORTED;
 
 		/*
 		 * In case of error return it and let the caller
@@ -395,6 +400,17 @@ static int smbdirect_listen_connect_request(struct smbdirect_socket *lsc,
 	 * releases it.
 	 */
 	spin_lock_irqsave(&lsc->listen.lock, flags);
+	/*
+	 * The teardown of the listener sets first_error before it
+	 * walks the pending list under listen.lock, so either it
+	 * finds nsc there and cleans it up, or we see first_error
+	 * and don't add nsc anymore.
+	 */
+	if (READ_ONCE(lsc->first_error)) {
+		spin_unlock_irqrestore(&lsc->listen.lock, flags);
+		ret = -ECONNABORTED;
+		goto listener_teardown;
+	}
 	list_add_tail(&nsc->accept.list, &lsc->listen.pending);
 	WRITE_ONCE(nsc->accept.listener, lsc);
 	spin_unlock_irqrestore(&lsc->listen.lock, flags);
@@ -425,6 +441,7 @@ static int smbdirect_listen_connect_request(struct smbdirect_socket *lsc,
 	 */
 	return 0;
 
+listener_teardown:
 set_settings_failed:
 set_params_failed:
 	/*
-- 
2.43.0

